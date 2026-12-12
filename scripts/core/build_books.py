#!/usr/bin/env python3
"""يجمع كتب الأقسام الأربعة في جدول واحد: data/core/books.json.

المصادر:
- فسر:   sites/fasr/content/books.json
- أفنان: sites/afnan/content/books.json
- مرقوم: sites/marqum/data/waqf/books.json (كتب الوقف والابتداء)
- مكنز:  sites/maknaz/db/seed/001_reference.sql (جدول sources)

لكل كتاب معرّف موحّد واحد، وفيه مفتاحه في كل قسم (sites)، فلا يتغير شيء في الأقسام الآن.
الكتاب الواحد في قسمين يُعرف بتطابق العنوان والمؤلف بعد التطبيع. وإذا استعمل قسمان
المفتاح نفسه لكتابين مختلفين، أخذ كل كتاب معرّفًا يميّزه، وذُكر ذلك في التقرير.

الاستعمال: python3 -I scripts/core/build_books.py [جذر المستودع]
"""
import json
import os
import re
import sys

ROOT = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(__file__), '..', '..'))
P = lambda *a: os.path.join(ROOT, *a)
FIELDS = ('title', 'author', 'death')
# مكنز يعرّف مصادره برقم تسلسلي في قاعدته، فلها هنا معرّفات ثابتة بالاسم المختصر.
MAKNAZ_IDS = {'النشر': 'ibnjazari_nashr', 'الطيبة': 'ibnjazari_tayyiba', 'الشاطبية': 'shatibi_hirz',
              'الدرة': 'ibnjazari_durra', 'البدور الزاهرة': 'qadi_budur'}


def norm(s):
    s = re.sub(r'[ً-ٰٟـ]', '', s or '')
    s = s.translate(str.maketrans('أإآىة', 'ااايه'))
    s = re.sub(r'\(.*?\)|[«»"،:–\-]', ' ', s)
    return ' '.join(s.split())


def load():
    out = []  # (site, key, record)
    for site in ('fasr', 'afnan'):
        for k, v in json.load(open(P('sites', site, 'content', 'books.json'), encoding='utf-8')).items():
            out.append((site, k, v))
    for b in json.load(open(P('sites', 'marqum', 'data', 'waqf', 'books.json'), encoding='utf-8'))['books']:
        out.append(('marqum', b['key'], {**{k: v for k, v in b.items() if k != 'key'}}))
    sql = open(P('sites', 'maknaz', 'db', 'seed', '001_reference.sql'), encoding='utf-8').read()
    for m in re.finditer(r"INSERT INTO sources \(([^)]*)\) VALUES(.*?);", sql, re.S):
        cols = [c.strip() for c in m.group(1).split(',')]
        for row in re.finditer(r"\(\s*('(?:[^']|'')*'(?:\s*,\s*(?:'(?:[^']|'')*'|\d+|NULL))*)\s*\)", m.group(2), re.S):
            vals = [None if v == 'NULL' else (int(v) if v.isdigit() else v[1:-1].replace("''", "'"))
                    for v in re.findall(r"'(?:[^']|'')*'|\d+|NULL", row.group(1))]
            r = dict(zip(cols, vals))
            rec = {'title': r['title'], 'short': r.get('short_title'), 'author': r.get('author'),
                   'death': r.get('author_death_hijri'), 'kind': r.get('kind')}
            for extra in ('edition', 'publisher', 'year', 'khizana_book_id'):
                if r.get(extra):
                    rec[extra] = r[extra]
            out.append(('maknaz', r.get('short_title') or r['title'], rec))
    return out


def main():
    books, by_ident, report = {}, {}, []
    for site, key, rec in load():
        ident = (norm(rec.get('title')), norm(rec.get('author')))
        if ident in by_ident:                        # الكتاب نفسه في قسم آخر
            b = books[by_ident[ident]]
            b['sites'][site] = key
            b['site_fields'][site] = rec
            report.append(f'مشترك: «{rec["title"]}» في {", ".join(b["sites"])}')
            continue
        uid = MAKNAZ_IDS.get(key) if site == 'maknaz' else key
        uid = uid if uid and re.fullmatch(r'[a-z0-9_\-]+', uid) else f'{site}_{len(books) + 1}'
        if uid in books:                             # المفتاح نفسه لكتاب آخر
            other = books[uid]
            report.append(f'تعارض مفتاح «{uid}»: «{other["title"]}» ({", ".join(other["sites"])}) و«{rec["title"]}» ({site})، فصار الثاني {site}_{uid}')
            uid = f'{site}_{uid}'
        books[uid] = {'id': uid, **{f: rec.get(f) for f in FIELDS}, 'sites': {site: key}, 'site_fields': {site: rec}}
        by_ident[ident] = uid
    data = {
        '_note': 'جدول الكتب الموحّد لأقسام مثابة، يولّده scripts/core/build_books.py ولا يُعدَّل باليد. '
                 'sites: مفتاح الكتاب في كل قسم. site_fields: بيانات القسم كما هي.',
        'books': sorted(books.values(), key=lambda b: (b['death'] or 9999, b['id'])),
    }
    path = P('data', 'core', 'books.json')
    with open(path, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=1)
        f.write('\n')
    print(f'{len(books)} كتابًا في {path}')
    for line in report:
        print(' ', line)


main()
