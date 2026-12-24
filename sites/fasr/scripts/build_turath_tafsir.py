"""يبني نصوص التفاسير المستضافة في الموقع من نسخ «تراث» (وأصلها الشاملة)، مقسومةً على الآيات.

الاستعمال: python3 -I sites/fasr/scripts/build_turath_tafsir.py [مجلد_التنزيل]
لكل كتاب في BOOKS يُنزَّل ملفان (النص كاملًا، والفهرس) إن لم يكونا في المجلد، ثم يُكتب:
  public/data/tafsir/<slug>/<سورة>.json          مقاطع [من، إلى، النص]
  public/data/tafsir/<slug>/<سورة>-<آية>.json    تتمة السورة الطويلة، تبدأ من هذه الآية
  content/tafsir/{books,spans,pages}.json         بيانات هذه الكتب وحدها، وما سواها لا يُمسّ

القاعدة: لا يُنسب مقطع إلى آية إلا بعلامة في الكتاب نفسه (رقم الآية أو عنوان المقطع) يوافقها نص الآية؛
وما خالف طُبع في التقرير ولم يُجعل بداية مقطع، فيبقى نصه في المقطع الذي ورد فيه. وحواشي المحققين لا تُنقل.
"""
import difflib, html, json, os, re, shutil, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
REPO = os.path.dirname(os.path.dirname(ROOT))
RAW = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else '/tmp/turath-tafsir'
OUT = f'{ROOT}/public/data/tafsir'
CHUNK = 220_000  # أقصى حجم تقريبي للملف الواحد بالبايت، كي لا تُحمَّل سورة طويلة كلها لآية

# kind: brackets = عناوين «[سورة كذا (٢): الآيات ١ الى ٥]» في النص،
#       numbers  = رقم الآية معلَّم في آخر نصها، inline = رقمها بعد «وقوله: …» بلا تعليم، pages = لكل آية صفحة رقمية
BOOKS = {
    'al-wajiz-wahidi': dict(id=2547, kind='pages'),
    'maani-zajjaj': dict(id=922, kind='numbers', start=2),
    'maani-farra': dict(id=23634, kind='inline'),
    'lubab-khazin': dict(id=23628, kind='brackets'),
    'gharaib-naysaburi': dict(id=23613, kind='brackets'),
}

D = '٠١٢٣٤٥٦٧٨٩'
num = lambda t: int(''.join(str(D.index(c)) if c in D else c for c in t))
NUM = r'\(\s*([٠-٩]{1,3})\s*\)'

# ---------------------------------------------------------------- نص المصحف للمطابقة
def skel(t):
    """هيكل الكلمة بلا حركات ولا حروف مدّ ولا همزات، ليتفق الرسم العثماني والإملائي."""
    t = re.sub(r'[^\u0621-\u064a\u0671 ]', '', t)
    return re.sub(r'[ءآأؤإئاوىيٱ]', '', t.replace('ة', 'ه')).split()

AYA = {}
with open(f'{REPO}/data/core/words.tsv', encoding='utf-8') as f:
    head = f.readline().rstrip('\n').split('\t')
    for line in f:
        r = dict(zip(head, line.rstrip('\n').split('\t')))
        s, a, _ = r['key'].split(':')
        AYA.setdefault((int(s), int(a)), []).append(r['text'])
AYA = {k: ''.join(skel(' '.join(v))) for k, v in AYA.items()}
AYAT = {}
for s, a in AYA:
    AYAT[s] = max(AYAT.get(s, 0), a)

def fits(quote, s, a, tail=False):
    """هل نص الاقتباس من الآية؟ tail: يُقابل آخر الاقتباس بآخر الآية."""
    if (s, a) not in AYA:
        return False
    q, t = ''.join(skel(quote)), AYA[s, a]
    if not q:
        return len(t) <= 3
    if tail:
        n = min(len(q), len(t), 24)
        q, t = q[-n:], t[-n - 3:]
    elif q in t:
        return True
    m = difflib.SequenceMatcher(None, q, t, autojunk=False)
    return sum(b.size for b in m.get_matching_blocks() if b.size > 1 or len(q) < 4) >= .7 * len(q)

