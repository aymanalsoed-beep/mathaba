"""يجهّز لـbuild_turath_tafsir.py ملفي الكتب التي ليست في «تراث»، من نسخ «الشاملة الذهبية».

الاستعمال: python3 -I sites/fasr/scripts/golden_raw.py مجلد_التنزيل [أسماء كتب بأعيانها…]
ثم:       python3 -I sites/fasr/scripts/build_turath_tafsir.py مجلد_التنزيل أسماء_الكتب

ينزّل قاعدة الكتاب (SQLite: صفحة، جزء، نص، فهرس)، ويكتب <الرقم>.json و<الرقم>.idx على صورة ملفي تراث.
والتغيير في الصورة لا في الكلام: الأرقام مشرقية، والعناوين معلَّمة، وتُترك صفحات العنوان والفهارس.
"""
import gzip, json, os, re, sqlite3, subprocess, sys

BASE = 'https://huggingface.co/datasets/Saheerakp/golden-shamela/resolve/main/books'
D = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')
HEAD = re.compile(r'\[سورة [^(\n]+\(\d+\) ?: (?:الآيات|آية) \d+(?: الى \d+)?\]')

def zilal(x):
    """سطور الصفحة، أو لا شيء إن كانت صفحة عنوان أو فهرس."""
    if 'فهرس المجلد' in x[:60] or len(re.findall(r'الآيات من\s\d+- \d+', x)) > 2: return ''
    if len(x) < 400 and 'المجلد الثالث الأجزاء' in x: return ''
    if len(x) < 200 and re.search('الجزء|ويليه', x): return ''
    x = re.sub(r'(?m)^\[(?:المجلد|بقية سورة)[^\]\n]*\]\s*$', '', x)
    x = re.sub(r'انتهى الجزء ال[^\n]{3,30} ويليه[\s\S]*', '', x)
    out = []
    for l in x.split('\n'):
        k = l.strip()
        if HEAD.fullmatch(k): l = f"<span>{k.replace(') :', '):')}</span>"
        elif (m := re.match(r'\(\d+\) (?=سورة)', k)) and len(k) < 90: l = '<span>' + re.sub(r' ?«\d»', '', k[m.end():]) + '</span>'
        out.append(l)
    return '\n'.join(out)

# في نسخة «رموز الكنوز» كلمات من نص الآيات خرجت رموزًا لا حروفًا (بقية خط المصحف)، فتُردّ من نص القرآن الذي في المكتبة نفسها.
# WHOLE = ما ذهب نصه كله: {الصفحة: الآيات بترتيب الأسطر من الأعراف}، وآخر رمز في السطر رقم الآية؛ و() = تتمة سطر الصفحة السابقة
WHOLE = {1015: [(187, 187)], 1018: [(188, 188)], 1019: [(189, 190)], 1022: [(191, 195)], 1023: [()], 1025: [(196, 198), (199, 200)],
         1029: [(201, 202)], 1032: [(203, 203)], 1033: [(), (204, 204), (205, 206)], 1034: [()]}
JUNK = re.compile(r"[A-Za-z$#&@`~|+^%!\u0152-\u0192\u02c6\u02dc\u00a1-\u00aa\u00ac-\u00ba\u00bc-\u00ff\u0679-\u06ba=]|[\u0621-\u064a][\d]|^خ\)$")  # في سطر أصابه ذلك
GLYPH = re.compile(r"[A-Za-z$#&@`\u06ba\u0192\u00e8\u00e7\u00f9\u00f4\u00f7=]")
bare = lambda w: re.sub(r'[ءآأؤإئاوىي]', '', re.sub(r'[^\u0621-\u064a]', '', w).replace('ة', 'ه'))

