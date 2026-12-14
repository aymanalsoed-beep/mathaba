#!/usr/bin/env python3
"""يفحص ملفات الأقوال data/aqwal/{s}.json.

أخطاء توقف الفحص:
- كلمة في words ليست في data/core/words.tsv، أو بداية بعد نهاية.
- رقم أثر غير موجود في ملف آثار فسر لتلك الآية.
- معرّف معنى مكرر، أو حالة غير draft/review/published.

ملاحظات لا توقفه:
- قائل لا يوجد في data/core/persons.json (عدا المرفوع).
- آثار تفسير في الآية لم تُجمع تحت أي معنى.

الاستعمال: python3 -I scripts/core/check_aqwal.py [جذر المستودع]
"""
import glob
import json
import os
import sys

ROOT = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(__file__), '..', '..'))
P = lambda *a: os.path.join(ROOT, *a)


def main():
    order = {}
    with open(P('data', 'core', 'words.tsv'), encoding='utf-8') as f:
        next(f)
        for i, line in enumerate(f):
            order[line.split('\t', 1)[0]] = i
    names = set()
    for p in json.load(open(P('data', 'core', 'persons.json'), encoding='utf-8'))['persons']:
        names.update(p['names'])

    errors, notes, ids, count = [], [], set(), 0
    for path in sorted(glob.glob(P('data', 'aqwal', '*.json'))):
        data = json.load(open(path, encoding='utf-8'))
        s = data['s']
        for a, meanings in data['ayat'].items():
            athar_path = P('sites', 'fasr', 'public', 'data', 'athar', str(s), f'{a}.json')
            tafsir, known = set(), set()
            if os.path.exists(athar_path):
                for sec in json.load(open(athar_path, encoding='utf-8'))['sections']:
                    for it in sec['items']:
                        known.add(it['n'])
                        if sec['k'] == 'tafsir':
                            tafsir.add(it['n'])
            else:
                notes.append(f'{s}:{a}: لا يوجد ملف آثار في فسر، فلم تُفحص أرقام الآثار')
            used = set()
            for m in meanings:
                count += 1
                where = m['id']
                if m['id'] in ids:
                    errors.append(f'{where}: معرّف مكرر')
                ids.add(m['id'])
                if m.get('status') not in ('draft', 'review', 'published'):
                    errors.append(f'{where}: حالة غير معروفة {m.get("status")}')
                w0, w1 = m['words']
                if w0 not in order or w1 not in order:
                    errors.append(f'{where}: كلمة غير موجودة {m["words"]}')
                elif order[w0] > order[w1]:
                    errors.append(f'{where}: البداية بعد النهاية {m["words"]}')
                for q in m['aqwal']:
                    if not q.get('marfu') and q['qail'] not in names:
                        notes.append(f'{where}: القائل «{q["qail"]}» ليس في سجل الأعلام')
                    for n in q['athar']:
                        used.add(n)
                        if known and n not in known:
                            errors.append(f'{where}: الأثر {n} ليس في آثار {s}:{a}')
            left = sorted(tafsir - used)
            if left:
                notes.append(f'{s}:{a}: آثار تفسير لم تُجمع تحت معنى: {left}')

    print(f'{count} معنًى في {len(glob.glob(P("data", "aqwal", "*.json")))} ملف')
    for n in notes:
        print('  ملاحظة:', n)
    for e in errors:
        print('  خطأ:', e)
    sys.exit(1 if errors else 0)


main()
