#!/usr/bin/env python3
"""يجمع أعلام الأقسام في سجلّ واحد: data/core/persons.json.

المصادر:
- مكنز: sites/maknaz/db/seed/001_reference.sql (جدول persons: القراء والرواة والطرق)
- فسر:  sites/fasr/public/data/athar/*/*.json (قائلو الآثار المصنّفون بطبقة أو وفاة)
- الكتب: data/core/books.json (مؤلفو كتب الأقسام الأربعة، ويولَّد قبله بـ build_books.py)
- أعلام: data/alam/persons.json (أعلام تُكتب تراجمهم وليسوا في الأقسام، كشيوخ أسانيد القراء)

العَلَم الواحد في مصدرين يُعرف بتطابق أحد أسمائه (الاسم، الاسم الكامل، الألقاب) بعد
التطبيع، ولا يُدمج شيء بالتخمين. ما يُحتمل أنه العَلَم نفسه (وفاة واحدة واسم يحوي الآخر)
يُذكر في التقرير ولا يُدمج، ويُضاف دمجه يدويًّا في SAME أدناه بعد التحقق.

المعرّفات ثابتة: يُقرأ الملف السابق، فمن كان له معرّف احتفظ به، ومن جاء جديدًا أخذ الرقم التالي.

الاستعمال: python3 -I scripts/core/build_persons.py [جذر المستودع]
"""
import glob
import json
import os
import re
import sys

ROOT = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(__file__), '..', '..'))
P = lambda *a: os.path.join(ROOT, *a)
OUT = P('data', 'core', 'persons.json')

# أسماء متحقَّق أنها لعَلَم واحد، ولا يلتقطها التطابق الآلي: كل مجموعة عَلَم واحد.
SAME = [
    ('ابن كثير المكي', 'عبد الله بن كثير المكي'),  # القارئ، ت ١٢٠
    ('مجد الدين الفيروزآبادي', 'الفيروزآبادي'),  # صاحب البصائر والقاموس، ت ٨١٧
    ('أبو مالك غزوان الغفاري', 'أبو مالك الغفاري'),  # «أبو مالك الذي روى عنه السدي هو صاحب التفسير اسمه غزوان»: التاريخ وأسماء المحدثين للمقدمي ص١٢٥
]


def norm(s):
    s = re.sub(r'[ً-ٰٟـ]', '', s or '')
    s = s.translate(str.maketrans('أإآىة', 'ااايه'))
    s = re.sub(r'\[.*?\]|\(.*?\)|[«»"،:–\-]', ' ', s)
    s = re.sub(r'\bعبد ال', 'عبدال', s)
    return ' '.join(s.split())


def sql_rows(sql, table):
    for m in re.finditer(rf"INSERT INTO {table} \(([^)]*)\) VALUES(.*?);", sql, re.S):
        cols = [c.strip() for c in m.group(1).split(',')]
        for row in re.finditer(r"^\s*\((.*)\)\s*,?\s*$", m.group(2), re.M):
            vals = re.findall(r"'(?:[^']|'')*'|-?\d+|NULL", row.group(1))
            vals = [None if v == 'NULL' else int(v) if re.fullmatch(r'-?\d+', v) else v[1:-1].replace("''", "'")
                    for v in vals]
            yield dict(zip(cols, vals))


def pg_array(v):
    v = (v or '{}').strip('{}')
    return [x.strip().strip('"') for x in v.split(',') if x.strip()]


def load():
    """يعيد قائمة (القسم، المفتاح في القسم، السجل)."""
    out = []
    sql = open(P('sites', 'maknaz', 'db', 'seed', '001_reference.sql'), encoding='utf-8').read()
    for r in sql_rows(sql, 'persons'):
        out.append(('maknaz', r['name'], {
            'name': r['name'], 'full_name': r.get('full_name'), 'aliases': pg_array(r.get('aliases')),
            'death': r.get('death_hijri'), 'roles': pg_array(r.get('roles'))}))

    sayers = {}
    for f in sorted(glob.glob(P('sites', 'fasr', 'public', 'data', 'athar', '*', '*.json'))):
        for sec in json.load(open(f, encoding='utf-8')).get('sections', []):
            for it in sec.get('items', []):
                s = it.get('s')
                if not s or not (it.get('g') or it.get('d')):
                    continue
                rec = sayers.setdefault(s, {'name': s, 'tabaqa': it.get('g'), 'death': it.get('d'), 'athar': 0})
                rec['athar'] += 1
    out += [('fasr', k, v) for k, v in sayers.items()]

    for b in json.load(open(P('data', 'core', 'books.json'), encoding='utf-8'))['books']:
        if b.get('author'):
            out.append(('books', b['author'], {'name': b['author'], 'death': b.get('death'), 'book': b['id']}))
    extra = P('data', 'alam', 'persons.json')
    if os.path.exists(extra):
        for r in json.load(open(extra, encoding='utf-8'))['persons']:
            out.append(('alam', r['name'], {'name': r['name'], 'full_name': r.get('full_name'),
                                            'aliases': r.get('aliases', []), 'death': r.get('death'),
                                            'roles': r.get('roles', [])}))
    return out


