#!/usr/bin/env python3
"""يفحص ملفات رد الاعتراضات على القراءات المتواترة data/radd/*.json:
المعرّفات موجودة في data/core/words.tsv، ولكل مسألة قراءتها وقرّاؤها وصفحتها وخلاصة الاعتراض والرد،
واعتراض واحد على الأقل ورد واحد على الأقل، ولكل اعتراض ورد قائله ونصه.
  python3 -I scripts/check_radd.py"""
import json, pathlib, sys
here = pathlib.Path(__file__).resolve().parent.parent
tsv = here.parent.parent / 'data' / 'core' / 'words.tsv'
words = {l.split('\t', 1)[0] for l in tsv.read_text(encoding='utf-8').splitlines()[1:]} if tsv.exists() else set()
err = []
for f in sorted((here / 'data' / 'radd').glob('*.json')):
    d = json.loads(f.read_text(encoding='utf-8'))
    if not d.get('id') or not d.get('source', {}).get('title'): err.append(f'{f.name}: لا معرّف أو لا مصدر')
    for n, it in enumerate(d['items'], 1):
        at = f'{f.name}#{n}'
        for k in ('keys', 'text', 'readers', 'page', 'objections', 'replies', 'obj_sum', 'rep_sum'):
            if not it.get(k): err.append(f'{at}: لا {k}')
        for k in it.get('keys', []):
            if words and k not in words: err.append(f'{at}: معرّف غير موجود {k}')
        for x in it.get('objections', []) + it.get('replies', []):
            if not x.get('who') or not x.get('quote'): err.append(f'{at}: نقل بلا قائل أو بلا نص')
print('\n'.join(err) or 'رد الاعتراضات: لا أخطاء')
sys.exit(1 if err else 0)
