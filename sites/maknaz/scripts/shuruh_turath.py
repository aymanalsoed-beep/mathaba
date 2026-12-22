#!/usr/bin/env python3
"""يقسّم شرحًا من كتب تراث (books-v3 JSON) على أبيات متن من أبوابه، ويكتب ملف data/mutun/src بصيغة gen_mutun.py.
  shuruh_turath.py BOOK.json VERSES.json OUT.txt "عنوان" 108-115 116-131 614-631
VERSES.json: [[n, sadr, ajuz], ...] (أبيات المتن). الكلام بحروفه من الكتاب؛ أبيات المتن نفسها لا تدخل في المقطع.
يطبع تقريرًا بما لم يُعثر عليه من الأبيات لمراجعته يدويًا."""
import json, re, sys
H = re.compile('[\u064B-\u065F\u0670\u0640]')
def norm_char(c):
    return {'أ': 'ا', 'إ': 'ا', 'آ': 'ا', 'ٱ': 'ا', 'ى': 'ي', 'ة': 'ه', 'ؤ': '', 'ئ': '', 'ء': ''}.get(c, c)

def normalize(t):
    """نص مطبَّع ومصفوفة تعيد كل حرف منه إلى موضعه في الأصل."""
    out, idx, sp, glue = [], [], True, False
    for i, c in enumerate(t):
        if H.match(c) or c in '"[': continue  # رموز إبراز المعاني بين علامتي تنصيص أو معقوفين داخل الكلمة
        if c == ']': glue = True; continue
        if glue and c == ' ': glue = False; continue
        glue = False
        c = norm_char(c)
        if not c: continue
        if '\u0621' <= c <= '\u064A':
            out.append(c); idx.append(i); sp = False
        elif not sp:
            out.append(' '); idx.append(i); sp = True
    return ''.join(out), idx

def key(s, n=4):
    w = normalize(s)[0].split()
    return ' '.join(w[:n])

book, verses, outp, title, *ranges = sys.argv[1:]
def load_dump(fn):
    """نص منقول صفحةً صفحة من خزانة المعارف: سطر «=====ج/ص» (أو «=====ص») قبل كل صفحة، و«§» قبل عنوان الباب."""
    pages = []
    for blk in open(fn, encoding='utf-8').read().split('=====')[1:]:
        head, _, body = blk.partition('\n')
        vol, _, pg = head.strip().rpartition('/')
        pages.append({'vol': vol or '1', 'page': pg, 'text': body})
    return {'pages': pages}
B = load_dump(book) if book.endswith('.txt') else json.load(open(book))
V = {v[0]: v for v in json.load(open(verses))}
pages = B['pages']
multi = len({p.get('vol') for p in pages}) > 1 or any('/' in l for l in open(book, encoding='utf-8').readlines()[:1] if book.endswith('.txt'))
# النص كله بعلامات صفحات
text, marks = '', []
for p in pages:
    marks.append((len(text), (f"{p['vol']}/{p['page']}" if multi else str(p['page']))))
    t = (p.get('text') or '').split('_________')[0]  # ما بعد الخط حواشي المحقق: لا تدخل
    t = re.sub(r'\s*\(\^[٠-٩0-9]+\)', '', t)
    t = re.sub(r'<span data-type="title"[^>]*>', '\n§', t).replace('</span>', '\n')
    t = re.sub(r'<[^>]+>', '', t)
    text += t + '\n'
N, IX = normalize(text)
def page_at(i):
    pg = marks[0][1]
    for a, b in marks:
        if a > i: break
        pg = b
    return pg

def locate(n, cur):
    """أقرب موضع للبيت n بعد cur: بأول أربع كلمات من الصدر، أو أول ثلاث، أو بأول العجز مرجوعًا إلى أول الصدر."""
    cands = [x for x in (N.find(key(V[n][1]), cur),) if x >= 0]
    k3 = N.find(key(V[n][1], 3), cur)  # ثلاث كلمات تكثر في الكلام («إذا لم يكن»): تُقبل إن تلاها أول العجز
    ls3 = len(normalize(V[n][1])[0])
    while k3 >= 0 and N.find(key(V[n][2], 2), k3, k3 + ls3 + 60) < 0:
        k3 = N.find(key(V[n][1], 3), k3 + 1)
    if k3 >= 0: cands.append(k3)
    ka = N.find(key(V[n][2], 3), cur)
    if ka >= 0:  # العجز وُجد: ابدأ من أول كلمة من الصدر قبله
        ls = len(normalize(V[n][1])[0])
        w1 = N.rfind(key(V[n][1], 1), max(cur, ka - ls - 40), ka)
        if w1 >= 0: cands.append(w1)
        elif not cands: cands.append(max(cur, ka - ls - 3))  # تقدير بطول الصدر (تصحيف في أوله)؛ لا يُقدَّم على الصدر الموجود لأن العجز قد يكون كلامًا عاديًا (أبو عمرو البصري)
    return min(cands) if cands else -1

