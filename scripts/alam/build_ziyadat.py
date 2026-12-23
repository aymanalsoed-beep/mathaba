#!/usr/bin/env python3
"""زيادات كتب التراجم على «غاية النهاية»: يبحث عن كل مترجَم في الغاية في كتب التراجم المذكورة في BOOKS، فإن تعيّن صاحب
الترجمة أُثبت نصها كما هو: data/ghaya/ziyadat/<صفحة العرض>.json (مئة رقم في الملف كصفحات /أعلام/غاية-النهاية/).

الاستعمال: python3 -I scripts/alam/build_ziyadat.py <مجلد ملفات الكتب <رقم الشاملة>.json> [--report كتاب]
ويُنزَّل ما ليس في المجلد من https://files.turath.io/books-v3/. ويُشغَّل بعد build_ghaya.py وbuild_marifa.py.

الناتج {معرّف الترجمة: [{k: رقم الكتاب، l: «جزء/صفحة»، s: صفحة الشاملة، t: النص، m: ١ إن اختُصر، d: سنة الوفاة فيه}]}
والمطابقة بسلسلة النسب والكنية والنسبة وسنة الوفاة والأسماء المشتركة في الترجمتين من الشيوخ والتلاميذ.
وما لم يتعيّن يُترك: الخطأ في ترك ترجمة أهون من نسبتها إلى غير صاحبها.
"""
import html, json, math, os, re, sys, urllib.request
from collections import Counter, defaultdict
from multiprocessing import Pool

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build_marifa as M  # noqa: E402  (التطبيع وألفاظ العدد)

OUT = os.path.join(M.ROOT, 'data', 'ghaya', 'ziyadat')
URL = 'https://files.turath.io/books-v3/%s.json'
BOOKS = ['1686', '5816', '30743', '736', '22788', '71', '9788', '729', '10525', '159', '6608', '1000', '1030', '3722', '10906', '35100',
         '1583', '745', '6677', '131', '6739', '11682', '31366', '6730', '9767', '6674', '6675', '6744', '27084']
CAP = 4000  # أطول من ذلك يُختصر أوله ويُحال على بقيته برابطه
NUM = re.compile(r'^\s*(?:\[?[٠-٩]+\s*[أب]?\]?\s*[-–ـ.]\s*|\[[٠-٩]+\s*[أب]?\]\s*)(?=\S)')
# «الصلة»: كثير من تراجمه بلا رقم ولا عنوان في النسخة الرقمية: «فلان بن فلان: من أهل كذا؛ يكنى…»
BARE = {'22788': re.compile(r'^(?!و?(?:قال|حدث|روى|ذكر|أخبر|سمع|قرأ|توفي|من |ومن |كان|وكان))[^.:؛]{3,30} (?:بن|ابن) [^.:]{2,110}[:؛] ?(?:و?يكنى|من |سكن|و?يعرف|قرطبي|نزل|أصله|روى)')}
HU = re.compile(r'(ثلاث|اربع|خمس|ست|سبع|ثمان|تسع)(?:ي)? (?=مايه)')
DEAD = re.compile(r'(?:و?توفي|و?مات|وفاته|موته|و?قتل|و?استشهد)(?: (?!و?ولد|و?مولده?|وكان|حدود)\S+){0,14}? سنه ((?:\S+ ?){1,6})')
ISM_AL = {'القاسم', 'الحسن', 'الحسين', 'العباس', 'الفضل', 'الوليد', 'الحارث', 'الاسود', 'المبارك', 'المظفر', 'النضر', 'الليث', 'الضحاك',
          'المغيره', 'المفضل', 'المويد', 'المعافي', 'المنهال', 'الهيثم', 'الاشعث', 'العلا', 'الصباح', 'الربيع', 'الخضر', 'المطلب', 'الخليل',
          'المنتجب', 'الازرق', 'السايب', 'النعمان', 'المنذر', 'الحكم', 'الصقر', 'الجارود'}
