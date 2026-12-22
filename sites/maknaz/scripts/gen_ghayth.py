#!/usr/bin/env python3
"""«غيث النفع في القراءات السبع» للصفاقسي: كتاب مرتب على آيات القرآن، فقراته مرقمة في كل سورة.
المصدر data/ghayth/ghayth.txt: متن الكتاب بحروفه بلا حواشي المحقق، «[[ص]]» أول كل صفحة، «## » قبل كل عنوان.
الناتج data/ghayth/book.json: «secs» أقسام الكتاب على ترتيبه، ولكل قسم فقراته: «n» رقمها و«p» صفحتها و«t» نصها و«k» كلماتها.
الربط: رسم اللفظ الذي تبدأ به الفقرة يُلتمس في سورته، ثم تُختار من المواضع أطول سلسلة موافقة لترتيب المصحف.
وما بعده من ألفاظ معلّمة بنجمة في السطر نفسه يُربط إن وُجد قريبًا منه. و«TIE» لما أخطأ فيه الربط الآلي.
  python3 -I scripts/gen_ghayth.py [--check] [-v]"""
import bisect, collections, json, pathlib, re, sys, unicodedata
here = pathlib.Path(__file__).resolve().parent.parent
D = here / 'data' / 'ghayth'
AR = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
EN = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')

def strip(t): return ''.join(c for c in unicodedata.normalize('NFD', t.replace('ٱ', 'ا')) if not unicodedata.combining(c))
def rasm(t): return re.sub('[^ء-ي ]|[اءويئؤ]|ـ', '', strip(t).replace('ى', 'ي').replace('ة', 'ه')).strip()
def soft(t): return re.sub('[^ء-ي ]|[اءئؤ]|ـ', '', strip(t).replace('ى', 'ي').replace('ة', 'ه')).strip()

W = collections.defaultdict(list)
for l in (here.parent.parent / 'data/core/words.tsv').read_text(encoding='utf-8').splitlines()[1:]:
    r = l.split('\t'); W[int(r[0].split(':')[0])].append((r[0], r[3]))

DOTS = str.maketrans('تثنيبجخذزشضظغق', 'بببببححدرسصطعف')
def bare(t): return rasm_y(t).translate(DOTS)   # رسم مهمل بلا نقط: يلتقي فيه ما اختلف القراء في يائه وتائه ونونه
def rasm_y(t): return re.sub('[^ء-ي ]|[اءوؤ]|ـ', '', strip(t).replace('ى', 'ي').replace('ئ', 'ي').replace('ة', 'ه')).strip()

class Surah:
    """نص السورة موصولًا على رسمين: بلا حروف علة، وبها"""
    def __init__(s, n):
        s.keys = [k for k, _ in W[n]]; s.forms = []
        for f in (soft, rasm, bare):
            w = [f(t).replace(' ', '') for _, t in W[n]]; pos = [0]
            for x in w: pos.append(pos[-1] + len(x))
            s.forms.append((f, ''.join(w), pos))
    def find(s, words, forms=slice(0, 2), lo=0, hi=10**9):
        """(أول كلمة، آخر كلمة، قوة) لكل مواضع اللفظ، بأطول ما يوجد من أوله"""
        for n in range(len(words), 0, -1):
            for f, full, pos in s.forms[forms]:
                x = ''.join(f(w).replace(' ', '') for w in words[:n])
                if len(x) < 2: continue
                out, j, starts = [], full.find(x), set(pos)
                while j >= 0:
                    a = bisect.bisect_right(pos, j) - 1; b = bisect.bisect_left(pos, j + len(x)) - 1
                    off = j - pos[a]; tail = pos[b + 1] - j - len(x)
                    if off <= (1 if len(x) > 2 else 0) and lo <= a <= hi and tail <= (2 if len(x) > 3 else 1 if len(x) > 2 else 0): out.append((a, b, len(x) - off - tail))
                    j = full.find(x, j + 1)
                if out:
                    m = max(o[2] for o in out)
                    return [o for o in out if o[2] == m], n
        return [], 0

