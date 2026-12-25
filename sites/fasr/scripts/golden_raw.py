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

# first/last = أول صفحة من التفسير وآخرها، وما سواهما مقدمات وفهارس
BOOKS = {
    'fi-zilal': dict(id=66703, first=12, last=3894, text=zilal, page={493: 513}),  # رقم صفحة أُدخل في النسخة «513165»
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
        rows = sorted(rows + [(i, 0, '0', '') for i in gone])
        H = [dict(title=t.strip(), page=p, level=int(l)) for p, l, t in q.execute('select cast(id as int), lvl, tit from title order by cast(id as int), rowid')]
        pages = []
        for i, page, part, t in rows:
            t = re.sub(r'\r\n?', '\n', t or '').replace('<', '‹').replace('>', '›')
            t = c['text'](t) if c['first'] <= i <= c['last'] else ''
            t = re.sub(r'(<span[^>]*>)|(\d+)', lambda m: m[1] or m[2].translate(D), t)
            pages.append(dict(vol=part, page=c.get('page', {}).get(i, int(page)), text=t))
        for h in H: h['title'] = h['title'].translate(D)
        for x, o in (('json', {'pages': pages}), ('idx', {'indexes': {'headings': H}})):
            with open(f'{raw}/{n}.{x}', 'w', encoding='utf-8') as f: json.dump(o, f, ensure_ascii=False)
        print(slug, 'صفحات', len(pages), 'فيها نص', sum(1 for p in pages if p['text'].strip()), 'عناوين', len(H))

if __name__ == '__main__':
    main()
