#!/usr/bin/env python3
"""يفحص ملفات القراءات الشاذة data/shawadh/*.json:
المعرّفات موجودة في data/core/words.tsv، والصنف shadh أو muwafiq، ولكل قراءة نصها وصفحتها ونقلها،
ولكل شاذة قارئ أو حكاية (anon)، ولكل موافِقة قراء من غير العشرة أو نسبة شاذة إلى أحد العشرة.
  python3 -I scripts/check_shawadh.py"""
import json, pathlib, sys
here = pathlib.Path(__file__).resolve().parent.parent
words = set()
for tsv in (here.parent.parent / 'data' / 'core' / 'words.tsv',):
    if tsv.exists():
        words = {l.split('\t', 1)[0] for l in tsv.read_text(encoding='utf-8').splitlines()[1:]}
err = []
for f in sorted((here / 'data' / 'shawadh').glob('*.json')):
    d = json.loads(f.read_text(encoding='utf-8'))
    for n, it in enumerate(d['items'], 1):
        at = f'{f.name}#{n}'
        if it.get('class') not in ('shadh', 'muwafiq'): err.append(f'{at}: الصنف')
        for k in ('text', 'page', 'quote'):
            if not it.get(k): err.append(f'{at}: لا {k}')
        for k in it['keys']:
            if words and k not in words: err.append(f'{at}: معرّف غير موجود {k}')
            if int(k.split(':')[0]) != d['surah']: err.append(f'{at}: {k} ليس من السورة')
        if it.get('class') == 'shadh' and not (it.get('who') or it.get('anon')): err.append(f'{at}: شاذة بلا قارئ ولا حكاية')
        if it.get('class') == 'muwafiq' and not (it.get('who') or it.get('shadh_who')): err.append(f'{at}: موافِقة بلا قارئ')
        for a in it.get('who', []) + it.get('shadh_who', []):
            if not a.get('p'): err.append(f'{at}: قارئ بلا اسم')
print('\n'.join(err) or 'الشواذ: لا أخطاء')
sys.exit(1 if err else 0)
