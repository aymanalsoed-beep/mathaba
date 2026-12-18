"""نصوص الفرش من «التيسير» للداني و«تحبير التيسير» لابن الجزري، مربوطة بكلمات المصحف.

المدخل: صفحات الكتاب من «تراث» (api.turath.io/page?book_id=..&pg=..&ver=3) محفوظة ملفًّا لكل صفحة <pg>.json.
الناتج: data/nusus/<key>.json = {"source": {...}, "items": [{"s": سورة, "k": [مفاتيح الكلمات], "t": النص, "p": الصفحة المطبوعة}]}
النص منقول كما هو في الكتاب (بلا حواشي المحقق)، وكل بند يُربط بالكلمات التي تطابق رسمُها ما بين علامات الاقتباس فيه.

    python3 scripts/nusus/extract.py taysir <مجلد الصفحات>
    python3 scripts/nusus/extract.py tahbir <مجلد الصفحات>
"""
import html, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
WORDS = os.path.join(ROOT, '..', '..', 'data', 'core', 'words.tsv')
BOOKS = {
    'taysir': {'khizana': 5527, 'title': 'التيسير في القراءات السبع', 'short': 'التيسير', 'author': 'أبو عمرو الداني',
               'quote': [r'﴿([^﴾]{1,80})﴾', r'/([^/\n]{1,60})/']},
    'tahbir': {'khizana': 5556, 'title': 'تحبير التيسير في القراءات العشر', 'short': 'التحبير', 'author': 'ابن الجزري',
               'quote': [r'\(([^()\n]{1,80})\)', r'﴿([^﴾]{1,80})﴾']},
}
SURAHS = ['الفاتحة|ام القران|ام القرآن', 'البقرة', 'ال عمران|آل عمران', 'النساء', 'المائدة', 'الانعام|الأنعام', 'الاعراف|الأعراف',
          'الانفال|الأنفال', 'التوبة|براءة', 'يونس', 'هود', 'يوسف', 'الرعد', 'ابراهيم|إبراهيم', 'الحجر', 'النحل', 'الاسراء|الإسراء',
          'الكهف', 'مريم', 'طه', 'الانبياء|الأنبياء', 'الحج', 'المؤمنون', 'النور', 'الفرقان', 'الشعراء', 'النمل', 'القصص',
          'العنكبوت', 'الروم', 'لقمان', 'السجدة', 'الاحزاب|الأحزاب', 'سبإ|سبأ', 'فاطر', 'يس', 'الصافات', 'ص', 'الزمر', 'المؤمن|غافر',
          'فصلت', 'الشورى', 'الزخرف', 'الدخان', 'الجاثية', 'الاحقاف|الأحقاف', 'محمد', 'الفتح', 'الحجرات', 'ق', 'الذاريات',
          'الطور', 'النجم', 'القمر', 'الرحمن', 'الواقعة', 'الحديد', 'المجادلة', 'الحشر', 'الممتحنة', 'الصف', 'الجمعة',
          'المنافقون|المنافقين', 'التغابن', 'الطلاق', 'التحريم', 'الملك', 'ن|القلم', 'الحاقة', 'المعارج', 'نوح', 'الجن', 'المزمل',
          'المدثر', 'القيامة', 'الانسان|الإنسان', 'المرسلات', 'النبا|النبأ|النباء', 'النازعات', 'عبس', 'التكوير', 'الانفطار',
          'التطفيف|المطففين', 'الانشقاق', 'البروج', 'الطارق', 'سبح|الأعلى|الاعلى', 'الغاشية', 'الفجر', 'البلد', 'الشمس',
          'الليل', 'الضحى', 'الشرح|ألم نشرح', 'التين', 'العلق', 'القدر', 'البينة', 'الزلزلة', 'العاديات', 'القارعة', 'التكاثر',
          'العصر', 'الهمزة', 'الفيل', 'قريش', 'الماعون', 'الكوثر', 'الكافرون', 'النصر', 'المسد', 'الإخلاص|الاخلاص', 'الفلق', 'الناس']

MARKS = re.compile('[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06ed\u0640]')
FOOT = re.compile(r'\n?_{4,}[\s\S]*$')
TAG = re.compile(r'<[^>]+>')
TITLE = re.compile(r'<span data-type="title"[^>]*>([\s\S]*?)</span>')


def plain(s):
    s = MARKS.sub('', s)
    return s.translate(str.maketrans('أإآٱىیةؤئ', 'اااايیهوي')).replace('ء', '')


def skel(w):
    """رسم مخفَّف للمطابقة: بلا شكل ولا ألف ولا همز."""
    return re.sub('[^ء-ي]', '', plain(w)).replace('ا', '').replace('ي', 'ی').replace('ی', 'ي')


def load_words():
    by = {}
    for line in open(WORDS, encoding='utf-8'):
        k, _, _, t = line.rstrip('\n').split('\t')
        if k == 'key':
            continue
        s = int(k.split(':')[0])
        by.setdefault(s, []).append((k, skel(t)))
    return by