VOC = re.compile(r'[\u064b-\u0652]')
def lemma(t):
    """ألفاظ التلاوة في أول الفقرة: ما قبل النجمة، أو المتصل المشكول، أو الكلمة الأولى"""
    t = t.split('\n')[0].lstrip('( «')
    i = t.find('*')
    if 0 < i < 60 and 'قرأ' not in t[:i]: return t[:i].replace('(', ' ').split()
    if ')' in t[:50] and '(' not in t[:t.find(')')]: return t[:t.find(')')].split()
    w, out = t.replace('-', ' ').split(), []
    for x in w[:12]:
        if VOC.search(x): out.append(x)
        else: break
    if out: return out
    for x in w[:6]:
        if re.fullmatch(r'(قرأ|قرئ|وقف|لا|هو|تام|كاف|جلي|ظاهر|معا|كله|ما|فيه|مما|لورش|الأول|الثاني|هنا|حكم|إبداله|على|وقفه|كذلك|بين|بتاء|بياء|من|اتفق.*|و?اختلف.*|تقدم|رسم.*|كتب.*|بال.*|لل.*)[.،]?', x) and out: break
        out.append(x)
    return out

# «سورة:رقم الفقرة=آية:كلمة» لما لم يُربط آليًا أو أُخطئ فيه، و«#2» للرقم المكرر في السورة، والفارغ لما لا كلمة له
TIE = {}
for t in """2:55=48:8|2:61=58:16|2:81=74:25|2:88=83:18|2:132=126:18|2:158=165:17-18|2:249=245:14|2:253=248:22|2:265=255:40|2:278=261:21|2:296=282:34
3:64=79:9,80:6|3:85=115:2,115:6
4:15=16:1|4:36=36:6|4:86=124:12|4:95=143:9|4:103=162:24|4:104=162:25-26
5:45=54:5|7:45=54:24|7:99=156:17,156:21|7:111=165:15|7:122=186:7|7:123=187:36-37|7:128=195:24
8:19=42:29|9:27=46:12|9:33=54:4|9:51=92:23|9:52=93:5
11:10=14:1-2|11:60=76:7-8|12:18=24:8,28:2|12:27=36:17,41:14|13:24=31:20|14:30=32:22
16:47#2=90:6|17:1=2:9|17:43=83:6|17:51=83:12,93:18|17:58=110:7-9
18:5=16:7|18:7=17:5|18:24=36:11|18:85=109:12|19:4=5:5-6|19:35=66:3-5|19:43=77:8,88:4,91:4,92:6
23:18=44:3|26:33=175:5
20:21=10:2|20:22=10:17|20:50=110:10|24:29=35:17|33:9=4:12|35:11=40:24|41:11=51:6|46:2=12:12|49:2=9:17-18
55:8=44:5,56:4-5,74:1-2|56:4=47:3,47:8|70:3=69:9:6,69:37:4|70:7=39:1|76:1=|79:1=10:2,11:1|82:2=19:1-3|91:1=15:1-2""".replace('\n', '|').split('|'):
    q, _, v = t.partition('='); TIE[q] = []
    for x in filter(None, v.split(',')):
        x = x if x.count(':') == 2 else q.split(':')[0] + ':' + x
        h, _, w = x.rpartition(':'); a, _, b = w.partition('-'); TIE[q] += [f'{h}:{i}' for i in range(int(a), int(b or a) + 1)]

# تصحيح كلمة واحدة في فقرة تجمع ألفاظًا: «سورة:رقم خطأ>صواب»، والفارغ حذف أو زيادة
FIX = {}
for t in '5:56 75:12>|32:4 16:7>17:5|33:13 >13:17|41:5 26:7>44:3|45:8 25:11>32:2|56:12 85:3>95:3|57:9 23:5>23:8|77:1 >6:3'.split('|'):
    q, v = t.split(' '); FIX[q] = [f"{q.split(':')[0]}:{x}" if x else '' for x in v.split('>')]

SAY = re.compile(r'(قرأ|قرئ|جلي|ظاهر|معا|كله|إبداله|إسكان|بين|تقدم|لا يخفى)\b')
def more(t):
    """ألفاظ التلاوة التي يتبعها بيان في أثناء الفقرة: المشكول المتصل، أو ما بين قوسين، أو كلمة قبل «قرأ»"""
    for m in re.finditer(r'\(([^()]{3,40})\)', t):
        if SAY.match(t[m.end():].lstrip(' *')): yield m.start(), m[1].split()
    w = [(m.start(), m[0]) for m in re.finditer(r'[^\s()]+', t)]; run = []
    for i, (at, x) in enumerate(w):
        if run and SAY.match(' '.join(y for _, y in w[i:i + 2])): yield run[0][0], [y for _, y in run]
        star = x.endswith('*'); y = x.rstrip('*،.:')
        if x == '*': continue
        if VOC.search(y): run = run + [(at, y)] if run and run[-1] else [(at, y)]
        elif w[i + 1:] and w[i + 1][1] == 'قرأ' and len(y) > 3 and not re.match('قرأ|الباق|وقد|الذي', y): run = [(at, y)]
        else: run = []
        if star and run and not (w[i + 1:] and SAY.match(' '.join(z for _, z in w[i + 1:i + 3]))): run = []

