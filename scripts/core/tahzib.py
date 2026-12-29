"""اختلاف المصاحف في التحزيب والأثمان، لفهرس المصحف: يكتب public/tahzib.json.

المصادر:
- sites/marqum/data/marqum.dump: علامات ۞ في مصاحف المجمع (جدول divisions): أرباع المشارقة الـ240،
  وأثمان ورش وقالون والدوري والسوسي. ولا تُعلَّم في ملفات المغاربة الأثمان التي تبدأ بها السور.
- data/tahzib/shathili.json: أثمان مصحف الشاذلي المطبوع (ورش) كاملة، وتُضبط بها أرقام الأثمان.
- sites/maknaz/data/ghayth/book.json: كلام الصفاقسي في «غيث النفع» على منتهى كل ربع والخلاف فيه.

العلامات تُؤخذ كما هي كلها. وما نقص عن 480 يُكمَّل من أوائل السور وحدها، باختيار ما يستوي به التقسيم
ويوافق الشاذلي، ويوسم في الناتج (c) ليُعرف أنه مكمَّل لا منقول من الملف.

الاستعمال (من جذر المستودع، ويلزمه pg_restore): python3 scripts/core/tahzib.py
"""
import csv, json, re, subprocess

SCHEMES = [(4, 'ورش'), (3, 'قالون'), (5, 'الدوري والسوسي')]
DUMP = 'sites/marqum/data/marqum.dump'
OUT = 'public/tahzib.json'


def table(name):
    sql = subprocess.run(['pg_restore', '-a', '-n', 'quran', '-t', name, '-f', '-', DUMP],
                         check=True, capture_output=True, text=True).stdout
    body = sql[re.search(r'^COPY .*$', sql, re.M).end() + 1:]
    return [ln.split('\t') for ln in body[:body.index('\n\\.')].split('\n')]


words = sorted((int(s), float(slot), int(i), b == 't') for i, s, slot, b, _ in table('words'))
pos = {w[2]: n for n, w in enumerate(words)}
key, text = {}, {}
rows = list(csv.DictReader(open('data/core/words.tsv', encoding='utf8'), delimiter='\t'))
for r in rows:
    text[r['key']] = r['text']
    if r['marqum_id']: key[pos[int(r['marqum_id'])]] = r['key']
at = {k: p for p, k in key.items()}
first = {}
for n, w in enumerate(words):
    if w[0] == 1 or not w[3]: first.setdefault(w[0], n)
marks = {}
for _, scheme, unit, _, w, _ in table('divisions'):
    if unit in ('rub', 'thumn'): marks.setdefault(int(scheme), []).append(pos[int(w)])
for m in marks.values(): m.sort()
AVG = len(words) / 480


def key_of(p):
    while p not in key: p += 1
    return key[p]


def grid():
    out = []
    for s in json.load(open('data/tahzib/shathili.json', encoding='utf8'))['starts']:
        sura, a = s.rstrip('+').split(':')
        if s.endswith('+'):  # في أثناء الآية: موضعه من علامة ورش نفسها
            p, = [p for p in marks[4] if re.fullmatch(rf'{s[:-1]}:(?!1$)\d+', key_of(p))]
        else: p = first[int(sura)] if a == '1' else at[f'{s}:1']
        out.append(p)
    assert out == sorted(out) and len(out) == 480
    return out


def complete(ms, g):
    """480 ثمنًا: العلامات كلها، وما نقص من أوائل السور. الكلفة: البعد عن الشاذلي، واختلاف طول الثمن عن المتوسط."""
    known = set(ms)
    cand = sorted(known | set(first.values()))
    best = [{} for _ in cand]  # {عدد الأثمان: (الكلفة، السابق)}
    off = lambda p, j: ((p - g[j - 1]) / AVG) ** 2
    assert cand[0] == first[1]
    best[0][1] = (0, None)
    for i, p in enumerate(cand[1:], 1):
        for h in range(i - 1, -1, -1):
            q = cand[h]
            gap = .3 * ((p - q) / AVG - 1) ** 2
            for j, (c, _) in best[h].items():
                if j < 480 and abs(p - g[j]) < 1.5 * AVG:
                    v = c + gap + off(p, j + 1)
                    if v < best[i].get(j + 1, (1e9,))[0]: best[i][j + 1] = (v, h)
            if q in known: break
    last = max(i for i, p in enumerate(cand) if p in known)
    i = min((i for i in range(last, len(cand)) if 480 in best[i]),
            key=lambda i: best[i][480][0] + .3 * ((len(words) - cand[i]) / AVG - 1) ** 2)
    out, j = [], 480
    while i is not None:
        out.append(cand[i]); i, j = best[i][j][1], j - 1
    out.reverse()
    assert len(out) == 480 and known <= set(out)
    return out, [n for n, p in enumerate(out) if p not in known]