READERS = [plain(x) for x in '''نافع قالون ورش ابن كثير البزي قنبل ابو عمرو الدوري السوسي ابن عامر هشام ابن ذكوان عاصم ابو بكر
شعبة حفص حمزة خلف خلاد الكسائي الكسائى ابو الحارث ابو جعفر يعقوب رويس روح الحرميان الحرمي الكوفيون البصريان المدنيان الاخوان
ابنا قرا قلت ابن جماز ابن وردان اسحاق ادريس'''.split()]
READER_RE = re.compile(r'(?<![ء-ي])و?(' + '|'.join(sorted(set(READERS), key=len, reverse=True)) + r')(?![ء-ي])')


def items_of(text, qre):
    """يقسم نص السورة بنودًا: سطرًا سطرًا، ويقسم السطر إذا بدأ قارئ ببند جديد بعد «والباقون»."""
    out = []
    for line in text.split('\n'):
        line = line.strip()
        if not line:
            continue
        p, pos = '', []  # النص المجرد ومواضع حروفه في السطر الأصلي
        for j, ch in enumerate(line):
            c = plain(ch)
            p += c
            pos += [j] * len(c)
        pos.append(len(line))
        cuts, last = [0], 0
        for m in READER_RE.finditer(p):
            i = m.start()
            seg = p[last:i]
            if ('الباقون' in seg or 'قد ذكر' in seg or 'تقدم' in seg) and qre.search(p, i, min(len(p), i + 60)):
                cuts.append(pos[i])
                last = i
        cuts.append(len(line))
        for a, b in zip(cuts, cuts[1:]):
            t = line[a:b].strip(' ،.')
            if t:
                out.append(t)
    return out


def lev1(a, b):
    """هل بين الرسمين حرف واحد على الأكثر (إبدال أو زيادة)؟ لأن الكتاب يذكر اللفظ بقراءة غير حفص أحيانًا."""
    if a == b:
        return True
    if abs(len(a) - len(b)) > 1 or min(len(a), len(b)) < 2:
        return False
    if len(a) == len(b):
        return sum(x != y for x, y in zip(a, b)) == 1
    if len(a) > len(b):
        a, b = b, a
    return any(b[:i] + b[i + 1:] == a for i in range(len(b)))


def match(frag, words, cur):
    sk = [skel(w) for w in frag.split() if skel(w)]
    if not sk:
        return None
    seq = [w[1] for w in words]

    def hits(sk, exact):
        n = len(sk)
        return [i for i in range(len(seq) - n + 1)
                if all((seq[i + j] == sk[j]) if exact else lev1(seq[i + j], sk[j]) for j in range(n))]
    tries = [(sk, True), (sk, False)]
    if len(sk) > 1:
        tries += [(sk[:1], True), (sk[:1], False)] if len(sk[0]) >= 3 else []
        tries += [(sk[-1:], True)] if len(sk[-1]) >= 3 else []
    for part, exact in tries:
        if len(part) == 1 and len(part[0]) < 2:
            continue
        if not exact and len(part) == 1 and len(part[0]) < 4:
            continue
        h = hits(part, exact)
        if h:
            near = [i for i in h if cur <= i <= cur + 400]
            after = [i for i in h if i >= cur]
            i = (near or after or h)[0]
            return i, len(part)
    return None


STOP = {plain(x) for x in '''و في من الى إلى على قد ذكر ذكرا تقدم والباقون الباقون حيث وقع هنا وفي فيهما فيهن الموضعين
المواضع كله جميع ذلك مع غير من بين اثبتها اثبتهما فتحها سكنها وافقهم وروى عنه عن بخلاف
ابن كثير ابو عمرو بكر عامر ذكوان جعفر الحارث جماز وردان قرا وقرا ياءاتها ياءان ياء محذوفتان محذوفة فيها وفيها'''.split()}
DESC = re.compile(r'^(?:و)?(?:ب|ل)?(?:ال)?(?:ضم|فتح|كسر|اسكان|تشديد|تخفيف|يا$|تا$|نون$|الف|مد$|قصر|رفع|نصب|خفض|جزم|همز|غير$|اثبات|حذف|اظهار|ادغام|اشمام|امال|صاد$|سين$|زاي$|تنوين|توحيد|جمع$)')


