#!/usr/bin/env python3
"""يستخرج أحكام الوقف من «المكتفى» للداني ويربطها بكلمات المصحف.

المدخل: نص الكتاب من خزانة المعارف (data/waqf/sources/dani.json، صفحاته كما هي في المطبوع)،
وصفحات المصحف (web/data/v2). المخرج: أسطر الداني في data/waqf/entries.tsv،
تُستبدل كلها ويبقى ما سواها من الكتب كما هو.

طريقة الربط: كل موضع نصّه الداني بين ﴿﴾ أو (( )) وتلاه حكمٌ (تام، كاف، حسن…) يُطابَق
على كلمات السورة نفسها بهيكل الحروف (بلا تشكيل ولا حروف مد ولا همز)، فيكون الوقف على آخر كلمة منه.
وإذا تكرّر اللفظ في السورة أُخذ أول موضع بعد الموضع السابق، لأن الكتاب يمشي على ترتيب الآي.
النقل بلفظه من الكتاب، فهو مطابق للمصدر، وكل سطر بحالة draft حتى يُراجع.

الاستعمال: scripts/extract_dani.py [--report]
"""
import json, os, re, sys, collections

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, 'data', 'waqf')
BOOK = os.path.join(SRC, 'sources', 'dani.json')
V2 = os.path.join(ROOT, 'web', 'data', 'v2')
TSV = os.path.join(SRC, 'entries.tsv')
URL = 'https://shamela.ws/book/26461/{}'

GRADES = ['أكفى منه', 'أتم منه', 'أحسن منه', 'أكفى', 'أتم', 'أحسن', 'ليس بتام', 'ليس بكاف', 'لا يوقف عليه', 'لا يوقف',
          'تام', 'كاف', 'كافٍ', 'حسن', 'صالح', 'قبيح', 'جائز', 'مفهوم']
GRADE_RE = re.compile(r'\s*[،,]?\s*(?:حيث وقع\s+)?(?:وقف\s+|الوقف\s+)?(' + '|'.join(map(re.escape, GRADES)) + r')(?![ء-ي])')
MARK_RE = re.compile(r'﴿([^﴾]{1,200})﴾|\(\(([^()]{1,120})\)\)')
DIAC = re.compile(r'[ؐ-ًؚ-ٰٟۖ-ۭ࣓-ࣿـ‌‍]')
DROP = str.maketrans('', '', 'اأإآٱءؤئىيوۥۦ')


def skel(s):
    s = DIAC.sub('', s)
    s = s.replace('ة', 'ه').replace('ک', 'ك').replace('ی', 'ي')
    s = re.sub(r'[^ء-يٱ-ۓ]', '', s)
    return s.translate(DROP)


def squeeze(s):
    return re.sub(r'(.)\1+', r'\1', s)   # الليل/ٱلَّيۡلِ: المشدد يُكتب في الرسم حرفًا واحدًا


def surah_words():
    """(السورة) ← قائمة (آية كوفية، رقم الكلمة في الآية، هيكل) بنفس عدّ build_waqf.py."""
    words = {}
    for f in sorted(os.listdir(V2), key=lambda x: int(x.split('.')[0])):
        d = json.load(open(os.path.join(V2, f), encoding='utf-8'))
        for L in d['l']:
            for w in L.get('k', []):
                if 'i' in w and w['i'] not in words:
                    words[w['i']] = w
    out = collections.defaultdict(list)
    seq = collections.defaultdict(int)
    for i in sorted(words):
        w = words[i]
        ku = w['a'][5]
        if not w.get('h') or ku is None or (w.get('bas') and w['s'] != 1):
            continue
        seq[(w['s'], ku)] += 1
        out[w['s']].append((ku, seq[(w['s'], ku)], skel(w['h'])))
    return out


def segments(book):
    """نص كل سورة مع رقم صفحته: [(السورة، page_id، الموضع، النص)]."""
    pages = {p['page_id']: p for p in book['pages']}
    heads = [t for t in book['toc'] if t['title_id'] >= 9]
    # سقطت «المنافقون» من الفهرس؛ موضعها بين الجمعة والتغابن.
    starts = []
    for n, t in enumerate(heads, 1):
        if n >= 63:
            n += 1
        title = re.sub(r'\[.*?\]', '', t['title'].replace('أم القرآن سورة أم القرآن', 'سورة أم القرآن')).split()[:2]
        starts.append((n, t['page_id'], ' '.join(title)))
    munafiqun = next(p['page_id'] for p in book['pages'] if 216 <= p['page_id'] <= 219 and '[سورة] المنافقون' in p['text'])
    starts.append((63, munafiqun, '[سورة] المنافقون'))
    starts.sort()
    # موضع كل عنوان في نص صفحته
    cut = []
    for n, pid, title in starts:
        txt = pages[pid]['text']
        k = txt.find(title)
        if k < 0:
            sys.exit(f'لم يوجد عنوان {title} في الصفحة {pid}')
        cut.append((pid, k, n))
    cut.sort()
    segs = []
    for j, (pid, k, n) in enumerate(cut):
        end = cut[j + 1] if j + 1 < len(cut) else (max(pages) + 1, 0, None)
        p = pid
        while p < end[0] or (p == end[0] and end[1] > 0):
            if p not in pages:
                p += 1
                continue
            txt = pages[p]['text']
            a = k if p == pid else 0
            b = end[1] if p == end[0] else len(txt)
            if b > a:
                segs.append((n, p, pages[p]['location'], txt[a:b]))
            p += 1
            if p > end[0]:
                break
    return segs