# كتب يتقدم الترجمةَ فيها لقبٌ أو شهرة فيها «ابن»، فلا يكون النسب أول ما في المدخل
TITLED = {'10906', '6677', '1000', '1583', '159', '1686', '131', '35100', '3722'}
TITLE = {'الحافظ', 'الشيخ', 'الفقيه', 'الامام', 'المقري', 'القاضي', 'الشريف', 'الاجل', 'الخطيب', 'الاستاذ', 'الكبير', 'العلامه', 'الزاهد', 'الاديب'}
# بعد هذه الألفاظ تأتي أسماء الشيوخ والرواة، فلا يُطلب صاحب الترجمة بعدها
VERB = {'حدث', 'عم', 'اخي', 'خال', 'جد', 'مولي', 'ذكر', 'ذكره', 'قال', 'روي', 'سمع', 'راي', 'قرا', 'اخذ', 'تلا', 'يروي', 'يحدث', 'سمعت', 'اخبرنا', 'حدثنا', 'صاحب', 'والد', 'اخو', 'تلميذ', 'روت', 'ابنه', 'ابنت', 'بنت'}
FILL = {'بن', 'ابن', 'ابي', 'ابو', 'ابا', 'و', 'عن', 'علي', 'قرا', 'من', 'في', 'عليه', 'سنه', 'قال', 'ثم', 'وعن', 'وابي', 'وابو'}
COMMON = {'المقري', 'الامام', 'القران', 'الشيخ', 'الحافظ', 'القاري', 'الاستاذ', 'القراات', 'المعروف', 'القراه', 'الله', 'الدين', 'الحسن',
          'الحسين', 'القاسم'}
# مطابقات رُدّت باليد: صاحبها غير صاحب الترجمة (اللقب والوفاة مختلفان)
DROP = {('2761','6677'), ('705','159'), ('1928','6739'), ('458','736'), ('316','6674'), ('3197','10906'), ('1535','6608'), ('479','30743'), ('1487','736'), ('3944','35100'), ('1326','5816'), ('3540','736'), ('3540','35100'), ('2692','736'), ('3485','10525'), ('335b','10906'), ('2794','6744'), ('354','6608'), ('3510','6677'), ('2229','71'), ('2229','6739'), ('461','131'), ('1370','6677'), ('774', '131'), ('2700', '6674'), ('3279', '159'), ('3351', '10906'), ('3351', '1583'),
        ('3117', '22788'), ('3117', '6674'), ('2680', '131'), ('189', '131'), ('2251', '35100'),
        ('2251', '6677'), ('1368', '10525'), ('874', '1686'),
        ('1378', '6677'), ('2160', '11682'), ('3621', '3722'),
        ('3757b', '10906'), ('3757b', '35100'), ('3757b', '6677')}
# زيادات الابن رُبطت بأبيه لاتفاق النسب في كتبها، فتُنقل إليه
MOVE = {'3267': '3415'}
# «أعيان العصر»: عنوان الترجمة التالية قد يخلو من علامته، وهو سطر قصير بعده «بن فلان» أو لقب
NEXT = re.compile(r'\n[^\n.،:؟]{6,45}\n(?=(?:بن|ابن|الشيخ|القاضي|السلطان|الإمام|الأمير|الصدر|الحافظ|المسند|الفقيه|الخطيب|المعم[ّ]?ر)[ :،])')
strip = lambda s: re.sub(r'\[\^\d+\]|"[^"\n]{1,25}"', '', s)


def years(t):
    num = {int(m[1].translate(M.D)) for m in re.finditer(r'(?:توفي|مات)(?: (?!ولد|مولد)\S+){0,10}? سنة ([٠-٩]{3})(?![٠-٩])', t)}
    t = HU.sub(r'\1', re.sub(r'\s+', ' ', M.norm(t)))
    out = num
    for m in DEAD.finditer(t):
        y = 0
        for w in m[1].split():
            w2 = w[1:] if w.startswith('و') and w != 'واحد' else w
            v = M.ONES.get(w2) or M.TENS.get(w2) or M.HUND.get(w2)
            if v is None:
                break
            y += v
        if y:
            out.add(y)
    return out


def ends(t):  # الوفاة في أول الترجمة أو آخرها
    return years(t[:2500] + ' . ' + t[-1500:])