def bare_runs(item):
    """البند بلا علامات اقتباس: ألفاظ القرآن فيه هي ما بعد أسماء القراء وقبل الوصف («بضم...»، «والباقون»)."""
    toks = item.split()
    runs, run = [], []
    for ti, t in enumerate(toks):
        pt = plain(t).strip('،.:؛()[]«»')
        if pt in ('ا', 'اية'):
            m = re.match(r'([٠-٩0-9]+)', plain(toks[ti + 1]).strip('()')) if ti + 1 < len(toks) else None
            if m and runs + ([' '.join(run)] if run else []):
                if run:
                    runs.append(' '.join(run))
                    run = []
                runs[-1] = (runs[-1] if isinstance(runs[-1], str) else runs[-1][0], int(m.group(1).translate(str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789'))))
            pt = ''
        if not pt or pt in STOP or READER_RE.fullmatch(pt) or DESC.match(pt) or re.match(r'^[٠-٩0-9آ]+$', pt):
            if run:
                runs.append(' '.join(run))
                run = []
            if pt.startswith('الباقون') or pt.startswith('والباقون') or (DESC.match(pt) and '(آ' not in item):
                break
            continue
        run.append(pt)
    if run:
        runs.append(' '.join(run))
    return [r if isinstance(r, tuple) else (r, None) for r in runs]


AYA = re.compile(r'\s*\(آ\s*([٠-٩0-9]+)\)')


def arnum(x):
    return int(x.translate(str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')))


def main():
    key, pages = sys.argv[1], sys.argv[2]
    book = BOOKS[key]
    qre = re.compile('|'.join(book['quote']))
    raw = []
    for f in sorted(os.listdir(pages), key=lambda x: int(x.split('.')[0])):
        d = json.load(open(os.path.join(pages, f), encoding='utf-8'))
        meta = json.loads(d['meta']) if isinstance(d['meta'], str) else d['meta']
        raw.append((meta.get('page'), FOOT.sub('', d['text'] or '')))
    words = load_words()
    # السورة الجارية من عناوين الكتاب؛ لا يُؤخذ إلا ما بعد أول عنوان سورة
    surah, cur, items = None, 0, []
    for page, t in raw:
        pos = 0
        segs = []
        for m in TITLE.finditer(t):
            segs.append((t[pos:m.start()], None))
            title = plain(TAG.sub('', m.group(1)))
            segs.append(('', title))
            pos = m.end()
        segs.append((t[pos:], None))
        for body, title in segs:
            if title is not None:
                m = re.search(r'سور[ةه]?\s+(?:و)?([^\s)\]]+(?:\s+[^\s)\]]+)?)', title)
                if 'فرش' in title or m:
                    found = []
                    for mm in re.finditer(r'سور[ةه]?\s+(?:و)?([^\s)\]]+(?:\s+[^\s)\]]+)?)', title):
                        name = mm.group(1)
                        for n, alts in enumerate(SURAHS, 1):
                            if any(name == plain(a) or name.split()[0] == plain(a) for a in alts.split('|')):
                                found.append(n)
                                break
                    if 'اخر القران' in title and found:
                        found.append(115)
                    if found:
                        a = found[0]
                        b = found[1] - 1 if len(found) > 1 and re.search(r'\bال[يى]\b|\sال[يى]\s', title) else a
                        surah, cur = a, 0
                        pool = [w for s_ in range(a, b + 1) for w in words.get(s_, [])]
                    else:
                        surah = None
                else:
                    surah = None
                continue
            if surah is None:
                continue
            body = html.unescape(TAG.sub('', body))
            lines = body.split('\n')
            stop = next((i for i, l in enumerate(lines) if plain(l).strip().startswith('باب')), None)
            if stop is not None:
                body = '\n'.join(lines[:stop])
            for it in items_of(body, qre):
                keys = []
                frags = []
                for m in qre.finditer(it):
                    am = AYA.match(it, m.end())
                    frags.append((next(g for g in m.groups() if g), arnum(am.group(1)) if am else None))
                frags = frags or bare_runs(it)
                for frag, aya in frags:
                    if aya:  # «(آ ١٩)» بعد اللفظ: يُطلب في تلك الآية من السورة
                        sub = [j for j, w in enumerate(pool) if w[0].split(':')[:2] == [str(surah), str(aya)]]
                        r = match(frag, [pool[j] for j in sub], 0) if sub else None
                        r = (sub[r[0]], r[1]) if r else None
                    else:
                        r = match(frag, pool, cur)
                    if r:
                        i, n = r
                        if keys and abs(i - cur) > 400:  # إحالة إلى موضع بعيد في السورة
                            continue
                        keys += [w[0] for w in pool[i:i + n]]
                        cur = max(cur, i)
                if keys and not re.search(r'ليس في|لا خلاف في', plain(it)[:40]):
                    x = {'s': int(keys[0].split(':')[0]), 'k': list(dict.fromkeys(keys)), 't': it, 'p': page}
                    if re.search(r'حيث|كيف (?:وقع|جا)|جميع القران|في القران كله|في كل القران|وشبهه|ونحوه', plain(it)):
                        x['g'] = 1  # يعم كل مواضع اللفظ
                    items.append(x)
    out = os.path.join(ROOT, 'data', 'nusus', f'{key}.json')
    os.makedirs(os.path.dirname(out), exist_ok=True)
    src = {k: book[k] for k in ('title', 'short', 'author', 'khizana')}
    json.dump({'source': src, 'status': 'draft', 'items': items}, open(out, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    print(key, len(items), 'بندًا في', len({i['s'] for i in items}), 'سورة')


if __name__ == '__main__':
    main()
