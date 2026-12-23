#!/usr/bin/env python3
"""يقطّع «غاية النهاية» لابن الجزري (ط الخانجي، ت برجستراسر، الشاملة 12040) إلى تراجمه: data/ghaya/ghaya.json.

المصدر: ملف الكتاب الرقمي https://files.turath.io/books-v3/12040.json (يُنزَّل إن لم يُعطَ مساره).
الاستعمال: python3 -I scripts/alam/build_ghaya.py [مسار 12040.json]

الناتج {title, author, source, status, babs, items}، وكل عنصر في items بترتيب الكتاب:
  i  معرّفه في الرابط (رقم الترجمة، أو رقم ما قبلها + b/c إن لم يكن لها رقم في المطبوع)
  k  نوعه: t ترجمة، x إحالة («هو فلان يأتي»)، l سرد الكنى والأنساب والأبناء في آخر الباب
  n  الرقم المطبوع، b رقم الباب، v الجزء، p الصفحة، s صفحة الشاملة
  h  اسمه من فهرس المطبوع (للترجمة) أو من أول نصها، d سنة وفاته إن صرّح بها النص، مستخرجة آليًّا
  t  النص بلا حواش، وموضع الحاشية فيه [^رقم]، وf حواشي المحقق {رقم: نص}
  q  الموضع في طبعة دار اللؤلؤة «ج/ص» (scripts/alam/ghaya_lulua.py)، وe تنبيه على ما أُصلح
وبعده يُشغَّل ghaya_lulua.py لتعيين q للتراجم الجديدة (وما سبق تعيينه محفوظ).
"""
import json, math, os, re, sys, urllib.request
from collections import Counter

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
OUT = os.path.join(ROOT, 'data', 'ghaya', 'ghaya.json')
URL = 'https://files.turath.io/books-v3/12040.json'
LAST = 1059  # آخر صفحة في التراجم
TAIL = [1061, 1062, 1060]  # تتمة باب الياء وخاتمة المؤلف، وصفحاتها مقدَّم بعضها على بعض في النسخة الرقمية؛ وبعدها الفهارس
D = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
AR = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')

LUL = 'سقط من النسخة الرقمية لطبعة الخانجي، وأُثبت من طبعة دار اللؤلؤة'
# مواضع نُظر فيها بالعين في صورة طبعة دار اللؤلؤة (ج1/ص440–441، ج3/ص3–4).
RENUM = {'أحمد بن محمد الداجوني البغدادي الأدمي': 632, '"ج" أحمد بن محمد أبو بكر الدجاجي': 633,
         '"ج" أحمد بن محمد أبو العباس الهمداني': 634}
