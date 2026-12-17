"""يفحص data/mutashabih/kulliyyat.json: كل موضع آية موجودة، وكل كلمة تشابه معرّف s:a:w موجود
في data/core/words.tsv، ولكل قاعدة موضع مخالف، والحالة مسودة أو مراجعة.
الاستعمال: python3 -I scripts/mutashabih/check_kulliyyat.py"""
import json, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
keys = set()
with open(ROOT / 'data/core/words.tsv', encoding='utf-8') as f:
    next(f)
    for line in f:
        keys.add(line.split('\t', 1)[0])
ayat = {k.rsplit(':', 1)[0] for k in keys}

data = json.loads((ROOT / 'data/mutashabih/kulliyyat.json').read_text(encoding='utf-8'))
errors, ids = [], set()
for r in data['rules']:
    if r['id'] in ids:
        errors.append(f"{r['id']}: معرّف مكرر")
    ids.add(r['id'])
    if r['status'] not in ('draft', 'reviewed'):
        errors.append(f"{r['id']}: حالة غير معروفة {r['status']}")
    if not any(x['role'] == 'main' for x in r['anchors']):
        errors.append(f"{r['id']}: بلا موضع مخالف")
    for x in r['anchors']:
        if f"{x['s']}:{x['a']}" not in ayat:
            errors.append(f"{r['id']}: آية غير موجودة {x['s']}:{x['a']}")
        for w in x['focus']:
            if f"{x['s']}:{x['a']}:{w}" not in keys:
                errors.append(f"{r['id']}: كلمة غير موجودة {x['s']}:{x['a']}:{w}")
print(f"{len(data['rules'])} قاعدة، {sum(len(r['anchors']) for r in data['rules'])} موضعًا، {len(errors)} خطأ")
for e in errors:
    print(e)
sys.exit(1 if errors else 0)
