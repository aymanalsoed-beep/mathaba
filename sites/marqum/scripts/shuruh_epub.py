#!/usr/bin/env python3
"""يقسّم شرحًا من الشاملة الذهبية (ملف EPUB) على أبيات متن من data/mutun/<matn>.txt، ويكتب data/mutun/sharh/<matn>/<key>.json.
  shuruh_epub.py nafais  2615.epub    نفائس البيان على الفرائد الحسان
  shuruh_epub.py maalim  28720.epub   معالم اليسر على ناظمة الزهر
  shuruh_epub.py tanbih  27037.epub   تنبيه العطشان على مورد الظمآن
الكلام بحروفه من الكتاب، وحواشي المحققين منفصلة في الملف فلا تدخل. يُربط السطر الذي هو بيت بأقرب بيت من المتن لفظًا،
ثم تؤخذ أطول سلسلة مرتبة؛ فالبيت المستشهد به في غير موضعه يبقى من الكلام. ويطبع ما لم يوجد من الأبيات."""
import difflib, html, json, pathlib, re, sys, zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent / 'data/mutun'
QADI = 'عبد الفتاح القاضي'
BOOKS = {
    'nafais': {'matn': 'faraid', 'first': 15, 'last': 86, 'digits': True, 'golden': 2615,
               'book': 'نفائس البيان شرح الفرائد الحسان في عد آي القرآن', 'short': 'نفائس البيان', 'author': QADI, 'death': 1403,
               'edition': 'مكتبة الدار، المدينة المنورة، ط1 1404هـ'},
    'maalim': {'matn': 'nazima', 'first': 2, 'last': 105, 'golden': 28720, 'marker': r'\[معالم اليسر: ?(\d+)\]',
               'book': 'معالم اليسر شرح ناظمة الزهر', 'short': 'معالم اليسر', 'author': f'{QADI} ومحمود إبراهيم دعبيس', 'death': 1403,
               'edition': 'مطبعة الأزهر، القاهرة'},
    'tanbih': {'matn': 'mawrid', 'first': 60, 'last': 805, 'pre': True, 'golden': 27037,
               'book': 'تنبيه العطشان على مورد الظمآن في الرسم القرآني', 'short': 'تنبيه العطشان',
               'author': 'حسين بن علي الرجراجي الشوشاوي', 'death': 899,
               'edition': 'تحقيق محمد سالم حرشة، رسالة ماجستير، جامعة المرقب. المحقق منه من أوله إلى باب حذف الياء'},
}
HARAKAT = re.compile('[\u064b-\u065f\u0670\u0640\u200c-\u200f]')


def norm(s):
    s = HARAKAT.sub('', s)
    for a, b in ('[أإآٱ]', 'ا'), ('ى', 'ي'), ('ة', 'ه'), ('[ءؤئ]', ''), ('[^ء-ي ]', ' '):
        s = re.sub(a, b, s)
    return ' '.join(s.split())


def pages(path, first, last):
    z = zipfile.ZipFile(path)
    for n in range(first, last + 1):
        s = z.read(f'OEBPS/Text/page_{n}.xhtml').decode('utf-8')
        s = re.sub(r'.*?<body[^>]*>', '', s, flags=re.S)
        s = re.sub(r'<hr class="fns".*', '', s, flags=re.S)
        s = re.sub(r'<sup class="fnn">.*?</sup>', '', s, flags=re.S)
        s = re.sub(r'\s*\n\s*', ' ', re.sub(r'<h\d[^>]*>', '§', s))
        s = re.sub(r'</p>|</h\d>|<br[^>]*>|</div>', '\n', s)
        s = html.unescape(re.sub(r'<[^>]+>', '', s))
        for l in s.split('\n'):
            l = re.sub(r'\s+', ' ', l.replace('\u200d', '')).strip().replace('§ ', '§')
            if l.strip('§ '):
                yield n, l


