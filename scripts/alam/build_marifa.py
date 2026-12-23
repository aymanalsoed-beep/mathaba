#!/usr/bin/env python3
"""يقطّع «معرفة القراء الكبار» للذهبي (ط دار الكتب العلمية، الشاملة 8349) إلى تراجمه، ويربط كل ترجمة بصاحبها
في «غاية النهاية» (data/ghaya/ghaya.json): data/ghaya/marifa.json.

المصدر: ملف الكتاب الرقمي https://files.turath.io/books-v3/8349.json (يُنزَّل إن لم يُعطَ مساره).
الاستعمال: python3 -I scripts/alam/build_marifa.py [مسار 8349.json] [--report]

الناتج {title, author, source, status, tabaqat, items}، وكل عنصر في items بترتيب الكتاب:
  i  معرّفه «طبقة-رقم» (وb/c إن تكرر الرقم في المطبوع)، b رقم الطبقة، n الرقم المطبوع
  p  الصفحة المطبوعة، s صفحة الشاملة، h أول نصه إلى آخر الاسم، t كلام الذهبي بلا حواشي المحقق
  g  معرّف ترجمته في الغاية، وعُيّن بالاسم والكنية والنسبة وسنة الوفاة، وإحالة المحقق إلى الغاية
"""
import json, math, os, re, sys, urllib.request
from collections import Counter

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
OUT = os.path.join(ROOT, 'data', 'ghaya', 'marifa.json')
GHAYA = os.path.join(ROOT, 'data', 'ghaya', 'ghaya.json')
URL = 'https://files.turath.io/books-v3/8349.json'
D = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
FIRST, LAST = 4, 398  # قبلها مقدمة الذهبي، وبعدها فهرس الطبعة
# ما تعيّن بالنظر في الترجمتين: {معرّفه هنا: معرّفه في الغاية، أو None إن لم يترجم له ابن الجزري}
FIX = {'14-15': '3415', '2-1': '1574', '7-42': '3521', '9-27': '3397', '10-25': '641', '17-35': '138', '18-9': '856', '15-5': '3646', '18-11': '2705',
       '17-48': None, '17-38': None, '18-10': None, '9-11': None, '7-34': None}


def load():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    if args:
        return json.load(open(args[0], encoding='utf-8'))
    with urllib.request.urlopen(URL) as r:
        return json.load(r)


def clean(s):
    s = re.sub(r'<[^>]+>', '', s)
    keep = []
    s = re.sub(r'\[[^\]\n]*: ?[٠-٩، -]+\]', lambda m: keep.append(m[0]) or f'\x00{len(keep) - 1}\x01', s)
    s = re.sub(r'(?:[،,] ?)?(?<![٠-٩])[٠-٩]{1,2}(?![٠-٩])', '', s)  # أرقام الحواشي؛ والسنون في الكتاب بالحروف
    s = re.sub(r'\x00(\d+)\x01', lambda m: keep[int(m[1])], s)
    s = re.sub(r' +([.،:؛])', r'\1', s)
    return re.sub(r'  +', ' ', s).strip()


def parse(raw):
    printed = {v: k for k, v in next(v for d in raw.values() if isinstance(d, dict) for v in d.values()
                                     if isinstance(v, dict) and '1,3' in v).items()}  # «جزء,صفحة» ← صفحة الشاملة
    tab, items, seen = [], [], Counter()
    for s, pg in enumerate(raw['pages'], 1):
        if not FIRST <= s <= LAST:
            continue
        body, _, notes = pg['text'].partition('_________')
        for ln in body.split('\n'):
            if (m := re.search(r'<span[^>]*>(الطبقة.*?)</span>', ln)):
                tab.append(clean(m[1]).rstrip(':').replace('-ﷺ﵃', 'ﷺ ﵃'))
                continue
            m = re.match(r'\s*([٠-٩]+)\s*[-–ـ]\s*(.*)', re.sub(r'<[^>]+>', '', ln))
            if m:
                n = int(m[1].translate(D))
                key = f'{len(tab)}-{n}'
                seen[key] += 1
                items.append({'i': key + ('' if seen[key] == 1 else 'abcdef'[seen[key] - 1]), 'b': len(tab) - 1, 'n': n,
                              'p': int(printed[s].split(',')[1]), 's': s, 't': clean(m[2]), '_r': []})
            elif items and clean(ln):
                items[-1]['t'] += '\n' + clean(ln)
        for v, p in re.findall(r'(?:الجزري|غاية النهاية)[^٠-٩\n]{0,12}([٠-٩]+)\s*/\s*([٠-٩]+)', notes):
            if items:
                for x in items:
                    if x['s'] in (s, s - 1):
                        x['_r'].append((int(v.translate(D)), int(p.translate(D))))
    for x in items:
        x['t'] = re.sub(r'\s*و?منهم:\s*$', '', x['t'])  # تمهيد لما بعدها
    return tab, items