# ---------------------------------------------------------------- الجلب والتنظيف
def fetch(url, path):
    if not os.path.exists(path):
        os.makedirs(RAW, exist_ok=True)
        subprocess.run(['curl', '-fsS', '-o', path, url], check=True)
    with open(path, encoding='utf-8') as f:
        return json.load(f)

SPAN = re.compile(r'<span[^>]*>')
def spans(t):
    """العناوين ‹…›، وقد يقطع التعليم الرقم نفسه «(١<span>٤)</span>» فيُضمّ إليه."""
    t = re.sub(r'(?:<span[^>]*>\s*)+', '\u2039', t)
    t = re.sub(r'\s*(?:</span>)+', '\u203a', t)
    t = re.sub(r'\(([٠-٩]*)\u2039([٠-٩]+)\)\u203a', r'(\1\2)', t)
    t = re.sub(r'\u2039\(([٠-٩]+)\u203a([٠-٩]*)\)', r'(\1\2)', t)
    t = re.sub(r'\u2039([٠-٩]+)\)\u203a', r'\1)', t)
    return html.unescape(re.sub(r'<[^>]+>', '', t))

def body(raw, kind):
    """متن الصفحة بلا حواشي المحقق ولا أرقام إحالاتها."""
    parts = re.split(r'\n?_{4,}\n?', raw, maxsplit=1)
    t = spans(parts[0])
    if kind == 'numbers': t = re.sub(r'\s+(\u2039\([٠-٩]+\)\u203a)', r' \1', t)  # رقم الآية وحده في سطر
    if kind == 'inline':
        t = re.sub(r'\s?«[٠-٩]{1,2}»', '', t)
        t = re.sub(r'\s?\[[٠-٩]+\s*/\s*[^\]\s]{1,2}\]', '', t)  # أرقام لوحات المخطوط
    elif len(parts) > 1:
        notes = set(re.findall(r'^\s*\(([٠-٩]{1,2})\)', parts[1], re.M))
        def drop(m):
            # رقم الآية يسبقه نص الآية؛ يُحسم ذلك بعد التقسيم، فهنا تُعلَّم الإحالة المحتملة فقط
            return f'\u2045{m.group(1)}\u2046' if m.group(1) in notes else m.group(0)
        t = re.sub(r'(?<!\u2039)\(([٠-٩]{1,2})\)(?!\u203a|\s*:)', drop, t)
    return t.strip()

def marks(t, s, report):
    """يحذف إحالات الحواشي المعلَّمة، ويُبقي منها ما كان رقم آية يسبقه نصها."""
    def f(m):
        a, line = num(m.group(1)), t[:m.start()]
        if line.count('(') > line.count(')') or fits(re.split(r'[()\u2045\u2046]', t[:m.start()])[-1][-80:], s, a, tail=True):
            return f'({m.group(1)})'
        report['حواش'] += 1
        return ''
    return re.sub(r'\u2045([٠-٩]+)\u2046', f, t)

END = re.compile(r'[.:؟!*»)\]\u203a﴾](?:\s*)$')
def lines_of(pages, kind):
    """أسطر الكتاب مع صفحة كل سطر [(نص، ف، ص الأولى، ص الأخيرة)]؛ والفقرة المقطوعة بين صفحتين تُوصل."""
    out = []
    for i, t in pages:
        for k, l in enumerate(t.split('\n')):
            l = re.sub(r'[ \t\u200f\u200e]+', ' ', l).strip()
            if not l:
                out.append(['', i, i]); continue
            prev = out[-1] if out and out[-1][0] else None
            # نسخة الزجاج تقطع الأسطر كما في المطبوع، فتُوصل؛ وغيرها يُوصل عند حدّ الصفحة وحده
            wrap = kind == 'numbers' and k and prev and len(re.sub(r'[\u064b-\u0652\u0670]', '', prev[0].split('\n')[-1])) > 38
            page = k == 0
            if prev and (page or wrap) and not END.search(prev[0]) and not l.startswith('\u2039') and '. . .' not in l and '. . .' not in prev[0][-60:] \
               and not re.match(r'(و?قوله|\* \*)', l):
                prev[0] += (' ' if not wrap else '\u2028') + l; prev[2] = i
            else:
                out.append([l, i, i])
    for r in out:
        r[0] = r[0].replace('\u2028', ' ')
    return [r for r in out if r[0]]