MISSING = [
    (2534, 'غازي بن قيس أبو محمد الأندلسي، إمام جليل وثقة ضابط، كان مؤدبًا بقرطبة، ثم رحل فحج، وأخذ القراءة عرضًا وسماعًا عن نافع بن أبي نعيم وضبط عنه اختياره، والموطأ عن الإمام مالك بن أنس، وهو أول من أدخل قراءة نافع وموطأ مالك إلى الأندلس، فيقال أنه كان يحفظه بحيث لا يسقط منه ياء ولا واوا، وصحح مصحفه على مصحف نافع ثلاث عشرة مرة، روى عنه ابنه عبد الله، وعثمان بن أيوب، وأصبغ بن خليل وعبد الملك بن حبيب، وهو المذكور في الرائية بقوله:\nهيئ يهيئ مع السيئ به ألف ... في يائه رسم الغازي وقد نكرا\nقال أصبغ بن خليل: سمعت غازي بن قيس يقول: والله ما كذبت كذبة منذ اغتسلت، ولولا أن عمر بن عبد العزيز قاله ما قلته، وما قاله عمر -﵁- فخرًا ولا رياء، ولا قاله إلا ليقتدى به، وقال الداني: كان خيرًا فاضلًا فقيهًا عالمًا أديبًا ثقة مأمونًا، مات سنة تسع وتسعين ومائة.'),
    (2535, 'غالب بن حسن بن أحمد بن سيد بونة أبو تمام الخزاعي الأندلسي الغرناطي، مقرئ حاذق صالح، قرأ السبع على أبيه، قرأ عليه عبد الحق بن علي بن عبد الله الأنصاري شيخ أبي حيان.'),
    (2536, 'غالب بن عبد الله أبو تمام القيسي القطيني، بفتح القاف وكسر'),
]
# أسطر بلا رقم هي تتمة ما قبلها لا ترجمة مستقلة
# أسماء أُصلحت بالنظر في طبعة دار اللؤلؤة، ورقمان فارغان في الطبعتين
NAMES = {'1852': 'عبد الله بن كثير بن عمرو بن هرمز أبو معبد المكي الداري', '2090': 'عثمان بن سعيد أبو سعيد القبطي المصري الملقب بورش', '637': 'أحمد بن محمد أبو العباس الجبلي', '2381': 'علي الحريري', '3754': 'النقاش الدمشقي'}
NOTES = {'637': 'سقط من اسم أبيه «محمد» في هذا النص، وهو ثابت في طبعة دار اللؤلؤة', '2381': 'سقط اسمه «علي» من هذا النص، وهو ثابت في طبعة دار اللؤلؤة'}
EMPTY = {1284, 1285}
# وفيات قبل المئة صحيحة؛ وما سواها سقطت مئته من النص
EARLY = {'1272', '1318', '1354', '1602', '1771', '1835', '2073', '2234', '2402', '2455', '3728'}
CONT = ('مع الدين والحفظ', 'قرأ عليه', 'وقيل سنة', 'ختمتين وشرعت', 'فقرأ على أبي محمد', 'سألتكم يا مقرئي', 'وهو في سوآت',
        'كنت أقرأ برواية', 'كان خيرا فاضلا', 'من فيه رائحة', 'أبو عبيد في كتابه القراءات', 'قال الأهوازي: أنشدني', 'البصرة ثقة جليل',
        'وقيل من بني حنيفة', 'قال شعبة أنظر', 'الفرجي من مدينة', 'توفي', 'كان بعد', 'فقال أبي', 'وهو صاحب', 'الطاء المهملة ثم', 'محمد بن جعفر، أبو عبد الله البغدادي الحربي')
HEAD = re.compile(r'^(فارغ من|الكن[ىي]|الأنساب|الألقاب|الأبنا)')
SKIP = re.compile(r'^(\.\.\.|الأسماء:?|باب \S+:?|آخر الجزء الأول.*|وفيه من.*|بياض)$')


def plain0(t):
    return re.sub(r'\[\^\d+\]', '', t)


def is_x(t):
    if re.search(r'(?<!\S)(توفي|ومات|مات) ', t): return False
    return (re.search(r'(?<!\S)و?(يأتي|ياتي|سيأتي|تقدم)', t) and len(t) < 260) or (len(t) < 130 and ' هو ' in t)


def load():
    if len(sys.argv) > 1:
        raw = json.load(open(sys.argv[1], encoding='utf-8'))
    else:
        raw = json.load(urllib.request.urlopen(urllib.request.Request(URL, headers={'User-Agent': 'curl/8'})))
    pages = raw['pages']
    pm = next(v for v in next(v for k, v in raw.items() if isinstance(v, dict) and k != 'ً').values()
              if isinstance(v, list) and v and v[0] == '1,3')
    return [p['text'] for p in pages], [tuple(map(int, x.split(','))) for x in pm]


def notes(block):
    out, cur = {}, None
    for ln in block.strip().split('\n'):
        m = re.match(r'\s*([٠-٩]+)\s*[-–]?\s*(.+)', ln)
        if m:
            cur = m[1].translate(D); out[cur] = m[2].strip()
        elif cur and ln.strip():
            out[cur] += ' ' + ln.strip()
    return out