def book(src, b):
    """مداخل الكتاب: [صفحة الشاملة، النص]، وخريطة صفحاته المطبوعة"""
    p = os.path.join(src, b + '.json')
    if not os.path.exists(p):
        urllib.request.urlretrieve(URL % b, p)
    raw = json.load(open(p, encoding='utf-8'))
    pr = next((v for d in raw.values() if isinstance(d, dict) for v in d.values()
               if isinstance(v, dict) and v and re.match(r'.*,\S', str(next(iter(v))))), {})
    out = []
    for s, pg in enumerate(raw['pages'], 1):
        for ln in pg['text'].split('_________')[0].split('\n'):
            t = re.sub(r'<[^>]+>', '', ln).strip()
            if not t:
                continue
            if '<span data-type' in ln or "data-type='title" in ln or NUM.match(t) or b == '5816' and t[0] == '•' or b in BARE and BARE[b].match(t):
                out.append([s, t])
            elif out:
                out[-1][1] += '\n' + t
    # وما كثرت فيه الأرقام فهو من فهارس الكتاب
    out = [x for x in out if len(re.findall('[٠-٩]', x[1][:1500])) < .06 * min(len(x[1]), 1500) or len(x[1]) < 150 and b != '10525']
    return [x for x in out if len(x[1]) > 25], {v: k for k, v in pr.items()}


def units(s):
    w = M.norm(re.sub(r'[٠-٩]+|﵁|﵀', '', s)).split()
    o, i = [], 0
    while i < len(w):
        if w[i] in ('عبد', 'عبيد') and i + 1 < len(w) and (w[i + 1].startswith('ال') or w[i + 1] in ('ربه', 'مناف', 'شمس')):
            o.append(w[i] + w[i + 1]); i += 2
        elif w[i] in ('ابي', 'ابو', 'ابا') and i + 1 < len(w):
            n = 2 if w[i + 1] == 'عبد' and i + 2 < len(w) else 1
            o.append('ابو' + ''.join(w[i + 1:i + 1 + n])); i += 1 + n
        else:
            o.append('بن' if w[i] == 'ابن' else w[i]); i += 1
    return o


def chains(o, limit):
    """سلاسل النسب «فلان بن فلان بن فلان» البادئة في أول limit من الكلمات"""
    out = []
    for j in range(1, min(limit, len(o) - 1)):
        if o[j] == 'بن' and o[j - 1] != 'بن' and (not o[j - 1].startswith('ال') or o[j - 1] in ISM_AL) and (j < 2 or o[j - 2] != 'بن'):
            # «فلان ابن الشيخ أبي فلان محمد بن أحمد»: محمد أبو صاحب الترجمة لا هو
            z = next((q for q in range(j - 2, 0, -1) if o[q] == 'بن'), 0)
            gap = o[z + 1:j - 1]
            if z and gap and o[z - 1] != 'فاصل' and all(g in TITLE or g.startswith('ابو') for g in gap):
                break
            c, k = [o[j - 1]], j
            while k + 1 < len(o) and o[k] == 'بن':
                c.append(o[k + 1]); k += 2
            out.append(c)
    return out


def bigrams(t):
    w = [x for x in M.norm(strip(t)).split() if x not in FILL]
    w = [x[1:] if x.startswith('و') and len(x) > 4 else x for x in w]
    return {(a, b) for a, b in zip(w, w[1:]) if len(a) > 2 and len(b) > 2}


def ghaya():
    G = {x['i']: x for x in json.load(open(M.GHAYA, encoding='utf-8'))['items'] if x['k'] == 't'}
    mar = defaultdict(str)
    for m in json.load(open(M.OUT, encoding='utf-8'))['items']:
        if 'g' in m:
            mar[m['g']] += '\n' + m['t']
    info = {}
    for i, g in G.items():
        h, body = strip(g.get('h', '')), strip(g['t'])
        c = chains(units(h), 3)[:1]
        c2 = chains(units(body[:300]), 3)[:1]
        a = c[0] if c else []
        if c2 and len(c2[0]) > len(a) and c2[0][:2] == a[:2]:
            a = c2[0]
        info[i] = {'q': M.toks(h, 12) if len(M.toks(h, 12)) > 1 else M.toks(body, 8), 'a': a, 'A': set(units(h)) | set(units(body[:260])[:26]),
                   'y': years(body) | years(mar[i]) | ({g['d']} if g.get('d') else set()), 'b': bigrams(body + ' ' + mar[i]),
                   'd': g.get('d')}
    df = Counter(b for x in info.values() for b in x['b'])
    for x in info.values():
        x['b'] = {b for b in x['b'] if df[b] <= 15}
    return G, info


