"""كتب التفسير المأخوذة من نسخ QUL (spa5k/tafsir_api): يطابقها بطبعاتها، ويستضيف نصوصها في الموقع.

الاستعمال: python3 -I sites/fasr/scripts/build_qul_tafsir.py [--pages] [--host] <مجلد_التنزيل> <أسماء كتب بأعيانها…>
  --pages  يقابل نص الكتاب بنسخة الشاملة (عن «تراث») المذكورة في edition.shamela من books.json، فيُستخرج
           لكل مقطع جزؤه وصفحته في أوله وآخره إلى content/tafsir/pages.json؛ وما لم يُعرف موضعه تُرك بلا صفحة
  --host   يكتب النص كما هو في public/data/tafsir/<slug>/<سورة>.json مقاطعَ [من، إلى، النص]، والسورة الطويلة ملفات
           (كما في build_turath_tafsir.py)، ويجعل في بطاقة الكتاب local ومعه "from": "qul"
والمقطع الذي يفسر عدة آيات مكرر في الأصل في كل آية منها، فيُكتب هنا مرة واحدة.
"""
import bisect, json, os, re, shutil, sys, urllib.request
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
C, OUT = f'{ROOT}/content/tafsir', f'{ROOT}/public/data/tafsir'
CHUNK = 220_000  # كما في build_turath_tafsir.py
load = lambda n: json.load(open(f'{C}/{n}.json', encoding='utf-8'))
AYAT = {x['n']: x['ayat'] for x in json.load(open(f'{ROOT}/src/data/quran.json', encoding='utf-8'))['surahs']}
VERSION = load('books')['source']['version']
# معرّف الكتاب في الأصل حيث يخالف معرّفه هنا: «ar-tafsir-al-tha-alibi» في الأصل نص «الكشف والبيان» للثعلبي، لا «الجواهر الحسان» للثعالبي
SRC = {'ar-tafsir-al-tha-alibi': 'ar-tafsir-al-tha-alibi-527'}

LETTERS = re.compile('[^ء-ي]')
SAME = str.maketrans('أإآٱىةؤئ', 'اااايهوي')
norm = lambda t: LETTERS.sub('', t.translate(SAME))


def get(url, path):
    if not os.path.exists(path):
        os.makedirs(os.path.dirname(path), exist_ok=True)
        req = urllib.request.Request(url, headers={'User-Agent': 'curl/8'})
        data = urllib.request.urlopen(req, timeout=120).read()
        with open(path, 'wb') as f: f.write(data)
    return json.load(open(path, encoding='utf-8'))


def passages(raw, slug):
    """{سورة: [[من، إلى، النص]]}"""
    src = SRC.get(slug, slug)
    one = lambda s: get(f'https://raw.githubusercontent.com/spa5k/tafsir_api/{VERSION}/tafsir/{src}/{s}.json', f'{raw}/{src}/{s}.json')
    out = {}
    with ThreadPoolExecutor(12) as ex:
        for s, rows in zip(AYAT, ex.map(one, AYAT)):
            g = out[s] = []
            for r in rows:
                t = (r.get('text') or '').strip()
                if not t: continue
                if g and g[-1][2] == t and g[-1][1] + 1 == r['ayah']: g[-1][1] = r['ayah']
                else: g.append([r['ayah'], r['ayah'], t])
    return out