def lines(pages):
    """أسطر الكتاب: (الصفحة، أول الصفحة؟، الرقم المطبوع، النص بعلامات الحواشي، الباب إن ابتدأ به)."""
    for pg in [*range(1, LAST + 1), *TAIL]:
        raw = pages[pg - 1]
        body, _, foot = raw.partition('_________')
        fn = notes(foot)
        body = body.replace('أخذ القراءة عرضًا عن\n', 'أخذ القراءة عرضًا عن ')  # سطر انقطع وسط ترجمة مالك (٢٦٤٢)
        first = True
        for ln in body.split('\n'):
            sp = re.findall(r'<span[^>]*>(.*?)</span>', ln)
            if sp:
                yield pg, first, None, '§' + sp[0], fn
                ln = re.sub(r'<span[^>]*>.*?</span>', '', ln)
            ln = re.sub(r'<[^>]+>', '', ln).strip()
            if not ln:
                continue
            lead = ''
            m = re.match(r'\*?"?([٠-٩]+)"?([٠-٩]*)\s*[-–ـ]\s*(.*)', ln) or re.match(r'"([٠-٩]+)"([٠-٩]*)\s*(.*)', ln)
            n = None
            if m:
                n, ln = int(m[1].translate(D)), m[3]
                if m[2] and m[2].translate(D) in fn: lead = f'[^{m[2].translate(D)}]'
            # رقم الحاشية ملتصق بما قبله، ولا يُعد حاشية إلا إن كان في هامش الصفحة
            mark = lambda x: f'[^{x[1].translate(D)}]' if x[1].translate(D) in fn else '' if re.match(r'[ء-ي"]', x.string[x.start() - 1]) else x[0]
            # ترجمة التصقت بآخر ما قبلها: «والله أعلم.٩٠٨- …»
            e = re.search(r'(?<=\.)([٠-٩]{3,4})- (?=\S)', ln)
            parts = [(n, ln)] if not e else [(n, ln[:e.start()]), (int(e[1].translate(D)), ln[e.end():])]
            for n, x in parts:
                yield pg, first, n, lead + re.sub(r'(?<=[^\s٠-٩])([٠-٩]+)', mark, x), fn
                first = False