def find(k, start, limit=None):
    j = N.find(k, start, limit)
    return j

out = [f'# {title} — مقسوم على الأبيات بـ scripts/shuruh_turath.py من {book.split("/")[-1]} (تراث). الكلام بحروفه.',
       '# @p الصفحة، @v مدى الأبيات، @h كلام على عنوان الباب (قبل أول بيت).']
miss = []
for r in ranges:
    a, b = map(int, r.split('-'))
    # مواضع الأبيات بالترتيب
    pos, cur = {}, 0
    # بداية الباب: أول ظهور للبيت الأول بعد آخر ظهور سابق معقول
    for n in range(a, b + 2):
        if n not in V: continue
        k = key(V[n][1])
        j = locate(n, cur)
        if j < 0:
            if n <= b: miss.append(n)
            continue
        if n == a:  # أول بيت: الظهور الذي يتلوه البيت الثاني قريبًا (لا الاستشهاد العابر في المقدمة)
            # الظهور الذي يتلوه البيت الثاني قريبًا (لا الاستشهاد العابر في المقدمة)،
            # إلا أن يأتي البيت عقب عنوان الباب مباشرة فهو موضعه وإن طال شرحه
            j0 = j
            num = str(a).translate(str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩'))
            while a + 1 in V and a + 1 <= b:
                if num in text[max(0, IX[j] - 12):IX[j]]: break  # البيت مسبوق برقمه: هو موضع الشرح
                hd = text.rfind('§', 0, IX[j])
                if hd >= 0 and IX[j] - hd < 120 and re.search('باب|سورة|فاتحة', text[hd:hd + 60].split('\n')[0]) and '\n' not in text[text.find('\n', hd) + 1:IX[j]].strip():
                    break
                nxt = locate(a + 1, j + 1)
                if 0 <= nxt - j < 1500: break
                j2 = locate(a, j + 1)
                if j2 < 0: break
                j = j2
        pos[n] = j; cur = j + len(k)
    ns = [n for n in sorted(pos) if n <= b]
    endpos = pos.get(b + 1)
    # نهاية الباب: عنوان الباب التالي إن ظهر قبل البيت التالي
    def verse_end(n):
        j = pos[n]; e = key(V[n][2])[-12:] if False else None
        w = normalize(V[n][2])[0].split()
        tail = ' '.join(w[-2:])
        k = N.find(tail, j, j + 400)
        return k + len(tail) if k >= 0 else j + len(normalize(V[n][1] + ' ' + V[n][2])[0])
    # كلام الشارح على عنوان الباب: بين العنوان وأول بيت
    h = text.rfind('§', 0, IX[pos[a]]) if a in pos else -1
    if h >= 0 and IX[pos[a]] - h < 4000 and re.search('باب|سورة|فاتحة', text[h:h + 80].split('\n')[0]):
        intro = text[h:IX[pos[a]]].split('\n', 1)
        body = re.sub(r'[\s\d٠-٩\-–ـ\(\)\.]+$', '', intro[1] if len(intro) > 1 else '').strip()
        if len(body) > 30:
            out.append(f'@p {page_at(h)}'); out.append(f'@h {a}')
            out.extend(l.strip() for l in body.split('\n') if l.strip())
    groups = []
    for n in ns:
        if groups and pos[n] - verse_end(groups[-1][-1]) < 40:
            groups[-1].append(n)
        else:
            groups.append([n])
    for gi, g in enumerate(groups):
        s = verse_end(g[-1])
        e = pos[groups[gi + 1][0]] if gi + 1 < len(groups) else (endpos if endpos else s + 6000)
        # لا يدخل رقم البيت التالي أو علامة السطر في المقطع
        raw = text[IX[s]: IX[e] if e < len(IX) else len(text)]
        if '§' in raw: raw = raw[:raw.index('§')]  # عنوان الباب التالي
        raw = re.sub(r'[\s\d٠-٩\-–ـ\(\)\.]+$', '', raw).strip(' \n:…-')
        raw = re.sub(r'^[\s"«»\)\]…\.:،]+', '', raw)
        fl = raw.split('\n', 1)
        if len(fl) == 2 and len(fl[0].strip()) < 8: raw = fl[1].lstrip()  # بقية من البيت
        # تقسيم على الصفحات
        out.append(f'@p {page_at(IX[s])}')
        out.append(f'@v {g[0]}' + (f'-{g[-1]}' if len(g) > 1 else ''))
        seg_start = IX[s]; last = page_at(IX[s])
        lines = raw.split('\n')
        off = text.find(raw, IX[s] - 5)
        acc = off
        for ln in lines:
            pg = page_at(acc)
            if pg != last:
                out.append(f'@p {pg}'); last = pg
            if ln.strip(): out.append(ln.strip())
            acc += len(ln) + 1
print('\n'.join(f'missing verse {n}' for n in miss) or 'all found', file=sys.stderr)
fixed = out
open(outp, 'w').write('\n'.join(fixed) + '\n')