def main(key, book):
    B = BOOKS[key]
    V = [l.split('|') for l in (ROOT / f"{B['matn']}.txt").read_text(encoding='utf-8').split('\n') if re.match(r'\d+\|', l)]
    VN = [norm(v[1] + ' ' + v[2]) for v in V]
    lines, buf = [], []
    for n, l in pages(book, B['first'], B['last']):
        if B.get('digits'):  # أرقام حواشٍ ملتصقة بالكلمة
            l = re.sub(r'(?<=[ء-ي])\d(?=[\s.،])', '', l)
        m = re.fullmatch(B['marker'], l) if B.get('marker') else None
        if m:  # علامة الصفحة في هذا الكتاب بعد نصها
            lines += [(int(m[1]), x) for x in buf]; buf = []
        elif B.get('marker'):
            buf.append(l)
        else:
            lines.append((n, l))
    assert not buf, buf[:2]
    for i in range(len(lines) - 1, 0, -1):  # بيت جاء شطراه في سطرين
        two = lines[i - 1][1] + ' ' + lines[i][1]
        if len(two) < 100 and '...' not in two and difflib.get_close_matches(norm(two), VN, 1, 0.9):
            lines[i - 1:i + 1] = [(lines[i - 1][0], lines[i - 1][1] + ' ... ' + lines[i][1])]
    # المرشحون: سطر من شطرين يشبه بيتًا من المتن
    cand = []
    for i, (_, l) in enumerate(lines):
        if not re.search(r' ?(\.{3,}|\*{2,}) ?', l) or len(l) > 220:
            continue
        t = norm(l)
        w = set(t.split())
        best = []
        for j, v in enumerate(VN):
            if len(w & set(v.split())) >= 2:
                r = difflib.SequenceMatcher(None, t, v, autojunk=False).ratio()
                if r > 0.6: best.append((r, j))
        for r, j in sorted(best)[-3:]:
            cand.append((i, j, r))
    # أثقل سلسلة متزايدة في السطر والبيت
    S = [(r, -1) for _, _, r in cand]
    for a, (i, j, r) in enumerate(cand):
        for b in range(a):
            if cand[b][0] < i and cand[b][1] < j and S[b][0] + r > S[a][0]:
                S[a] = (S[b][0] + r, b)
    at, a = {}, max(range(len(S)), key=lambda x: S[x][0])
    while a >= 0:
        at[cand[a][0]] = cand[a][1]; a = S[a][1]
    # بيت قُدّم أو أُخّر في نسخة الشارح عن موضعه في المتن بيتين أو ثلاثة
    for i, j, r in cand:
        if r > 0.85 and i not in at and j not in at.values():
            near = [v for k, v in at.items() if abs(k - i) < 25]
            if near and min(abs(v - j) for v in near) <= 3:
                at[i] = j; print('مقدم أو مؤخر:', V[j][0])
    items, group, body = [], [], []

    def flush():
        # عنوان الباب التالي و«قلت:» الممهدة للبيت التالي ليسا من شرح ما قبلهما
        while body and (re.fullmatch(r'«(و?من )?سورة[^»]*»|«ومحمد».{0,30}', body[-1][1]) or re.fullmatch(r'§?(ثم )?(قلت|قال|قال الناظم)[: .]*|\[', body[-1][1]) or body[-1][1].startswith('§')
                        and len(body[-1][1]) < 160 and not re.search('اللغة|الإعراب|المعنى', body[-1][1])):
            body.pop()
        if not group or not body: return
        a, b = body[0][0], body[-1][0]
        items.append({'from': int(V[min(group)][0]), 'to': int(V[max(group)][0]), 'loc': f'ص{a}' if a == b else f'ص{a}–{b}',
                      'text': '\n'.join(l.lstrip('§') for _, l in body)})

    if B.get('pre'):  # كلام الشارح على ما قبل البيت الأول
        group, body = [0], lines[:min(at)]
        flush(); group, body = [], []
    for i, (pg, l) in enumerate(lines):
        if i in at:
            if [x for x in body if len(x[1]) > 12]:
                flush(); group, body = [], []
            elif body:
                body = []
            group.append(at[i])
        elif group:
            body.append((pg, l))
    flush()
    miss = [int(v[0]) for j, v in enumerate(V) if j not in at.values()]
    print(key, 'أبيات المتن', len(V), 'المربوط', len(at), 'المقاطع', len(items), 'لم يوجد', miss)
    for i, (pg, l) in enumerate(lines):  # أسطر من شطرين لم تُربط: للمراجعة
        if i not in at and re.search(r'^\S.*( \.{3} |\*{3})', l) and len(l) < 130:
            print('  لم يُربط ص', pg, l[:100])
    out = {k: B[k] for k in ('book', 'short', 'author', 'death', 'edition')}
    out['url'] = f"https://goldenshamela.com/book/{B['golden']}"
    out['items'] = items
    (ROOT / 'sharh' / B['matn']).mkdir(parents=True, exist_ok=True)
    (ROOT / 'sharh' / B['matn'] / f'{key}.json').write_text(json.dumps(out, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')


main(*sys.argv[1:])