bare = lambda t: re.sub('[\u064b-\u0652\u0670]', '', t)
END = re.compile(r'(?:منتهى|تمام|ختام) (?:ال)?(?:ربع|نصف|حزب)|(?:منتهى|تمام|ختام) (?:نصف|ربع) الحزب')

STOP = re.compile('منتهى|تمام|ختام')
HEAD = re.compile(r'(?<!\S)(?!و?(?:هو|قيل|وقيل)\b)\S+ ?\*? (?:الثاني )?(?:لا يخفى )?(?:و?هو )?(?=تام|كاف)')


def ghayth(rub):
    """{رقم الربع الذي يبدأ بعد الموضع: [النص، الصفحة]}، ولا يُؤخذ إلا ما وافق موضعه أول ربع أو كان أقرب إليه من غيره."""
    out, left = {}, []
    book = json.load(open('sites/maknaz/data/ghayth/book.json', encoding='utf8'))

    def walk(o):
        if isinstance(o, dict):
            if isinstance(o.get('t'), str): yield o
            for v in o.values(): yield from walk(v)
        elif isinstance(o, list):
            for v in o: yield from walk(v)
    for o in walk(book):
        for para in o['t'].split('\n'):
            m = END.search(bare(para))
            if not m or not o.get('k'): continue
            # الموضع: آخر الآية التي فيها آخر كلمة رُبط بها النص
            s, a, _ = map(int, o['k'][-1].split(':'))
            nxt = at.get(f'{s}:{a + 1}:1', first.get(s + 1, len(words)))
            n = min(range(1, 241), key=lambda n: abs(rub[n] - nxt))
            if abs(rub[n] - nxt) > .8 * AVG: left.append((o['k'][-1], para[:80])); continue
            # يُحذف ما قبل الكلمة الموقوف عليها من أحكام القراءة، والباقي بلفظه
            e = next((x.start() for x in STOP.finditer(para)), len(para))
            h = [x.start() for x in HEAD.finditer(para[:e])]
            cut = para[h[-1]:] if h and e > 90 else para
            cut = re.sub(r'\s+', ' ', cut.replace('*', ' ')).replace(' ،', '،').strip()
            # الكلمة الموقوف عليها هي آخر الآية: تُحذف واو العطف قبلها، وإن لم تكن أول النص اقتُصر على ذكر المنتهى
            end = [v for q, v in ((q, text[key[q]]) for q in range(max(0, nxt - 6), nxt) if q in key)][-2:]
            sk = lambda x: re.sub('[^بتثجحخدذرزسشصضطظعغفقكلمنه]', '', bare(x))
            w0 = cut.split()[0]
            if w0[0] == 'و' and any(sk(w0) == sk(x) for x in end) and not any(bare(x)[0] == 'و' and sk(x) == sk(w0) for x in end): cut = cut[1:]
            elif not any(sk(' '.join(cut.split()[:3])).startswith(sk(x)) or sk(x).startswith(sk(w0)) for x in end) and e > 90: cut = para[e:].replace('*', '').strip()
            cut = re.sub('، وهي أطول آية نزلت.*', '.', cut)
            out.setdefault(n + 1, [cut, o['p'], nxt])
    return out, left


def main():
    g = grid()
    rub = marks[1] + [len(words)]
    data = {'m': [], 't': [], 'c': [], 'x': {}}
    for sid, name in SCHEMES:
        t, c = complete(marks[sid], g)
        ks = [key_of(p) for p in t]
        data['m'].append(name); data['t'].append([k[:-2] if k.endswith(':1') else k for k in ks]); data['c'].append([i + 1 for i in c])
        for k in ks:
            s, a, w = map(int, k.split(':'))
            data['x'][k[:-2] if w == 1 else k] = ' '.join(filter(None, (text.get(f'{s}:{a}:{w + i}') for i in range(4))))
        gaps = sorted(((y - x) / AVG, key_of(x)) for x, y in zip(t, t[1:]))
        print(name, len(marks[sid]), 'علامة، والمكمَّل', len(c), [key_of(t[i])[:-2] for i in c], gaps[:3], gaps[-3:])
    gh, left = ghayth(rub)
    # المختلف فيه بين المصاحف من أوائل الأرباع، ومعه كلام غيث النفع
    dif = [n for n in range(1, 241) if len({rub[n - 1], *(at[k if k.count(':') == 2 else k + ':1'] for k in (t[2 * n - 2] for t in data['t']))}) > 1]
    data['d'] = dif
    data['g'] = {str(n): gh[n][:2] for n in dif if n in gh}
    print('أرباع مختلف فيها:', len(dif))
    print('غيث النفع:', len(gh), 'لم يُربط:', len(left), left[:8], 'ليس فيه:', [n for n in range(2, 242) if n not in gh])
    json.dump(data, open(OUT, 'w', encoding='utf8'), ensure_ascii=False, separators=(',', ':'))


if __name__ == '__main__':
    main()