def judge(x, t, U, C, Y, B):
    """(مقبول؟، الدرجة، [ما اتفق من النسب، طول أقصر النسبين، أحدهما مختصر الآخر، المشترك من الكنى والنسب، فرق الوفاة، الأسماء المشتركة])"""
    best = None
    a = x['a']
    for c in C:
        if not a or a[0] != c[0]:
            continue
        n = 0
        while n < min(len(a), len(c)) and a[n] == c[n]:
            n += 1
        sh, lo = (a, c) if len(a) <= len(c) else (c, a)
        it = iter(lo)
        r = (n, all(z in it for z in sh), len(sh), c)
        if best is None or r[:2] > best[:2]:
            best = r
    if best is None:
        return None
    n, sub, m, c = best
    ch = set(a) | set(c)
    ex = {w for w in (x['A'] & set(U[:34])) - ch - COMMON if w not in M.STOP and len(w) > 3 and w.startswith(('ال', 'ابو'))}
    # قد تسقط المئة من نص الوفاة، إلا من صحّت وفاته قبل المئة في الغاية
    gy = {p for p in x['y'] if p > 99} or x['y']
    early = x['d'] is not None and x['d'] < 100
    y = min((abs(p - z) if p > 99 and z > 99 or early else abs(p % 100 - z % 100) for p in gy for z in Y), default=None)
    ev = sum(1 for g in x['b'] & B if not (g[0] in ch and g[1] in ch))
    k, full = len(ex), n == m or sub
    if y is not None and y > 3:
        ok = n >= 2 and full and k >= 2 and ev >= 6 and (y <= 30 or n >= 4)
    elif y:  # قاربه ولم يوافقه: قد يكون سميَّه
        ok = full and n >= 2 and (n >= 3 and k >= 1 or k >= 3 or ev >= 2 and k >= 1) or n >= 3 and k >= 2 and ev >= 2 or k >= 3 and ev >= 3
    elif y is not None:
        ok = n >= 2 and full and (k >= 1 or ev >= 1) or n >= 2 and k >= 2 or n >= 3 and (k >= 1 or ev >= 2) or full and k >= 3 or k >= 3 and ev >= 3
    else:
        ok = n >= 2 and full and (n >= 4 and k >= 1 or n >= 3 and k >= 2 and (ev or k >= 3) or k >= 3 and ev >= 1 or k >= 1 and ev >= 2) \
            or n >= 2 and k >= 2 and ev >= 3
    ok = ok or full and k >= 1 and ev >= 12 and (y is None or y <= 30)
    s = n * 2 + k * 1.5 + (3 if y == 0 else 1 if y is not None and y <= 3 else -4 if y is not None else 0) + (0 if full else -2) + min(ev, 12) * .7
    return bool(ok), round(s, 1), [n, m, sub, sorted(ex), y, ev]


def clean(t):
    t = NUM.sub('', html.unescape(t)).lstrip('• ')
    t = re.sub(r'\s*\(\^?[٠-٩]+\)', '', t)
    t = re.sub(r'\[\s*(?:ص|ق|و)?\s*[:=]?\s*[٠-٩]+\s*(?:/\s*)?[أبوظ]?\s*\]', '', t)
    t = re.sub(r'(?<=[ء-ي\u064b-\u0652])[٠-٩]{1,2}(?![٠-٩])', '', t)
    t = re.sub(r' \*+(?: \* )?(?=\s|$)', '', t)
    t = re.sub(r'[ \t]+', ' ', t)
    return re.sub(r' +([،.؛:؟])', r'\1', t).strip()