# ---------------------------------------------------------------- التقسيم
# عناوين مقاطع أخطأ رقمها في النسخة، صُححت بما في صدر المقطع نفسه من نص الآيات {(السورة، أول العنوان): (من، إلى)}
# (أو بما بلغه كلام المؤلف قبل العنوان التالي)، وكلها في الخازن
FIX = {(2, 102): (101, 102), (6, 135): (135, 137), (7, 195): (195, 199), (22, 48): (48, 53), (25, 65): (65, 70),
       (56, 93): (93, 96), (91, 9): (9, 15), (96, 2): (2, 8)}
BR = re.compile(r'\u2039\s*\[سورة ([^(\]]+)\(([٠-٩]+)\)\s*:\s*(?:آية|الآيات|الآية)\s*([٠-٩]+)(?:\s*(?:الى|إلى)\s*([٠-٩]+))?\s*\]?\s*\u203a')
SURA = re.compile(r'\u2039\s*\(?\s*(?:ومن |من )?س[\u064b-\u0652]*و[\u064b-\u0652]*ر[\u064b-\u0652]*[ةه]')

def split_brackets(rows, rep, slug):
    segs, cur, pre, skip = [], None, [], False
    for l, i, j in rows:
        m = BR.search(l)
        if m:
            s, a = num(m[2]), num(m[3]); b = num(m[4]) if m[4] else a
            if not 1 <= a <= b <= AYAT[s] or slug == 'lubab-khazin' and (s, a) in FIX: rep['عناوين مصححة'] += 1; print('   عنوان', l, i); a, b = FIX[s, a]
            cur = [s, a, b, pre]; pre = []; segs.append(cur); skip = False
            l = (l[:m.start()] + l[m.end():]).strip()
            if not l: continue
        elif re.match(r'\u2039\s*\[?(الفهرس|المجلد|الجزء|تم الجزء|فهرس)', l):
            skip = True
        elif SURA.match(l) and (not skip or re.match(r'\u2039\s*\(', l)) or 'تتمة سورة' in l:
            # عنوان السورة؛ وما قبل أول سورة مقدمة الكتاب، فلا تُنسب إلى الفاتحة
            skip = False
            if 'تتمة' not in l: cur = None; pre = []
            continue
        if skip: rep['فهارس'] += 1; continue
        (cur[3] if cur else pre).append([l, i, j])
    return segs

LEAD = re.compile(r'(?:(?:ثم|ثُمَّ|وأما|ومنه|وفى|وفي) )?و?ق[\u064b-\u0652]*(?:ا[\u064b-\u0652]*ل|و[\u064b-\u0652]*ل[\u064b-\u0652]*ه)[^:.(«\[]{0,16}(?:[:.]\s*|(?=[(«]))')
MARK = r'[(\[]\s*([٠-٩]{1,3})\s*[)\]]'

def locate(q, s, near, lo=1):
    """الآية التي ورد فيها الاقتباس بلفظه: أقربها إلى الرقم المذكور، أو الوحيدة في ما بعد lo إن لم يُذكر رقم."""
    q = ''.join(skel(q))
    if len(q) < 6: return 0
    hit = [a for a in range(lo, AYAT[s] + 1) if q in AYA[s, a]]
    if near: return min(hit, key=lambda a: abs(a - near), default=0)
    return hit[0] if len(hit) == 1 or hit and hit[0] == lo else 0