def main():
    old = {}
    if os.path.exists(OUT):
        for p in json.load(open(OUT, encoding='utf-8'))['persons']:
            for n in p['names']:
                old.setdefault(norm(n), []).append((p['id'], p.get('death')))
    same = {norm(n): i for i, g in enumerate(SAME) for n in g}

    persons, by_name, report = [], {}, []
    for site, key, rec in load():
        names = [rec['name'], rec.get('full_name'), *rec.get('aliases', [])]
        keys = {norm(n) for n in names if n}
        keys |= {f'same:{same[k]}' for k in keys if k in same}
        # الاسم المشترك لا يكفي إن اختلفت الوفاتان: «ابن كثير» القارئ غير المفسّر، و«شعبة» الراوي غير ابن الحجاج
        hit = next((q for k in keys for q in by_name.get(k, [])
                    if not (q['death'] and rec.get('death') and q['death'] != rec['death'])), None)
        if hit is None:
            p = {'id': None, 'name': rec['name'], 'full_name': rec.get('full_name'), 'death': rec.get('death'),
                 'tabaqa': rec.get('tabaqa'), 'roles': [], 'names': [], 'sites': {}, 'books': []}
            persons.append(p)
        else:
            p = hit
            p['death'] = p['death'] or rec.get('death')
            p['full_name'] = p['full_name'] or rec.get('full_name')
            p['tabaqa'] = p['tabaqa'] or rec.get('tabaqa')
        for k in keys:
            if p not in by_name.setdefault(k, []):
                by_name[k].append(p)
        p['names'] += [n for n in names if n and n not in p['names']]
        p['roles'] += [r for r in rec.get('roles', []) if r not in p['roles']]
        if site == 'books':
            p['books'].append(rec['book'])
            if 'muallif' not in p['roles']:
                p['roles'].append('muallif')
        elif site == 'fasr':
            # إن كان له في فسر اسمان جُمعت آثاره، وأُخذ الاسم والطبقة من أكثرهما ورودًا
            f = p['sites'].get('fasr')
            if f and f['athar'] >= rec['athar']:
                f['athar'] += rec['athar']
            else:
                p['sites']['fasr'] = {'name': key, 'athar': rec['athar'] + (f['athar'] if f else 0)}
                p['tabaqa'] = rec.get('tabaqa') or p['tabaqa']
        else:
            p['sites'][site] = {'name': key}

    # احتمالات للمراجعة اليدوية، لا تُدمج
    for k, ps in by_name.items():
        if len(ps) > 1 and not k.startswith('same:'):
            report.append('اسم واحد لأكثر من عَلَم (فُرّق بالوفاة): «' + k + '»: ' + '، '.join(f'ت {q["death"]}' for q in ps))
    for i, a in enumerate(persons):
        for b in persons[i + 1:]:
            if a['death'] and a['death'] == b['death']:
                na, nb = norm(a['name']), norm(b['name'])
                if na in norm(' '.join(b['names'])) or nb in norm(' '.join(a['names'])):
                    report.append(f'يُحتمل أنهما واحد: «{a["name"]}» و«{b["name"]}» (ت {a["death"]})')

    used = {i for v in old.values() for i, _ in v}
    nxt = max([int(i[1:]) for i in used] + [0]) + 1
    for p in persons:
        # الاسم المشترك («شعبة»، «ابن كثير») يُفرَّق بالوفاة حتى لا تتبدّل المعرّفات
        cands = [c for n in p['names'] for c in old.get(norm(n), [])]
        p['id'] = next((i for i, d in cands if d == p['death']), None) or next((i for i, d in cands if not d or not p['death']), None)
        if p['id'] is None or p['id'] in {q['id'] for q in persons if q is not p}:
            p['id'] = f'p{nxt:04d}'
            nxt += 1
        p['status'] = 'draft'
        for k in ('full_name', 'tabaqa'):
            if not p[k]:
                del p[k]
        for k in ('roles', 'books', 'sites'):
            if not p[k]:
                del p[k]

    persons.sort(key=lambda p: (p['death'] or 9999, p['name']))
    data = {
        '_note': 'سجلّ الأعلام الموحّد لأقسام مثابة، يولّده scripts/core/build_persons.py ولا يُعدَّل باليد. '
                 'names: كل أسمائه في الأقسام. sites: اسمه في كل قسم. books: معرّفات كتبه في data/core/books.json. '
                 'المعرّف ثابت لا يتغير بإعادة التوليد.',
        'persons': persons,
    }
    with open(OUT, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=1)
        f.write('\n')
    multi = sum(1 for p in persons if len(p.get('sites', {})) + bool(p.get('books')) > 1)
    print(f'{len(persons)} عَلَمًا في {OUT}، منهم {multi} في أكثر من مصدر')
    for line in report:
        print(' ', line)


main()
