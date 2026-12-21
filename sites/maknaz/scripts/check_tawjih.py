#!/usr/bin/env python3
"""فحص بيانات توجيه القراءات الشاذة (data/tawjih/*.json):
كل موضع له سورة وآية وكلمات موجودة في data/core/words.tsv داخل تلك الآية، ونص توجيه،
ومواقع «items» صحيحة في data/shawadh ومن الآية نفسها.
  python3 -I scripts/check_tawjih.py"""
import json, os, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
keys = {l.split('\t')[0] for l in open(os.path.join(ROOT, '..', '..', 'data', 'core', 'words.tsv'), encoding='utf-8')}
shadh = {}
for f in os.listdir(os.path.join(ROOT, 'data', 'shawadh')):
    if f.endswith('.json'):
        d = json.load(open(os.path.join(ROOT, 'data', 'shawadh', f), encoding='utf-8'))
        shadh[d['surah']] = d['items']
bad = n = 0
src = os.path.join(ROOT, 'data', 'tawjih')
for f in sorted(os.listdir(src)):
    if not f.endswith('.json'): continue
    d = json.load(open(os.path.join(src, f), encoding='utf-8'))
    assert d.get('status') == 'draft' and d['source'].get('url'), f'{f}: status/source'
    for e in d['entries']:
        n += 1
        err = []
        if not e.get('keys'): err.append('no keys')
        for k in e.get('keys', []):
            if k not in keys or not k.startswith(f"{e['s']}:{e['a']}:"): err.append(f'key {k}')
        if not e.get('tawjih', '').startswith('قال أبو الفتح'): err.append('tawjih')
        for i in e.get('items', []):
            it = shadh.get(e['s'], [])
            if i >= len(it) or not all(k.startswith(f"{e['s']}:{e['a']}:") for k in it[i]['keys']): err.append(f'item {i}')
        if err:
            bad += 1
            print(f, e.get('id'), e.get('s'), e.get('a'), '; '.join(err))
print(f'{n} entries, {bad} bad')
sys.exit(1 if bad else 0)