def run(arg):
    src, b = arg
    E, pr = book(src, b)
    G, info = GH
    F = [M.toks(re.sub(r'[٠-٩]+', '', t[:420]).replace('\n', ' '), 26) for _, t in E]
    df, inv, n = Counter(w for f in F for w in set(f)), defaultdict(list), len(E)
    for i, f in enumerate(F):
        for w in set(f):
            inv[w].append(i)
    idf = lambda w: math.log((n + 50) / (df[w] + 1))
    cache, out, weak = {}, {}, []
    for i, x in info.items():
        sc = Counter()
        for w in set(x['q']):
            if w in df and df[w] <= n * .25:
                for e in inv[w]:
                    sc[e] += idf(w)
        r = []
        for e, _ in sc.most_common(10):
            if e not in cache:
                t = E[e][1]
                U = units(t[:420].replace('\n', ' فاصل '))
                cut = next((k for k, w in enumerate(U) if w in VERB), len(U))
                cache[e] = (t, U, chains(U[:cut + 1], 22)[:3 if b in TITLED else 1], ends(t), bigrams(t[:9000]))
            j = judge(x, *cache[e])
            if j and not re.search(r'تقدم ذكره|يأتي ذكره|سيأتي', E[e][1][:300] if len(E[e][1]) < 300 else ''):
                r.append((*j, e))
        r.sort(key=lambda z: z[:2], reverse=True)
        if not r:
            continue
        if r[0][0] and not (len(r) > 1 and r[1][0] and r[0][1] - r[1][1] < 1):
            out[i] = r[0][1:]
        elif r[0][1] > 5:
            weak.append((i, r[0]))
    by = defaultdict(list)
    for i, z in out.items():
        by[z[2]].append((z[0], i))
    for l in by.values():  # مدخل واحد لرجلين في الغاية: للأقوى
        for _, i in sorted(l, reverse=True)[1:]:
            del out[i]
    res = {}
    for i, (s, w, e) in out.items():
        p, t = E[e]
        if (i, b) in DROP:
            continue
        if b == '131' and (m := NEXT.search(t, 60)):
            t = t[:m.start()]
        t2, y = clean(t), ends(t)
        it = {'k': int(b), 's': p, 't': t2}
        if p in pr:
            v, q = pr[p].rsplit(',', 1)
            it['l'] = f'{v}/{q}'
        if len(t2) > CAP:
            cut = max(t2.rfind(c, 0, CAP) for c in '.\n')
            it['t'], it['m'] = t2[:cut + 1 if cut > CAP // 2 else t2.rfind(' ', 0, CAP)].strip(), 1
        if len(y) == 1 and next(iter(y)) > 99:
            it['d'] = next(iter(y))
        res[i] = (it, s, w)
    return b, len(E), res, [(i, G[i].get('h'), z[1:3], E[z[3]][1][:90]) for i, z in weak]


def main():
    global GH
    src = sys.argv[1]
    GH = ghaya()
    rep = sys.argv[3] if '--report' in sys.argv else None
    todo = [rep] if rep else BOOKS
    every = defaultdict(list)
    with Pool(4) as p:
        for b, n, res, weak in p.imap(run, [(src, b) for b in todo], chunksize=1):
            print(b, 'مداخل', n, 'ارتبط', len(res), 'لم يتعيّن', len(weak), flush=True)
            for i, (it, s, w) in res.items():
                every[i].append(it)
                if rep:
                    print(s, i, GH[0][i].get('h', '')[:70], GH[0][i].get('d'), '=>', it['t'][:90].replace('\n', '⏎'), w)
            if rep:
                print('--- لم يتعيّن')
                for z in weak:
                    print(*z)
    if rep:
        return
    for a, c in MOVE.items():
        every[c] += every.pop(a, [])
    # سنة الوفاة المستخرجة تُثبت إن قاربت ما في الغاية أو اتفق عليها كتابان، وما بعُد فأكثره تاريخ لغير الوفاة
    for i, l in every.items():
        n = Counter(x['d'] for x in l if 'd' in x)
        ref = GH[0][i].get('d') or (n.most_common(1)[0][0] if n else 0)
        for x in l:
            if 'd' in x and abs(x['d'] - ref) > 20 and n[x['d']] < 2:
                del x['d']
    os.makedirs(OUT, exist_ok=True)
    pages = defaultdict(dict)
    for i in GH[0]:
        if i in every:
            pages[(max(1, int(re.match(r'\d+', i)[0])) - 1) // 100 + 1][i] = every[i]
    for f in os.listdir(OUT):
        os.remove(os.path.join(OUT, f))
    for p, d in pages.items():
        json.dump(d, open(os.path.join(OUT, f'{p}.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    print('المترجَمون الذين لهم زيادة', len(every), 'والزيادات', sum(map(len, every.values())))


if __name__ == '__main__':
    main()
