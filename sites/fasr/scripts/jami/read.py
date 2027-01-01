#!/usr/bin/env python3
"""يجمع كلام الكتب الأربعة على آيات من سورة، تمهيدًا لكتابة src/<السورة>.txt.

python3 -I sites/fasr/scripts/jami/read.py <السورة> <من> <إلى> [مجلد]
كل آية: كلماتها مرقمة، ثم الجدول [J] والدرويش [D] والدعاس [S] والتفصيل [T]، بلا تشكيل ولا حواشي المراجع المجردة.
وبعض إعراب الدعاس محفوظ في خانة lugha فيُعرض قبل إعرابه.
وإن ذُكر مجلد قُسم الناتج فيه ملفات لا يزيد أحدها على 28 ألف بايت.
"""
import json
import os
import re
import sys

R = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', '..')
C = os.path.join(R, 'sites', 'fasr', 'content')


def plain(t):
    return re.sub(r'\s*\n\s*', ' / ', re.sub(r'[\u064b-\u065f\u0670\u0640]|\*\*', '', t))


s, lo, hi = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
words = {}
for line in open(os.path.join(R, 'data', 'core', 'words.tsv'), encoding='utf-8'):
    c = line.rstrip('\n').split('\t')
    p = c[0].split(':')
    if p[0] == s:
        words.setdefault(int(p[1]), []).append(p[2] + plain(c[3]).replace('ٱ', 'ا'))
tafseel = {int(y['id'].split(':')[1]): y.get('tafseel') for y in json.load(open(os.path.join(C, 'irab', f'{s}.json'), encoding='utf-8'))['ayat']}
groups = {d: json.load(open(os.path.join(C, d, f'{s}.json'), encoding='utf-8'))['g'] for d in ('jadwal', 'darwish', 'daas')}
out = []
for a in range(lo, hi + 1):
    out.append(f'\n### {a}: ' + ' '.join(words[a]))
    for d, k in (('jadwal', 'J'), ('darwish', 'D'), ('daas', 'S')):
        for g in groups[d]:
            if g['a'][0] == a or (a == lo and g['a'][0] < a <= g['a'][1]):
                out.append(f"[{k} {g['a'][0]}-{g['a'][1]}] " + ' ؛ '.join(plain((x[0] or '') + ': ' + x[1]) for x in ((g.get('lugha') or []) if d == 'daas' else []) + (g.get('irab') or [])))
    t = tafseel.get(a)
    if t:
        x = re.sub(r'\[[٠-٩]+\]', '', plain(t['text']).split(': ', 1)[-1])
        out.append('[T] ' + re.sub(r'جار ومجرور[،.]?( ?و?الجا[رز]:? )?|: / | / ※', ' ', x))
        for f in t.get('footnotes', []):
            x = plain(f['text'])
            if len(x) > 60 and re.search(r'قال|قلت|ذكر|ذهب|قرأ|كذا|والصواب|تعقب|رد|أجاز|جوز', x):
                out.append('  ^' + x)
if len(sys.argv) < 5:
    print('\n'.join(out))
    sys.exit()
parts = ['']
for line in out:
    if parts[-1] and len((parts[-1] + line).encode()) > 28000:
        parts.append('')
    parts[-1] += line + '\n'
os.makedirs(sys.argv[4], exist_ok=True)
for i, x in enumerate(parts):
    open(os.path.join(sys.argv[4], f'{s}_{i:02}.t'), 'w', encoding='utf-8').write(x)
print(len(parts), 'ملفًا،', sum(len(x) for x in parts), 'حرفًا')