def mend(i, x, sura, quran, prev):
    out, whole = [], iter(WHOLE.get(i, []))
    Q = [(a, w, bare(w)) for a, t in quran[sura] for w in t.split()] if sura else []
    for h, l in enumerate(x.split('\n')):
        if not GLYPH.search(l) or 'shamela.ws' in l: out.append('' if 'shamela.ws' in l else l); continue
        if i in WHOLE:
            r = next(whole)
            if r: out.append('﴿' + ' '.join(f'{t} ({a})' for a, t in quran[sura] if r[0] <= a <= r[1]) + '﴾')
            continue
        w, new, k = l.split(' '), [], 0
        if re.fullmatch('ا[ةتثجحخدذرز]{1,3}ب', w[-1]): w.pop()  # رقم الآية الأخيرة برموز الخط
        while k < len(w):
            if not JUNK.search(w[k]): new.append(w[k]); k += 1; continue
            e = k
            while e < len(w) and JUNK.search(w[e]): e += 1
            last = [b for b in map(bare, (prev.split() if not h else []) + new) if b][-3:]  # وأول الصفحة تتمة لما قبلها
            f = next((n for n in range(e, len(w)) if JUNK.search(w[n])), len(w))
            nx = [b for b in map(bare, w[e:min(f, e + 5)]) if b][:3]
            m = re.match(r'\((\d+)\)', w[e]) if e < len(w) else None
            if m: z = max(n for n, q in enumerate(Q) if q[0] == int(m[1])) + 1  # آخر الآية
            elif not nx:  # آخر السطر: إلى آخر الآية التي فيها ما قبله
                at = [n for n in range(len(Q)) if Q[n][2] and [q[2] for q in Q[:n + 1] if q[2]][-len(last):] == last]
                assert len(at) == 1, (i, l); z = max(n for n, q in enumerate(Q) if q[0] == Q[at[0]][0]) + 1
            else:
                at = [n for n in range(len(Q)) if (g := [q[2] for q in Q[n:n + 7] if q[2]][:len(nx)]) == nx and Q[n][2]]
                assert at, (i, l); z = at[0]
                while z and not Q[z - 1][2]: z -= 1  # كلمة لا هيكل لها قبله
            pv = last[-1] if last else ''
            y = z - 1
            while Q[y][0] == Q[z - 1][0] and y >= 0 and not (pv and Q[y][2] == pv): y -= 1
            print('   رُدَّ:', i, ' '.join(w[k:e])[:30], '←', ' '.join(q[1] for q in Q[y + 1:z]), '|', ' '.join(w[e:e + 3]))
            new += [q[1] for q in Q[y + 1:z]]; k = e
        out.append(' '.join(new))
    return '\n'.join(out)

HARAKA = re.compile(r'[\u064b-\u0652\u0670]')
def ayat(l):
    """نص الآيات في صدر الشرح مضبوط بلا قوسين، والشرح غير مضبوط: يُحاط المضبوط من أول السطر بـ﴿ ﴾."""
    w = l.split(' '); n = 0
    full = lambda x: len(HARAKA.findall(x)) >= .5 * len(re.sub(r'[^\u0621-\u064a]', '', x)) and bool(re.search('[\u0621-\u064a]', x))
    for k, x in enumerate(w):
        if '﴿' in x or '«' in x: break
        if full(x): n = k + 1
        elif re.fullmatch(r'\(\d+\)', x) and n == k: n = k + 1
        elif sum(map(full, w[k + 1:k + 5])) < 3: break
    if n < 4 or sum(map(full, w[:n])) < .7 * n: return l
    return f"﴿{re.sub(r'^[*( ]+', '', ' '.join(w[:n]))}﴾ {' '.join(w[n:])}".strip()

def rumuz(x):
    x = re.sub(r'\n?\(\d+/ ?\d+\)\s*$', '', x)  # رقم الصفحة في ذيلها
    a, n, b = x.partition('\n__________\n')
    a = re.sub(r'(?<=[\u064b-\u0652])(?=و?قوله تعالى)', ' ', a).replace('{', '﴿').replace('}', '﴾')
    a = re.sub(r'(?<=﴿) +| +(?=﴾)', '', a)
    return '\n'.join(ayat(l.strip()) for l in a.split('\n')) + n + b

# first/last = أول صفحة من التفسير وآخرها، وما سواهما مقدمات وفهارس
BOOKS = {
    'fi-zilal': dict(id=66703, first=12, last=3894, text=zilal, page={493: 513}),  # رقم صفحة أُدخل في النسخة «513165»
    'rumuz-kunuz': dict(id=22510, first=134, last=5370, text=rumuz, suras=[3, 4, *range(6, 115)]),
}