def find(words, frag, cursor):
    """أقرب موضع للّفظ بعد الموضع السابق، ثم قبله قليلًا، ثم في السورة كلها.
    يرجع (رقم آخر كلمة، هل يُقدَّم المؤشر)."""
    target = squeeze(skel(frag))
    if not target:
        return None
    def scan(lo, hi):
        for j in range(max(0, lo), min(hi, len(words))):
            acc = ''
            for k in range(j, max(-1, j - 12), -1):
                acc = words[k][2] + acc
                a = squeeze(acc)
                if len(a) >= len(target):
                    if a == target:
                        return j
                    break
        return None
    for lo, hi, move in ((cursor, cursor + 700, True), (cursor - 300, cursor, False),
                         (cursor + 700, len(words), False), (0, cursor - 300, False)):
        j = scan(lo, hi)
        if j is not None:
            return j, move
    return None


def clean_frag(f):
    f = re.sub(r'\[|\]', '', f)
    f = re.sub(r'\bالآية\b|…|\.\.\.', ' ', f)
    parts = f.split()
    return ' '.join(parts[-5:])


# أحكام حكاها الداني عن غيره ثم ردّها، ولا يكشفها الاستخراج الآلي: (السورة، الآية، الكلمة، الحكم المستخرج) ← (الحكم، الملاحظة)
FIX = {
    (30, 25, 11, 'تام'): ('ليس بتمام', 'التمام محكيّ عن غيره، وردّه الداني بقوله: «وذلك خطأ».'),
}


def main():
    book = json.load(open(BOOK, encoding='utf-8'))
    sw = surah_words()
    rows, miss, back = [], [], 0
    seen, cursors = set(), {}
    for n, pid, loc, txt in segments(book):
        words = sw[n]
        cursor = cursors.get(n, 0)
        for line in txt.split('\r'):
            # (المطابقة، الحكم، بداية النقل): الحكم بعد اللفظ مباشرة، أو «ومثله ﴿…﴾» فيرث حكم ما قبله.
            marks, head = [], None
            for m in MARK_RE.finditer(line):
                before = line[max(0, m.start() - 14):m.start()]
                if 'الابتداء' in before or 'يبتدأ' in before or 'ابتدأ' in before:
                    head = None
                    continue
                g = GRADE_RE.match(line, m.end())
                if g:
                    head = (g.group(1), m.start())
                    marks.append((m, g.group(1), m.start(), g.end()))
                elif head and re.search(r'(ومثله|ومثلها|ومثلهما|وكذلك|وكذا)\s*:?\s*$', before):
                    marks.append((m, head[0], head[1], m.end()))
            for x, (m, grade, qstart, gend) in enumerate(marks):
                frag = clean_frag(m.group(1) or m.group(2))
                nxt = [y for y in marks[x + 1:] if y[2] != qstart]
                end = nxt[0][0].start() if nxt else len(line)
                if qstart != m.start():   # ومثله: النقل من أول السلسلة إلى هذا اللفظ
                    end = m.end()
                if nxt and qstart == m.start():   # يُقطع عند آخر علامة وقف قبل اللفظ التالي، لا في وسط جملة
                    cut = max(line.rfind(c, gend, end) for c in '.،؛')
                    if cut > gend:
                        end = cut + 1
                quote = line[qstart:end].strip().rstrip('،,').strip()
                if qstart == m.start() and quote and quote[-1] not in '.،؛:)﴾]':   # آخر الصفحة: الجملة ناقصة
                    cut = quote.rfind('.', gend - qstart)
                    if cut > 0:
                        quote = quote[:cut + 1]
                if len(quote) > 500:
                    quote = quote[:500].rsplit(' ', 1)[0] + ' …'
                note = ''
                if re.match(r'\s*(عند|على قول|في قول|في قياس)', line[gend:gend + 12]):
                    note = 'الحكم محكيّ عن غيره، وقد يخالفه الداني: انظر النقل.'
                hit = find(words, frag, cursor)
                if not hit:
                    miss.append((n, pid, frag, grade))
                    continue
                j, move = hit
                back += not move
                ku, k, _ = words[j]
                grade, note = FIX.get((n, ku, k, grade), (grade, note))
                key = (n, ku, k, quote)
                if key in seen:
                    continue
                seen.add(key)
                if move and qstart == m.start():
                    cursor = cursors[n] = j + 1
                rows.append((n, ku, k, grade, quote, loc, pid, note))
    # أسطر الداني المدخلة يدويًّا من كلامه المرسل (بلا ﴿﴾، مثل «وعلى آخر التسمية أتم») تبقى،
    # وتُستبدل الأسطر المستخرجة آليًّا (حالتها draft).
    lines = open(TSV, encoding='utf-8').readlines()
    got = {(str(r[0]), str(r[1]), str(r[2]), r[3]) for r in rows}
    manual = [l for l in lines if l.startswith('dani\t') and '\tdraft\t' not in l and tuple(l.split('\t')[1:5]) not in got]
    keep = [l for l in lines if not l.startswith('dani\t')]
    while keep and not keep[-1].strip():
        keep.pop()
    with open(TSV, 'w', encoding='utf-8') as fh:
        fh.writelines(keep)
        fh.write('\n')
        fh.writelines(manual)
        for n, ku, k, grade, quote, loc, pid, note in rows:
            fh.write('\t'.join(['dani', str(n), str(ku), str(k), grade, quote.replace('\t', ' '), loc, str(pid), note, 'draft', URL.format(pid)]) + '\n')
    print(f'الداني: {len(rows)} حكمًا في {len({r[0] for r in rows})} سورة؛ لم يُربط {len(miss)}؛ رجوع إلى الخلف {back}')
    if '--report' in sys.argv:
        for x in miss:
            print('لم يُربط', *x)


if __name__ == '__main__':
    main()