def link(sn, items):
    S = Surah(sn); C = []
    for it in items:
        c, n = S.find(lemma(it['t'])); C.append(c if len(c) <= 60 else c[:60])
    best = []   # (الفقرة، الموضع، القيمة، السابق)
    for k, c in enumerate(C):
        new = []
        for a, b, L in c:
            v, pr = 0, None
            for ix, (kk, aa, vv, _) in enumerate(best):
                if aa <= a and (vv > v): v, pr = vv, ix
            new.append((k, (a), v + 10 + min(L, 12) - (0 if len(c) == 1 else 3), pr, b))
        best += [x[:4] for x in new]; ENDS.update({(sn, k, x[1]): x[4] for x in new})
    if not best: return S
    ix = max(range(len(best)), key=lambda i: best[i][2])
    at = {}
    while ix is not None: k, a, _, pr = best[ix]; at[k] = a; ix = pr
    # ما خرج عن السلسلة يُلتمس بين جاريه على الرسم المهمل، فأكثره كُتب على غير قراءة حفص
    for k, it in enumerate(items):
        if k in at: continue
        lo = max((at[j] for j in at if j < k), default=0); hi = min((at[j] for j in at if j > k), default=len(S.keys))
        w = lemma(it['t'])
        c, n = S.find(w, slice(0, 3), lo, hi)
        if c and c[0][2] >= 3: at[k] = c[0][0]; ENDS[sn, k, at[k]] = c[0][1]; it['_f'] = 1
    order = sorted(at)
    for k, it in enumerate(items):
        if k not in at: continue
        a, b = at[k], ENDS[sn, k, at[k]]; it['_a'] = a; it['_e'] = b - a + 1
        ks = set(range(a, b + 1))
        nx = next((at[j] for j in order if j > k), len(S.keys))
        # «معا» و«كله» ونحوهما: كل مواضع اللفظ إلى الفقرة التالية
        if re.match(r'[^*]{2,40}\*?\)?\s*(معا|كله|الثلاثة|الأربعة|الخمسة|الستة)\b', it['t']):
            for c in C[k]:
                if a < c[0] <= nx: ks |= set(range(c[0], c[1] + 1))
        # الفقرة قد تجمع ألفاظًا («ومهادا قرأ… ويخرجون قرأ…»): كل لفظ معلّم يتبعه بيان يُربط إن وُجد بين الفقرتين
        lo, it['_x'] = b, []
        t = it['t'].split('\n')[0]
        for i, q in sorted(more(t)):
            if re.search(r'(مثل|نحو|عند|من) و?$', t[max(0, i - 6):i]): continue
            if len(rasm_y(''.join(q))) < 3 and len(strip(''.join(q))) < 4: continue
            c, n = S.find(q, slice(0, 3), a, nx - 1 if nx > a else a)
            c = [x for x in c if x[0] not in ks and x[2] >= 2 and n == len(q)]
            if not c: continue
            c = next((x for x in c if x[0] >= lo), c[0]); lo = c[0]
            ks |= set(range(c[0], c[1] + 1)); it['_x'].append(' '.join(q) + ' => ' + S.keys[c[0]])
        it['k'] = [S.keys[i] for i in sorted(ks)]
ENDS = {}