def split_marked(rows, kind, starts, rep, bad):
    """starts: {رقم السطر: السورة}. العلامة تُقبل إن وافق ما قبلها نص الآية."""
    segs, s, cur, pre, skip = [], 0, None, [], False
    for n, (l, i, j) in enumerate(rows):
        if n in starts:
            s = starts[n]; cur = None; pre = []; skip = False
            l = re.sub(r'^\u2039[^\u203a]*\u203a\s*', '', l)  # قد يتصل أول الكلام بعنوان السورة
            if not LEAD.match(l): continue
        if re.match(r'\u2039\s*\[?(فهرس|الجزء)', l): skip = 'فهرس' in l; continue
        if skip or not s: continue
        at = None
        if kind == 'numbers':
            found = []
            for m in re.finditer(r'\u2039\s*' + NUM + r'\s*\u203a|' + NUM, l):
                if not m[1] and not found: continue
                a = num(m[1] or m[2])
                q = re.split(NUM, re.sub(r'[\u2039\u203a]', '', l[:m.start()]))[-1].rsplit('(', 1)[-1]
                if fits(q, s, a, tail=True) or fits(q, s, a): found.append(a)
                elif m[1]: bad.append((s, a, i, q[-70:]))
            if found: at = (found[0], found[-1] if 0 <= found[-1] - found[0] <= 12 else found[0])
        else:
            lead = LEAD.match(l)
            if lead:
                r = l[lead.end():]; m = re.search(MARK, r)
                quoted = re.match(r'[(«]([^()«»]+)[)»]', r)
                if m and len(r[:m.start()]) < 700 and fits(r[:m.start()], s, num(m[1])): at = (num(m[1]),) * 2
                else:
                    a = locate(r[:m.start()], s, num(m[1])) if m and len(r[:m.start()]) < 300 else 0
                    if a: rep['رقم مصحح'] += 1
                    elif quoted:
                        a = locate(quoted[1], s, 0, cur[2] if cur else 1)
                        if a and (not cur or a > cur[2]): rep['بلا رقم'] += 1
                        else: a = 0
                    elif m: bad.append((s, num(m[1]), i, r[:m.start()][-70:]))
                    if a: at = (a, a)
        if at:
            cur = [s, *at, pre]; pre = []; segs.append(cur)
        (cur[3] if cur else pre).append([l, i, j])
        if cur is None and s == 1 and 'بِسْمِ' in l and kind == 'numbers' or cur is None and s == 1 and 'بسم الله' in l:
            cur = [1, 1, 1, pre]; pre = []; segs.append(cur)
    return segs

def finish(segs, kind, rep):
    """يضم ما تكرر من الكلام على الآية الواحدة، والمتداخل، والآية المنقولة بلا كلام بعدها إلى تاليتها."""
    by, last = {}, (0, 0)
    for s, a, b, ls in segs:
        if (s, a) < last: rep['رجوع'] = rep.get('رجوع', 0) + 1; print('   رجوع', s, a, 'بعد', last, ls[0][1], ls[0][0][:90])
        last = (s, a); by.setdefault(s, []).append([a, b, ls])
    out = {}
    for s, g in by.items():
        m = []
        for a, b, ls in g:  # آية نُقل نصها وحده ثم شُرع في التي تليها: مقطع واحد
            if m and kind == 'numbers' and a == m[-1][1] + 1:
                last = re.sub(r'[\u2039\u203a]', '', ' '.join(x[0] for x in m[-1][2] if '* *' not in x[0]))
                if re.search(NUM + r'\s*\)?\s*\.?$', last) and len(m[-1][2]) <= 2:
                    m[-1][1] = b; m[-1][2] += ls; continue
            m.append([a, b, ls])
        m.sort(key=lambda x: (x[0], x[1]))
        r = []
        for x in m:
            if r and x[0] <= r[-1][1]:
                rep['مضموم'] += 1; r[-1][1] = max(r[-1][1], x[1]); r[-1][2] = r[-1][2] + x[2]
            else: r.append(x)
        out[s] = r
    return out