def main():
    pages, pm = load()
    items, babs, sec, cur = [], [], None, None
    listmode = False
    L = list(lines(pages))
    seq = [k for k, x in enumerate(L) if x[2]]
    nxt = {a: L[b][2] for a, b in zip(seq, seq[1:])}
    prev = 0
    miss = {n: t for n, t in MISSING}
    fixed = []

    def add(kind, pg, text, fn, n=None, e=None):
        nonlocal cur
        cur = {'k': kind, 'n': n, 'b': len(babs) - 1, 'v': pm[pg - 1][0], 'p': pm[pg - 1][1], 's': pg, 't': '', 'f': {}}
        if e: cur['e'] = e
        items.append(cur); put(text, pg, fn, '')

    def put(text, pg, fn, sep):
        # الحاشية رقمها في صفحتها؛ والترجمة تمتد صفحات، فتُرقَّم حواشيها من جديد
        def r(m):
            k = str(len(cur['f']) + 1); cur['f'][k] = fn[m[1]]; return f'[^{k}]'
        cur['t'] += sep + re.sub(r'\[\^(\d+)\]', r, text)

    lastline = ''
    for k, (pg, first, n, t, fn) in enumerate(L):
        if t.startswith('§'):
            h = t[1:].strip(' :')
            if re.match(r'باب \S+$', h) or re.match(r'باب \S+ \S+$', h) and 'الكنى' not in h: babs.append(h); listmode = False
            elif re.search('الكن[ىي]|الأنساب|الألقاب|الأبنا|كنى', h): listmode = True
            elif 'الأسماء' in h: listmode = False
            continue
        if not babs or SKIP.match(t): continue
        for key, num in RENUM.items():
            if t.startswith(key): n, forced = num, True; break
        else: forced = False
        if n and plain0(t).startswith('الفرجي من مدينة'): n = None
        if n:
            nx = nxt.get(k)
            printed = n
            if forced: ok = n
            elif prev < n <= prev + 9: ok = n
            elif n == prev and nx == n + 1: ok = n
            else: ok = prev + 1; fixed.append((printed, ok))
            if 632 < ok < 635 and not forced: ok = prev + 1
            dup = ok == prev
            add('t', pg, t, fn, ok, f'رقمه في المطبوع {str(printed).translate(AR)}، والصواب في التسلسل {str(ok).translate(AR)}' if ok != printed or forced else None)
            if dup: cur['e'] = 'تكرر هذا الرقم في المطبوع'
            prev = ok; lastline = t
            continue
        plain = re.sub(r'\[\^\d+\]', '', t)
        if plain.startswith('الطاء المهملة ثم'):
            for num, x in MISSING:
                add('t', pg, x, fn, num, LUL if num < 2536 else 'أوله إلى «بفتح القاف وكسر» ' + LUL)
                cur['p'] = 2  # ج2/ص2 ليست في النسخة الرقمية
            put(t, pg, fn, ' '); prev = 2536; lastline = t; continue
        verse = ' ... ' in plain and len(plain) < 140
        cont = plain.startswith(CONT) or verse or ' ... ' in lastline[-90:] and len(lastline) < 140
        if first and not re.search(r'[.؟!:]\s*(\[\^\d+\])?$', lastline): cont = True
        if HEAD.match(plain) and not cont:
            listmode = True
            add('l', pg, t, fn); lastline = t; continue
        if cont and cur:
            joined = first and not verse or plain.startswith('البصرة ثقة')
            put(t, pg, fn, ' ' if joined else '\n')
        elif is_x(plain): add('x', pg, t, fn)
        elif listmode or re.match(r'(أبو|ابن) [^،]{3,60}،? ?', plain) and not re.search('قرأ|روى|أخذ|مقرئ', plain):
            if cur['k'] == 'l' : put(t, pg, fn, '\n')
            else: add('l', pg, t, fn)
        else: add('u', pg, t, fn)
        lastline = t

    # الأرقام الساقطة: ترجمة بلا رقم بين رقمين بينهما فجوة بعددها
    idx = [j for j, x in enumerate(items) if x['n']]
    for a, b in zip(idx, idx[1:]):
        gap = items[b]['n'] - items[a]['n'] - 1
        if gap <= 0: continue
        u = [x for x in items[a + 1:b] if x['k'] == 'u']
        if set(range(items[a]['n'] + 1, items[b]['n'])) == EMPTY: continue
        if len(u) != gap: print('فجوة لم تُسد', items[a]['n'], items[b]['n'], [x['t'][:60] for x in u]); continue
        for j, x in enumerate(u): x['n'] = items[a]['n'] + 1 + j; x['e'] = 'سقط رقمه من النسخة الرقمية، وأُثبت بالتسلسل'
    base, seen = 0, Counter()
    for x in items:
        if x['k'] == 'u': x['k'] = 't'; x.setdefault('e', 'بلا رقم في المطبوع')
        if x['n'] and not seen[x['n']]: base = x['n']; x['i'] = str(base); seen[base] += 1
        else: x['i'] = f"{base}{'abcdefghijklmnopqrstuvwxyz'[seen[base]] if seen[base] < 26 else 'z' + str(seen[base])}"; seen[base] += 1

    heads(items, pages)
    for x in items:
        if x['i'] in NOTES: x['e'] = NOTES[x['i']]
        if x['i'] in NAMES: x['h'] = NAMES[x['i']]
        if x['k'] == 't':
            x['d'] = death(x['t'])
            if x['d'] and x['d'] < 100 and x['i'] not in EARLY: x['d'] = None
    old = {}
    if os.path.exists(OUT):
        old = {x['i']: x.get('q') for x in json.load(open(OUT, encoding='utf-8'))['items']}
    out = []
    for x in items:
        y = {k: x[k] for k in ('i', 'k', 'n', 'b', 'v', 'p', 's', 'h', 'd', 't', 'f', 'e') if x.get(k)}
        y['b'] = x['b']
        if old.get(x['i']): y['q'] = old[x['i']]
        out.append(y)
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    head = json.dumps({'title': 'غاية النهاية في أسماء رجال القراءات أولي الرواية والدراية', 'author': 'ابن الجزري', 'source': 'https://shamela.ws/book/12040',
                       'status': 'draft', 'babs': babs}, ensure_ascii=False)[:-1]
    with open(OUT, 'w', encoding='utf-8') as f:
        f.write(head + ',\n"items": [\n' + ',\n'.join(json.dumps(y, ensure_ascii=False, separators=(',', ':')) for y in out) + '\n]}\n')
    c = Counter(x['k'] for x in items)
    nums = {x['n'] for x in items if x['n']}
    print('أبواب', len(babs), 'تراجم', c['t'], 'إحالات', c['x'], 'سرد', c['l'], '| أرقام', len(nums), 'ناقص', [n for n in range(1, 3956) if n not in nums],
          '| وفيات', sum(bool(x.get('d')) for x in items), '| حواش', sum(len(x['f']) for x in items), '| أرقام صُححت', len(fixed))


