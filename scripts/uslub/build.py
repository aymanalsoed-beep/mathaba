#!/usr/bin/env python3
"""فهرس الأساليب من «دراسات لأسلوب القرآن الكريم» لعضيمة.

المصدر: data/uslub/<أداة>.json (منقول من الكتاب يدويًّا، مع رقم الصفحة المطبوعة).
الناتج: data/uslub/words.json يربط كل موضع بمعرّف الكلمة (s:a:w) في data/core/words.tsv:
  { "lan": { "2:24:7": [أرقام الوظائف في roles], ... }, ... }
ويفحص كل إحالة: إن لم تقع الأداة في الآية المذكورة توقف بخطأ، فأخطاء الطبع تُصحَّح في «fix» لا تُسكت.
التشغيل: python3 -I scripts/uslub/build.py
"""
import json, re, sys, unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DIR = ROOT / 'data/uslub'

def norm(t):
    t = unicodedata.normalize('NFD', t).replace('\u0670', 'ا')  # الألف الخنجرية حرف، فـ«الآن» غير «ألّن»
    t = ''.join(c for c in t if not unicodedata.combining(c))
    return t.replace('ٱ', 'ا').replace('ـ', '')

def refs(spec):
    out = []
    for part in spec.split(';'):
        s, aa = part.split(':')
        out += [f'{s}:{a}' for a in aa.split(',')]
    return out

ayat = {}
for ln in (ROOT / 'data/core/words.tsv').read_text(encoding='utf8').splitlines()[1:]:
    k, _, _, t = ln.split('\t')
    s, a, _ = k.split(':')
    ayat.setdefault(f'{s}:{a}', []).append((k, norm(t)))

out, errs = {}, []
for f in sorted(DIR.glob('*.json')):
    if f.name == 'words.json':
        continue
    d = json.loads(f.read_text(encoding='utf8'))
    forms, split = set(d['forms']), d.get('split')
    def keys(ref):
        ws = ayat.get(ref, [])
        ks = [k for k, t in ws if t in forms]
        if split:
            ks += [k for (k, t), (_, n) in zip(ws, ws[1:]) if t == split[0] and n == split[1]]
        return ks
    m = out.setdefault(d['id'], {})
    for i, r in enumerate(d['roles']):
        for ref in refs(r['refs']):
            ks = keys(ref)
            if not ks:
                errs.append(f"{f.name}: «{d['tool']}» ليست في {ref} ({r['name']})")
            for k in ks:
                m.setdefault(k, []).append(i)
    for ref in d.get('notes', {}):
        for k in keys(ref):
            m.setdefault(k, [])
        if not keys(ref):
            errs.append(f"{f.name}: تعليق على {ref} ولا «{d['tool']}» فيها")
    # المفصولة («كل ما») لا تُحصى هنا: قد تكون «كل» مضافة إلى «ما» الموصولة
    allk = {k for ws in ayat.values() for k, t in ws if t in forms}
    miss = sorted({':'.join(k.split(':')[:2]) for k in allk - set(m)}, key=lambda x: tuple(map(int, x.split(':'))))
    print(f"{d['tool']}: {len(allk)} موضعًا في المصحف، في قوائم الكتاب {len(allk & set(m))}" + (f"، لم يذكرها: {' '.join(miss)}" if miss else ''))

if errs:
    print('\n'.join(errs), file=sys.stderr)
    sys.exit(1)
(DIR / 'words.json').write_text(json.dumps(out, ensure_ascii=False, separators=(',', ':')) + '\n', encoding='utf8')
