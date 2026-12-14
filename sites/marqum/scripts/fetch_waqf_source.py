#!/usr/bin/env python3
"""ينزّل نص كتاب من كتب الوقف من «تراث» (api.turath.io) إلى data/waqf/sources/<key>.json.

المخرج بصيغة data/waqf/sources/dani.json نفسها: بطاقة الكتاب، وفهرسه، وصفحاته بترقيم المطبوع
(location مثل «ج1/ص170»)، ونص المؤلف وحده بلا حواشي المحقق ولا أرقام إحالاتها.
رقم الكتاب في «تراث» هو رقمه في الشاملة وخزانة المعارف (حقل khizana في books.json).

الاستعمال: scripts/fetch_waqf_source.py sajawandi [من_صفحة]
  من_صفحة: أول صفحة (بترقيم «تراث» الداخلي) يبدأ منها كلام المؤلف في الوقوف؛ الافتراضي 1.
يحتاج الوصول إلى api.turath.io، فيُشغَّل من GitHub Actions (.github/workflows/waqf-source.yml).
"""
import concurrent.futures as cf
import hashlib
import html
import json
import os
import re
import sys
import time
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
WAQF = os.path.join(ROOT, 'data', 'waqf')
API = 'https://api.turath.io'
UA = {'User-Agent': 'marqum-waqf/1.0'}


def get_json(url, tries=6):
    for i in range(tries):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as r:
                return json.loads(r.read().decode('utf-8'))
        except Exception:  # noqa: BLE001
            if i == tries - 1:
                raise
            time.sleep(2 ** i)


def as_obj(x):
    return json.loads(x) if isinstance(x, str) else (x or {})


FOOT_SPLIT = re.compile(r'\n?_{4,}\n?')
FOOT_NO = re.compile(r'^\s*\(?([٠-٩0-9]{1,3})\)?[\s\-]', re.M)
MARK_PREV = r'[ء-ْٰ\]\)»"\'﴾]'
TAG = re.compile(r'<[^>]+>')


def clean(raw):
    """نص المؤلف بلا حواشي المحقق ولا أرقام إحالاتها (كما في afnan/scripts/fetch_books.py)."""
    parts = FOOT_SPLIT.split(raw or '', maxsplit=1)
    text = parts[0]
    if len(parts) > 1:
        for n in set(FOOT_NO.findall(parts[1])):
            e = re.escape(n)
            text = re.sub(r'\s?\(' + e + r'\)', '', text)
            text = re.sub(r'(?<=' + MARK_PREV + r') ?' + e + r'(?![٠-٩0-9/])', '', text)
    text = html.unescape(TAG.sub('', text))
    text = re.sub(r'[ \t]+\n', '\n', text)
    return re.sub(r'\n{3,}', '\n\n', text).strip()


def main():
    key = sys.argv[1]
    start = int(sys.argv[2]) if len(sys.argv) > 2 else 1
    books = json.load(open(os.path.join(WAQF, 'books.json'), encoding='utf-8'))
    books = books['books'] if isinstance(books, dict) else books
    book = next(b for b in books if b['key'] == key)
    bid = book['khizana']

    d = get_json(f'{API}/book?id={bid}&include=indexes&ver=3')
    meta, idx = as_obj(d.get('meta')), as_obj(d.get('indexes'))
    page_map = idx.get('page_map') or []
    wanted = [i for i in range(start, len(page_map) + 1) if page_map[i - 1]]
    print(f'{key} ({bid}): {len(page_map)} صفحة، يُنزَّل {len(wanted)}', flush=True)

    def page(i):
        return i, get_json(f'{API}/page?book_id={bid}&pg={i}&ver=3')

    raw = {}
    with cf.ThreadPoolExecutor(6) as ex:
        for i, p in ex.map(page, wanted):
            raw[i] = p.get('text', '')

    pages = []
    for i in wanted:
        pm = str(page_map[i - 1])
        v, p = pm.split(',', 1) if ',' in pm else ('1', pm)
        text = clean(raw[i])
        pages.append({
            'page_id': i, 'location': f'ج{v.strip() or 1}/ص{p.strip()}', 'status': 'draft',
            'source_url': f'https://shamela.ws/book/{bid}/{i}', 'text': text, 'note': '',
            'source_sha256': hashlib.sha256(raw[i].encode('utf-8')).hexdigest(),
        })
    toc = [{'title_id': n + 1, 'title': h['title'].strip(), 'page_id': h.get('page')}
           for n, h in enumerate(idx.get('headings') or [])]
    out = {
        'schema_version': 1, 'key': key, 'title': book['title'], 'author': book['author'],
        'death': book.get('death'), 'status': 'draft',
        'source': {'provider': 'تراث (الشاملة)', 'book_id': bid, 'url': f'https://shamela.ws/book/{bid}',
                   'edition': meta.get('info', ''), 'retrieved_at': time.strftime('%Y-%m-%d')},
        'note': 'نص النسخة الإلكترونية؛ مسودة تحتاج مراجعة على المصوّر. لم تُنقل حواشي المحقق.',
        'toc': toc, 'pages': pages,
    }
    path = os.path.join(WAQF, 'sources', f'{key}.json')
    with open(path, 'w', encoding='utf-8') as f:
        json.dump(out, f, ensure_ascii=False, indent=1)
    print(f'حُفظ {path}: {len(pages)} صفحة', flush=True)


if __name__ == '__main__':
    main()