def nz(s):
    s = re.sub(r'\[\^\d+\]|"[^"]{1,20}"|[ً-ٰٟـ()«»"،:.؛]', ' ', s).translate(str.maketrans('أإآىةؤئ', 'ااايهوي'))
    return s.split()


def heads(items, pages):
    """أسماء التراجم من فهرس المطبوع (ج، ص، الاسم)، بمحاذاة مرتبة داخل كل صفحة."""
    vol, idx = 1, {}
    lastp = 0
    for raw in pages[1062:1245]:
        for ln in re.sub('<[^>]+>', '', raw).split('\n'):
            m = re.match(r'\s*([٠-٩]+)\s+(\S.{4,})', ln)
            if not m: continue
            p = int(m[1].translate(D))
            if vol == 1 and lastp > 560 and p < 10 and m[2].startswith('غا'): vol = 2
            lastp = p
            idx.setdefault((vol, p), []).append(m[2].strip(' .'))
    # درجة الشبه: ما وُجد من ألفاظ الاسم في أول الترجمة، موزونًا بندرته؛ ثم تُوزَّع الأسماء من الأشبه فالأشبه
    T = [x for x in items if x['k'] == 't']
    df = Counter(w for hs in idx.values() for h in hs for w in set(nz(h)))
    wt = lambda w: 0 if w in ('بن', 'ابو', 'ابي', 'ابن', 'ابا') else 1 / (1 + math.log(1 + df[w]))
    pairs = []
    for j, x in enumerate(T):
        tok = nz(x['t'][:260])[:32]
        for dp in (0, 1, -1):
            for m, h in enumerate(idx.get((x['v'], x['p'] + dp), [])):
                w = nz(h)
                tot = sum(map(wt, w))
                if not tot or not tok or w[0] != tok[0]: continue
                sc = sum(wt(a) for a in w if a in tok) / tot
                # ما في الاسم الأول من نسب الترجمة ينبغي أن يكون في الفهرس
                lead = [a for a in tok[:6] if wt(a)]
                sc2 = sum(a in w for a in lead) / max(1, len(lead))
                if sc >= 0.7: pairs.append((sc + sc2 - 0.05 * abs(dp), j, (x['v'], x['p'] + dp, m), h))
    pairs.sort(key=lambda z: -z[0])
    done, used = set(), set()
    for sc, j, key, h in pairs:
        if j in done or key in used or sc < 1.15: continue
        done.add(j); used.add(key)
        T[j]['h'] = re.sub(r' (ثم|انظر رقم.*|وانظر رقم.*)$', '', re.sub(r'\s*[،,]\s*', ' ', h))
    for j, x in enumerate(T):
        if j not in done: x['h'] = short(x['t'])
    hit = len(done)
    print('أسماء من فهرس المطبوع', hit, 'من', sum(x['k'] == 't' for x in items))


STOP = re.compile(r'\s(قرأ|روى|أخذ|عرض|مقرئ|مقري|شيخ|أستاذ|إمام|الإمام|ثقة|معروف|مشهور|متصدر|كذا|ولد|توفي|صاحب|نزيل|له|تابعي|ضابط|وردت|من|قال|وهو|يعرف|المعروف|ويعرف|حاذق|عارف|عدل|جليل|صالح مقرئ|حدث|رحل|سمع)\s')