def text_of(ls, s, a, b, kind, rep):
    ls = [marks(re.sub(r'[\u2039\u203a]', '', re.sub(r'\)\u203a(?=[\u0621-\u064a])', ') ', l)), s, rep).strip() for l, _, _ in ls]
    if kind == 'brackets':
        # نص الآيات في صدر المقطع: أسطر متتابعة آخرها رقم الآية الأخيرة، تُجمع بين ﴿ ﴾
        for z, k in [(z, k) for z in (b, *range(b + 8, b, -1), b - 1) for k in range(min(len(ls), 60))]:  # غير b: عنوان صُحح في FIX
            m = list(re.finditer(NUM, ls[k]))
            if m and num(m[-1][1]) == z:
                st = next((x for x in range(k + 1) if re.search(NUM, ls[x]) or ls[x].startswith('بِسْمِ')), k)
                q = ' '.join(ls[st:k] + [ls[k][:m[-1].end()]])
                got = [num(x) for x in re.findall(NUM, q)]
                if got == list(range(a, num(m[-1][1]) + 1)):
                    rest = ls[k][m[-1].end():].strip()
                    ls = ls[:st] + [f'﴿{q}﴾'] + ([rest] if rest else []) + ls[k + 1:]
                    rep['صدور'] += 1
                    if not fits(re.split(NUM, q)[-3], s, got[-1], tail=True): rep['صدر لا يوافق الآية'] += 1; print('   ؟', s, b, q[-80:])
                    break
    ls = [re.sub(r'^[\u064b-\u0652]+', '', l) for l in ls]
    while ls and re.sub(r'[^\u0621-\u064a]', '', ls[-1]) == 'بسماللهالرحمنالرحيم' and len(ls) > 1: ls.pop()  # بسملة السورة التالية
    ls = [l for l in ls if l and not re.fullmatch(r'[* .]+', l)]
    return re.sub(r' {2,}', ' ', '\n'.join(ls)).replace(' .', '.').strip()