def norm(s):
    s = re.sub(r'[\u064b-\u065f\u0670ـ]', '', s)
    s = re.sub('[أإآٱ]', 'ا', s).replace('ى', 'ي').replace('ة', 'ه').replace('ؤ', 'و').replace('ئ', 'ي')
    s = re.sub(r'(?<=\S)ء', '', s)
    return re.sub(r'[^ء-ي ]', ' ', s)


STOP = set('بن ابن ابو ابي ابا الامام الشيخ المقري الاستاذ الحافظ العلامه احد من في علي قرا عن مولي مولاهم ثم وقيل ويقال المعروف هو صاحب شيخ القراءات القرا'.split()) - {'علي'}


def toks(s, n):
    return [w for w in norm(s).split() if w not in STOP][:n]


ONES = dict(zip('احدي اثنتين ثلاث اربع خمس ست سبع ثمان تسع'.split(), range(1, 10))) | {'اثنين': 2, 'ثمانيه': 8, 'واحد': 1, 'ثماني': 8}
TENS = dict(zip('عشر عشرين ثلاثين اربعين خمسين ستين سبعين ثمانين تسعين'.split(), range(10, 100, 10))) | {'عشره': 10}
HUND = {'مايه': 100, 'مايتين': 200, 'ثلاثمايه': 300, 'اربعمايه': 400, 'خمسمايه': 500, 'ستمايه': 600, 'سبعمايه': 700}


def years(t):
    """السنون المذكورة بعد ألفاظ الوفاة"""
    out = set()
    for m in re.finditer(r'(?:و?توفي|و?مات|وفاته|موته)\b(.{0,90})', norm(t).replace('\n', ' ')):
        seg = re.search(r'سنه (.*)', m[1])
        if not seg:
            continue
        y = 0
        for w in seg[1].split()[:6]:
            w2 = w[1:] if w.startswith('و') and w != 'واحد' else w
            v = ONES.get(w2) or TENS.get(w2) or HUND.get(w2)
            if v is None:
                break
            y += v
        if y:
            out.add(y)
    return out


def link(items, gh):
    ents = [x for x in gh if x['k'] == 't']
    gt = [set(toks(x.get('h', ''), 30)) | set(toks(re.sub(r'\[\^\d+\]|"[^"]{1,25}"', '', x['t']), 22)) for x in ents]
    df = Counter(w for s in gt for w in s)
    idf = lambda w: math.log(len(ents) / (df[w] + .5)) if df[w] else 3.0
    rows = []
    for a, x in enumerate(items):
        q = toks(x['t'].split('\n')[0], 16)
        yr = years(x['t'])
        tot = sum(idf(w) for w in set(q)) or 1
        for b, e in enumerate(ents):
            sh = sum(idf(w) for w in set(q) & gt[b])
            if sh < 4:
                continue
            sc = sh / tot * 10
            y = e.get('d')
            if y and yr:
                d = min(abs(y - z) if z > 99 else abs(y % 100 - z) for z in yr)  # قد تسقط المئة من النص
                sc += 4 if d == 0 else 1 if d <= 2 else -2
            if any(v == e['v'] and 0 <= p - e['p'] <= 1 for v, p in x['_r']):
                sc += 3
            f = toks(e.get('h', ''), 1)
            if f and f[0] in q[:4]:
                sc += 1.5
            rows.append((sc, a, b))
    rows.sort(reverse=True)
    best, second = {}, {}
    for sc, a, b in rows:
        if a in best:
            second.setdefault(a, (sc, ents[b]['i']))
        else:  # وقد يكرر الذهبي الرجل في موضعين، فلا يُمنع تكرار الربط
            best[a] = (sc, ents[b])
    return best, second


def main():
    raw = load()
    tab, items = parse(raw)
    gh = json.load(open(GHAYA, encoding='utf-8'))['items']
    best, second = link(items, gh)
    byi = {x['i']: x for x in gh}
    if '--report' in sys.argv:
        for a, x in sorted(enumerate(items), key=lambda t: best.get(t[0], (0,))[0]):
            sc, e = best.get(a, (0, None))
            print(f"{sc:.1f}", f"{sc - second.get(a, (0,))[0]:.1f}", x['i'], x['t'][:75].replace('\n', '⏎'), sorted(years(x['t'])),
                  '=>', e and (e['i'], e['h'][:75], e.get('d')), sep=' | ')
        return
    for a, x in enumerate(items):
        x.pop('_r')
        sc, e = best.get(a, (0, None))
        g = FIX[x['i']] if x['i'] in FIX else e['i'] if e else None
        if g:
            assert g in byi, g
            x['g'] = g
    json.dump({'title': 'معرفة القراء الكبار على الطبقات والأعصار', 'author': 'شمس الدين الذهبي (ت ٧٤٨هـ)',
               'source': 'https://shamela.ws/book/8349', 'status': 'draft', 'tabaqat': tab, 'items': items},
              open(OUT, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    print(len(tab), 'طبقة،', len(items), 'ترجمة، المربوط بالغاية', sum('g' in x for x in items), '، وما لم يربط:', [x['i'] for x in items if 'g' not in x])


if __name__ == '__main__':
    main()
