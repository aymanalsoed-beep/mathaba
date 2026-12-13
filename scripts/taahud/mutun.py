#!/usr/bin/env python3
"""تعاهد: متون الحفظ في ملفات صغيرة (العنوان والناظم والأبواب والأبيات فقط) تحت dist/تعاهد/mutun/.

المصادر: متون مرقوم في المستودع (sites/marqum/web/data/mutun/)، ومتون مكنز كما بناها scripts/sections/build.py
من قاعدته (dist/مكنز/data/mutun/). يُشغَّل بعد بناء الأقسام؛ وإن لم يُبنَ مكنز اكتُفي بمتون مرقوم.

index.json: [{k, t, a, sci, n}]   و  {k}.json: {k, t, a, sec: [[عنوان، من، إلى]], v: [[رقم، صدر، عجز]]}
"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DIST = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / 'dist'
OUT = DIST / 'تعاهد' / 'mutun'
SCI = {'tajwid': 'التجويد', 'qiraat': 'القراءات', 'رسم': 'الرسم', 'ضبط': 'الضبط', 'عدّ': 'عدّ الآي', 'عد': 'عدّ الآي'}


def dump(path, obj):
    path.write_text(json.dumps(obj, ensure_ascii=False, separators=(',', ':')), 'utf-8')


def maknaz():
    src = DIST / 'مكنز' / 'data' / 'mutun'
    if not (src / 'index.json').exists():
        print('تعاهد: لم يُبنَ مكنز، فلا متون منه', flush=True)
        return
    for m in json.loads((src / 'index.json').read_text('utf-8')):
        d = json.loads((src / f"{m['id']}.json").read_text('utf-8'))
        v = [[x['n'], x.get('s') or '', x.get('a') or ''] for x in d.get('verses', [])]
        if not v:
            continue
        sec = [[s['t'], s['f'], s['to']] for s in d.get('sections', []) if not s.get('p')]
        yield {'k': f"mk{m['id']}", 't': m.get('short') or m['title'], 'full': m['title'], 'a': m.get('author') or '',
               'sci': SCI.get(m.get('science'), m.get('science') or ''), 'sec': sec, 'v': v}


def marqum():
    src = ROOT / 'sites' / 'marqum' / 'web' / 'data' / 'mutun'
    for m in json.loads((src / 'index.json').read_text('utf-8')):
        d = json.loads((src / f"{m['id']}.json").read_text('utf-8'))
        v, sec = [], []
        for s in d.get('secs', []):
            vs = [[x[0], x[1], x[2] if len(x) > 2 else ''] for x in s.get('v', [])]
            if vs:
                sec.append([s.get('t', ''), vs[0][0], vs[-1][0]])
                v += vs
        if v:
            yield {'k': f"mq-{m['id']}", 't': m['title'], 'full': m['title'], 'a': m.get('nazim', ''),
                   'sci': SCI.get(m.get('fann'), m.get('fann', '')), 'sec': sec, 'v': v}


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    idx = []
    for m in [*maknaz(), *marqum()]:
        dump(OUT / f"{m['k']}.json", m)
        idx.append({'k': m['k'], 't': m['t'], 'full': m['full'], 'a': m['a'], 'sci': m['sci'], 'n': len(m['v']),
                    'last': m['v'][-1][0]})
    dump(OUT / 'index.json', idx)
    print(f'تعاهد: {len(idx)} متنًا', flush=True)


main()