def align(raw, G, book, multi):
    """{«سورة:آية»: [ج، ص، ج إلى، ص إلى]} بمقابلة الحروف وحدها، والبحث من آخر موضع عُرف."""
    P = get(f'https://files.turath.io/books-v3/{book}.json', f'{raw}/turath/{book}.json')['pages']
    parts, ends, n = [], [], 0
    for p in P:
        t = re.split(r'\n_{5,}\n?', p['text'])[0]  # بلا حواشي المحقق
        t = norm(re.sub(r'<[^>]+>|&\w+;', '', t))
        parts.append(t); n += len(t); ends.append(n)
    S = ''.join(parts)
    def at(i):
        p = P[min(bisect.bisect_right(ends, i), len(P) - 1)]
        return [int(p['vol']) if multi and str(p.get('vol') or '').isdigit() else 1, p['page']]
    res, cur, lost = {}, 0, []
    for s, rows in G.items():
        for a, _, t in rows:
            L = norm(re.sub(r'\[\[.*?\]\]|\(p-.*?\)', '', t, flags=re.S)); hit = None
            for w, near in ((60, 150_000), (35, 40_000), (22, 6_000)):  # كلما قصرت العبارة ضاق مجال البحث
                for off in (0, 15, 40, 90, 160, 300, 600):
                    q = L[off:off + w]
                    if len(q) < w: break
                    i = S.find(q, cur, cur + near)
                    if i < 0 and w == 60:
                        i = S.find(q)
                        if i >= 0 and S.find(q, i + 1) >= 0: i = -1  # متكرر في الكتاب، فلا يُعرف أيها هو
                    if i >= 0:  # أول المقطع قبل العبارة، إلا أن يخالف لفظه النسخة فيُبدأ من العبارة
                        hit = i - off if off and i >= off and S[i - off:i - off + 10] == L[:10] else i; break
                if hit is not None: break
            if hit is None: lost.append(f'{s}:{a}'); continue
            end = min(hit + max(len(L) - 1, 0), len(S) - 1)
            for back in (0, 30, 80, 150):  # آخر المقطع بلفظه إن وُجد، وإلا فبعدد حروفه
                q = L[len(L) - 40 - back:len(L) - back] if len(L) >= 40 + back else ''
                j = S.find(q, hit, hit + int(len(L) * 1.2) + 400) if q else -1
                if j >= 0: end = min(j + 39 + back, len(S) - 1); break
            x, y = at(hit), at(end)
            if x[1] is None or y[1] is None: continue
            res[f'{s}:{a}'] = x + y
            if hit > cur - 3000: cur = max(cur, hit)
    # الكتاب على ترتيب المصحف، فما خرج موضعه عن ترتيب جيرانه (عبارة متشابهة أو كلام منقول من سورة أخرى) لا تُذكر له صفحة؛
    # إلا أن تتوالى مقاطع كثيرة، فذلك موضعها في المطبوع (كملحق تفسير السعدي من البقرة ٢٣٨ إلى آل عمران ١٢٩ في آخره)
    keys = list(res); tails, idx, prev = [], [], {}
    for i, k in enumerate(keys):
        v = res[k][:2]; j = bisect.bisect_right(tails, v)
        tails[j:j + 1] = [v]; idx[j:j + 1] = [i]; prev[i] = idx[j - 1] if j else None
    keep, i = set(), idx[-1] if idx else None
    while i is not None: keep.add(keys[i]); i = prev[i]
    run = []
    for k in keys + [None]:
        if k and k not in keep and (not run or res[run[-1]][:2] <= res[k][:2]): run.append(k); continue
        if len(run) >= 8: keep.update(run)
        run = [k] if k and k not in keep else []
    return {k: v for k, v in res.items() if k in keep}, lost + [f'{k}*' for k in keys if k not in keep]


def host(slug, G):
    shutil.rmtree(f'{OUT}/{slug}', ignore_errors=True); os.makedirs(f'{OUT}/{slug}')
    chunks = {}
    for s, rows in G.items():
        files, size = [], 0
        for r in rows:
            n = len(r[2].encode())
            if not files or size + n > CHUNK: files.append([]); size = 0
            files[-1].append(r); size += n
        if len(files) > 1: chunks[str(s)] = [f[0][0] for f in files[1:]]
        for k, f in enumerate(files or [[]]):
            with open(f"{OUT}/{slug}/{s}{f'-{f[0][0]}' if k else ''}.json", 'w', encoding='utf-8') as h:
                json.dump(f, h, ensure_ascii=False, separators=(',', ':'))
    return chunks


def job(a):
    raw, slug, ed, pages, hosted = a
    G = passages(raw, slug)
    r = {'slug': slug, 'spans': {}, 'miss': {}, 'cover': 0}
    for s, rows in G.items():
        multi = [[f, t] for f, t, _ in rows if t > f]
        if multi: r['spans'][str(s)] = multi
        have = {x for f, t, _ in rows for x in range(f, t + 1)}
        gone = [x for x in range(1, AYAT[s] + 1) if x not in have]
        if gone: r['miss'][str(s)] = gone if have else 'all'
        r['cover'] += len(have)
    if pages and ed: r['pages'], r['lost'] = align(raw, G, ed['shamela'], ed['multiVol'])
    if hosted: r['local'] = host(slug, G)
    r['n'] = sum(map(len, G.values()))
    return r


def main():
    flags = [x for x in sys.argv[1:] if x.startswith('--')]
    raw, *slugs = [x for x in sys.argv[1:] if not x.startswith('--')]
    books, sp, pg = load('books'), load('spans'), load('pages')
    by = {b['slug']: b for b in books['books']}
    with ProcessPoolExecutor(4) as ex:
        for r in ex.map(job, [(os.path.abspath(raw), x, by[x].get('edition'), '--pages' in flags, '--host' in flags) for x in slugs]):
            slug = r['slug']; b = by[slug]
            b['cover'] = sp['cover'][slug] = r['cover']; sp['spans'][slug] = r['spans']
            sp['miss'].pop(slug, None)
            if r['miss']: sp['miss'][slug] = r['miss']
            if 'pages' in r: pg['pages'][slug] = r['pages']
            if 'local' in r: b['local'] = r['local']; b['from'] = 'qul'
            print(slug, 'آيات', r['cover'], 'مقاطع', r['n'], 'عُرفت صفحته', len(r.get('pages', {})), 'لم تُعرف', ' '.join(r.get('lost', [])))
    for n, o, k in (('books', books, dict(indent=1)), ('spans', sp, dict(separators=(',', ':'))), ('pages', pg, dict(separators=(',', ':')))):
        with open(f'{C}/{n}.json', 'w', encoding='utf-8') as f: json.dump(o, f, ensure_ascii=False, **k)


if __name__ == '__main__':
    main()