def parse():
    secs, cur, page, last = [], None, '', None
    def add(t, n=None, kind=None):
        nonlocal last
        last = {'p': page, 't': t}
        if n is not None: last['n'] = n
        if kind: last['h'] = kind
        cur['items'].append(last)
    s, h, seq = 0, None, 0
    for l in (D / 'ghayth.txt').read_text(encoding='utf-8').splitlines():
        m = re.match(r'\[\[(\d+)\]\]\s*', l); cont = False
        if m: page, l, cont = m[1], l[m.end():], True
        l = re.sub(r'\s+', ' ', l).strip()
        if not l: continue
        if l.startswith('## '):
            t = l[3:]
            if t.startswith('سورة') or t in ('مقدمة المؤلف', 'باب الاستعاذة', 'باب: البسملة') or t.startswith('تكميل في مسائل'):
                cur = {'t': t, 'items': []}; h = None
                if t.startswith('سورة'): s += 1; seq = 0; cur['s'] = s
                secs.append(cur)
            else: h = t; last = None; HEAD.append((s, t))
            if t != h: last = None
            continue
        # فقرة سقط رقمها في المطبوع أو وُصلت بما قبلها في السطر
        while s and (m := re.match(r'(.+?) ' + str(seq + 1).translate(EN) + r'\s*-\s*(?=\S)(.*)', l)):
            if last: last['t'] += (' ' if cont else '\n') + m[1]
            else: add(m[1], None, h)
            seq += 1; h = None; add('', seq); l = m[2]; cont = 'x'
        if cont == 'x': last['t'] = l; continue
        m = re.match(r'([٠-٩]+)\s*-\s*(.*)', l)
        if not m and s and last and 'n' in last and not cont and re.match(r'\S+ قرأ ', l): add(l, 0); continue
        if m and s:
            v = int(m[1].translate(AR)); seq = v if abs(v - seq) < 4 or not seq else seq + 1
            h = None; add(m[2], int(m[1].translate(AR))); continue
        if last and (cont or 'n' in last or last.get('h') == h):
            last['t'] += (' ' if cont else '\n') + l
            if last['p'].split('–')[0] != page: last['p'] = last['p'].split('–')[0] + '–' + page
        else: add(l, None, h)
    return secs
HEAD = []
T = {k: t for w in list(W.values()) for k, t in w}
ENDS_N = lambda i: i.get('_e', 1)
secs = parse()
assert sum('s' in x for x in secs) == 114
bad = []
for x in secs:
    if 's' not in x: continue
    its = [i for i in x['items'] if 'n' in i]
    link(x['s'], its); seen = {}
    for i in its:
        seen[i['n']] = seen.get(i['n'], 0) + 1
        t = TIE.get(f"{x['s']}:{i['n']}" + (f"#{seen[i['n']]}" if seen[i['n']] > 1 else ''))
        if t is not None:
            i.pop('k', 0)
            if t: i['k'] = t
        elif 'k' not in i:
            j = its.index(i); g = lambda r: next((its[q]['k'][0].split(':', 1)[1] for q in r if 'k' in its[q]), '؟')
            bad.append((f"{x['s']}:{i['n']}", f'[{g(range(j - 1, -1, -1))} … {g(range(j + 1, len(its)))}]', i['t'][:80]))
        if (v := FIX.get(f"{x['s']}:{i['n']}")):
            assert not v[0] or v[0] in i['k'], v
            i['k'] = sorted({k for k in i['k'] + [v[1]] if k and k != v[0]}, key=lambda k: [int(y) for y in k.split(':')])
        if '-r' in sys.argv and 'k' in i:
            lm = lemma(i['t']); sp = i['k'][:max(1, ENDS_N(i))]; m = ' '.join(T[k] for k in sp)
            a, b = soft(' '.join(lm)).replace(' ', ''), soft(m).replace(' ', '')
            if a != b or '_f' in i: print(f"{x['s']}:{i['n']}", '~' if '_f' in i else '', ' '.join(lm)[:45], '=>', i['k'][0].split(':', 1)[1], m[:50])
        i.pop('_a', 0); i.pop('_f', 0); i.pop('_e', 0)
        for y in i.pop('_x', []):
            if '-r' in sys.argv: print('+', f"{x['s']}:{i['n']}", y, T[y.split(' => ')[1]])
n = [i for x in secs for i in x['items'] if 'n' in i]
print(f"غيث النفع: {len(secs)} قسمًا، {len(n)} فقرة مرقمة، {sum('k' in i for i in n)} منها مربوطة، {len(bad)} بلا ربط")
if __name__ == '__main__':
    out = {'id': 'ghayth', 'marja': 'sd', 'status': 'draft', 'source': {
        'title': 'غيث النفع في القراءات السبع', 'author': 'علي بن محمد النوري الصفاقسي', 'death': 1118,
        'editor': 'أحمد محمود عبد السميع الحفيان', 'edition': 'دار الكتب العلمية، ط١، ١٤٢٥هـ', 'turath_book_id': 27083,
        'url': 'https://app.turath.io/book/27083'}, 'secs': secs}
    txt = json.dumps(out, ensure_ascii=False, separators=(',', ':')) + '\n'
    f = D / 'book.json'
    if '--check' in sys.argv:
        if f.read_text(encoding='utf-8') != txt: sys.exit('الناتج لا يطابق المصدر: شغّل scripts/gen_ghayth.py')
    else: f.write_text(txt, encoding='utf-8')
    if '-v' in sys.argv:
        for b in bad: print(*b)