def run(slug, c):
    d = fetch(f"https://files.turath.io/books-v3/{c['id']}.json", f"{RAW}/{c['id']}.json")
    x = fetch(f"https://api.turath.io/book?id={c['id']}&include=indexes&ver=3", f"{RAW}/{c['id']}.idx")
    P, H, kind = d['pages'], x['indexes']['headings'], c['kind']
    rep = dict.fromkeys(('حواش', 'فهارس', 'مضموم', 'صدور', 'صدر لا يوافق الآية', 'عناوين مصححة', 'رقم مصحح', 'بلا رقم'), 0); bad = []
    if kind == 'pages':
        segs, s = [], 0; at = {}
        for h in H:
            if h['level'] == 1 and h['title'].startswith('سورة'): s += 1
            elif re.fullmatch(r'[٠-٩0-9]+', h['title'].strip()) and s: at.setdefault(h['page'], []).append((s, num(h['title'].strip())))
        cur = None
        for i, p in enumerate(P, 1):
            v = at.get(i)
            if v:
                assert len({z[0] for z in v}) == 1, v
                cur = [v[0][0], v[0][1], v[-1][1], []]; segs.append(cur)
            if cur: cur[3] += [[l.strip(), i, i] for l in body(p['text'], kind).split('\n') if l.strip()]
    else:
        pages = [(i, body(p['text'], kind)) for i, p in enumerate(P, 1) if str(p['vol']).isdigit() and i >= c.get('start', 1)]
        rows = lines_of(pages, kind)
        if kind == 'brackets': segs = split_brackets(rows, rep, slug)
        else:
            rows = [r for r in rows if r[0] not in ('سورة الفاتحة', 'ومن سورة الحمد')]
            if kind == 'numbers': rows.insert(0, ['\u2039سورة الفاتحة\u203a', 1, 1])
            heads = [n for n, r in enumerate(rows) if SURA.match(r[0]) or 'أمّ الكتاب' in r[0] and '\u2039' in r[0] or r[0].startswith('ومن سورة النساء القصرى')]
            pg = {}
            for h in H:
                m = re.match(r'\[سورة [^(]*\(([٠-٩]+)\)', h['title'])
                if m: pg.setdefault(num(m[1]), h['page'])
            starts, s = {}, 0
            for n in heads:
                s += 1
                # سور لم يتكلم عليها المؤلف: يُعرف رقم السورة من فهرس الكتاب حيث وُجد
                while pg and s < 114 and (s not in pg or pg[s] < rows[n][1]) and any(k > s and q >= rows[n][1] for k, q in pg.items()): s += 1
                starts[n] = s
            print(slug, 'رؤوس السور', len(heads), 'آخرها', s)
            if os.environ.get('DEBUG'): print([(v, rows[n][0][:40]) for n, v in starts.items()])
            segs = split_marked(rows, kind, starts, rep, bad)
    G = finish(segs, kind, rep)
    pgs, spn, miss, cover, chunks, total = {}, {}, {}, 0, {}, 0
    shutil.rmtree(f'{OUT}/{slug}', ignore_errors=True); os.makedirs(f'{OUT}/{slug}')
    for s in range(1, 115):
        rows, have = [], set()
        for a, b, ls in G.get(s, []):
            t = text_of(ls, s, a, b, kind, rep)
            if not t: continue
            assert not have & set(range(a, b + 1)), (s, a, b)
            have |= set(range(a, b + 1)); total += len(t)
            f, z = P[min(l[1] for l in ls) - 1], P[max(l[2] for l in ls) - 1]
            pgs[f'{s}:{a}'] = [int(f['vol']), f['page'], int(z['vol']), z['page']]
            if b > a: spn.setdefault(str(s), []).append([a, b])
            rows.append([a, b, t])
        gone = [a for a in range(1, AYAT[s] + 1) if a not in have]
        if gone: miss[str(s)] = gone if have else 'all'
        cover += len(have)
        files, size = [], 0
        for r in rows:
            n = len(r[2].encode())
            if not files or size + n > CHUNK: files.append([]); size = 0
            files[-1].append(r); size += n
        if len(files) > 1: chunks[str(s)] = [f[0][0] for f in files[1:]]
        for k, f in enumerate(files):
            with open(f"{OUT}/{slug}/{s}{f'-{f[0][0]}' if k else ''}.json", 'w', encoding='utf-8') as h:
                json.dump(f, h, ensure_ascii=False, separators=(',', ':'))
    print(slug, 'آيات', cover, 'مقاطع', sum(map(len, G.values())), 'سور بلا كلام', [s for s in miss if miss[s] == 'all'], 'حروف', total, rep, 'علامات مردودة', len(bad))
    return dict(pages=pgs, spans=spn, miss=miss, cover=cover, chunks=chunks), bad

def main():
    load = lambda n: json.load(open(f'{ROOT}/content/tafsir/{n}.json', encoding='utf-8'))
    books, sp, pg = load('books'), load('spans'), load('pages')
    for slug, c in BOOKS.items():
        r, bad = run(slug, c)
        for b in bad: print('   مردودة', *b)
        b = next((b for b in books['books'] if b['slug'] == slug), None)
        if not b: print('   تنبيه: الكتاب غير معرّف في books.json:', slug); continue
        b['cover'] = r['cover']; b['local'] = r['chunks']  # local: النص مستضاف في الموقع، ومعه أوائل الملفات التالية للسور الطويلة
        sp['spans'][slug], sp['cover'][slug], pg['pages'][slug] = r['spans'], r['cover'], r['pages']
        sp['miss'].pop(slug, None)
        if r['miss']: sp['miss'][slug] = r['miss']
    for n, o, k in (('books', books, dict(indent=1)), ('spans', sp, dict(separators=(',', ':'))), ('pages', pg, dict(separators=(',', ':')))):
        with open(f'{ROOT}/content/tafsir/{n}.json', 'w', encoding='utf-8') as f: json.dump(o, f, ensure_ascii=False, **k)

if __name__ == '__main__':
    main()