def main():
    raw, only = os.path.abspath(sys.argv[1]), sys.argv[2:]
    os.makedirs(raw, exist_ok=True)
    for slug, c in BOOKS.items():
        if only and slug not in only: continue
        n, db = c['id'], f"{raw}/{c['id']}.db"
        if not os.path.exists(db):
            subprocess.run(['curl', '-fsSL', '-o', f'{db}.gz', f'{BASE}/{n % 10}/{n}.db.gz'], check=True)
            with gzip.open(f'{db}.gz') as f, open(db, 'wb') as g: g.write(f.read())
        q = sqlite3.connect(db)
        rows = q.execute('select cast(id as int), page, part, nass from book order by cast(id as int)').fetchall()
        gone = set(range(1, rows[-1][0] + 1)) - {r[0] for r in rows}  # رقم بلا صفحة: يُترك موضعه خاليًا، فالترتيب هو رقم الصفحة في الفهرس
        assert len(rows) + len(gone) == rows[-1][0], slug
        for i in sorted(gone):
            if c['first'] <= i <= c['last']: print('   رقم بلا صفحة:', slug, i)
        rows = sorted(rows + [(i, 0, '0', '') for i in gone])
        H = [dict(title=t.strip(), page=p, level=int(l)) for p, l, t in q.execute('select cast(id as int), lvl, tit from title order by cast(id as int), rowid')]
        quran, sura, prev = {}, 0, ''
        if c.get('suras'):
            qdb = f'{raw}/quran.db'
            if not os.path.exists(qdb): subprocess.run(['curl', '-fsSL', '-o', qdb, BASE.replace('/books', '/app_updates/assets/quran.db')], check=True)
            for s, a, t in sqlite3.connect(qdb).execute('select surah_id, ayah_num, text from ayahs order by 1, 2'): quran.setdefault(s, []).append((a, t))
        at = dict(zip([h['page'] for h in H if h['page'] >= c['first'] and h['title'].startswith('سورة')], c.get('suras', [])))
        pages, index = [], None  # index = جزء بدأ فهرسه، وهو آخره
        for i, page, part, t in rows:
            t = re.sub(r'\r\n?', '\n', t or '').replace('<', '‹').replace('>', '›')
            if re.match(r'\s*فهرس المحتويات', t): index = part
            sura = at.get(i, sura)
            if quran and c['first'] <= i <= c['last']:
                body, sep, notes = t.partition('\n__________\n'); t = mend(i, body, sura, quran, prev) + sep + notes; prev = body.rstrip().split('\n')[-1]
            t = c['text'](t) if c['first'] <= i <= c['last'] and part != index else ''
            for k, h in enumerate(H, 1):  # عنوان السورة في موضعه من الصفحة
                if h['page'] == i and slug != 'fi-zilal' and h['title'].startswith('سورة'):
                    m = re.search(rf"^.*{re.escape(h['title'])}.*$", t, re.M)
                    if m and len(m[0]) < 60: t = f'{t[:m.start()]}<span id="toc-{k}">{m[0].strip()}</span>{t[m.end():]}'
                    else: print('   عنوان في أول الصفحة:', slug, i, h['title'], repr(t[:90]))
            t = re.sub(r'(<span[^>]*>)|(\d+)', lambda m: m[1] or m[2].translate(D), t)
            pages.append(dict(vol=part, page=c.get('page', {}).get(i, int(page)), text=t))
        for h in H: h['title'] = h['title'].translate(D)
        for x, o in (('json', {'pages': pages}), ('idx', {'indexes': {'headings': H}})):
            with open(f'{raw}/{n}.{x}', 'w', encoding='utf-8') as f: json.dump(o, f, ensure_ascii=False)
        print(slug, 'صفحات', len(pages), 'فيها نص', sum(1 for p in pages if p['text'].strip()), 'عناوين', len(H))

if __name__ == '__main__':
    main()