def short(t):
    s = re.sub(r'\[\^\d+\]', '', t)
    s = re.sub(r'^\s*("[^"]{1,24}"\s*)+', '', s)
    s = re.split(r'[،.:\n]', s)[0] + ' '
    m = STOP.search(s, 8)
    if m: s = s[:m.start()]
    s = ' '.join(s.split()[:14])
    while re.search(r' (ويقال|وقيل|قيل|بن|أبو|كذا|الشيخ|ثم|ينعت|كان|فاضل|راوٍ|محدث|فقيه|ابن)$', s): s = s.rsplit(' ', 1)[0]
    return s


UN = {'احدي': 1, 'احد': 1, 'اثنتين': 2, 'اثنين': 2, 'اثنتي': 2, 'اثني': 2, 'ثنتين': 2, 'ثلاث': 3, 'ثلاثه': 3, 'اربع': 4, 'اربعه': 4, 'خمس': 5, 'خمسه': 5, 'ست': 6, 'سته': 6,
      'سبع': 7, 'سبعه': 7, 'ثمان': 8, 'ثماني': 8, 'ثمانيه': 8, 'تسع': 9, 'تسعه': 9, 'عشر': 10, 'عشره': 10, 'عشرين': 20, 'ثلاثين': 30, 'اربعين': 40, 'خمسين': 50,
      'ستين': 60, 'سبعين': 70, 'ثمانين': 80, 'تسعين': 90, 'مايه': 100, 'ماءه': 100, 'مائه': 100, 'ميه': 100, 'مايتين': 200, 'مائتين': 200, 'ثلاثمايه': 300, 'اربعمايه': 400,
      'خمسمايه': 500, 'ستمايه': 600, 'سبعمايه': 700, 'ثمانمايه': 800, 'ثمانيمايه': 800}


def year(words):
    """يقرأ سنة مكتوبة بالحروف من أول القائمة: (السنة، عدد الكلمات)."""
    tot = 0; used = 0
    for w in words:
        w = w.translate(str.maketrans('أإآىةؤئ', 'ااايهوي'))
        for c in (w, w[1:] if w.startswith('و') else w):
            if c in UN: v = UN[c]; break
        else: break
        if 20 <= v < 100 and tot % 100 >= 20: break  # «سنة أربع وتسعين وسبعين سنة»: الثانية عمره
        if tot and v >= 100 and tot % 100 < 10 and v == 100 and tot >= 3 and used and not w.startswith('و') and tot < 10: tot *= 100
        else: tot += v
        used += 1
        if v >= 100: break
    return tot, used


DIE = re.compile(r'(?:توف[يى]|مات|ماتت|توفيت|قتل|استشهد|وفاته|ومات)(?=[\s:])')


def death(t):
    """سنة الوفاة المصرّح بها. يُترك ما لم تُذكر مئته، وما كان وفاة غير المترجَم أو على التقريب."""
    s = re.sub(r'\[\^\d+\]|[ً-ٰٟـ]', '', t)
    got = []
    for m in DIE.finditer(s):
        w = s[m.end():m.end() + 130]
        w = re.split(r'\n|\. |، (?:قرأ|روى|وقال|قال|قلت|ولد)', w)[0]
        y = re.search(r'(?<!\S)سنة ((?:\S+ ?){1,6})', w)
        if not y: continue
        if re.search(r'بعد|قبل|حدود|نحو|بضع|نيف|قريب|تقريب|يقال|أظن|أحسب|أبوه|والده|شيخه|ابنه|ولد', w[:y.start()][-40:]): continue
        yr, k = year([re.sub(r'[،.؛:]', '', a) for a in y[1].split()])
        if y[1].split()[k:k + 1] == ['أو']: return None
        if yr >= 100 or (yr > 10 and re.search('صحاب|أمير المؤمنين|تابعي|التابعين|أم المؤمنين', s[:200])): got.append(yr)
    # أكثر من وفاة في الترجمة: قد تكون إحداها لغيره، فلا يُختار بينها
    return got[0] if len(set(got)) == 1 else None


if __name__ == '__main__':
    main()
