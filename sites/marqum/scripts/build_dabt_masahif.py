#!/usr/bin/env python3
"""يبني web/data/dabt_masahif.json لصفحة علامات الضبط (web/dabt.html) ولوحة الكلمة.

المصدر data/dabt_masahif.json: المسائل، ومجموعات المصاحف في كل مسألة ووصف ما يُرى فيها، وأرقام كلمات الأمثلة،
وشرط كل مسألة (test: رقم الرواية ← تعبير نمطي يُطابق نص الكلمة في مصحفها، ويلزم أن تتحقق الشروط كلها).
ومنه ومن نصوص الروايات في web/data/v2 يُخرج نص كل مثال في المصاحف السبعة، وعدد كلمات المسألة، وأول مواضعها.
يفشل إن لم تستوعب المجموعات المصاحف السبعة، أو لم يوجد مثال، أو غاب اسم التوجيه من dabt_hasanin.json.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WEB = ROOT / 'web' / 'data'
RW = ['1', '6', '2', '5', '3', '4', '7']
PLACES = 12


def words():
    for p in range(1, 605):
        for line in json.loads((WEB / 'v2' / f'{p}.json').read_text())['l']:
            for w in line.get('k', []):
                if 'i' not in w or w.get('bas'):
                    continue
                t = w.get('t') or {}
                # 0 في t: الكلمة ليست في مصحف الرواية. وغياب المفتاح: نصها كنص حفص
                yield w, p, {r: (t[r] or '') if r in t else (w.get('h') or '') for r in RW}


def main():
    src = json.loads((ROOT / 'data' / 'dabt_masahif.json').read_text())
    hsn = {x['name'] for x in json.loads((WEB / 'dabt_hasanin.json').read_text())['items']}
    W = list(words())
    by = {w['i']: (w, p, t) for w, p, t in W}
    for it in src['items']:
        rws = sorted(str(r) for g in it['groups'] for r in g['rw'])
        if rws != sorted(RW):
            sys.exit(f"{it['id']}: المجموعات لا تستوعب المصاحف السبعة: {rws}")
        for n in it.get('hsn', []):
            if n not in hsn:
                sys.exit(f"{it['id']}: لا توجيه بهذا الاسم: {n}")
        for ex in it['ex']:
            w, p, _ = by[ex['w'][0]]
            ids = ex.pop('w')
            ex.update(s=w['s'], a=w['a'][5], p=p, i=w['i'],
                      t={r: ' '.join(by[i][2][r] for i in ids if by[i][2][r]) for r in RW})
        test = {r: re.compile(x) for r, x in it['test'].items()}
        hits = [(w, p) for w, p, t in W if all(x.search(t[r]) for r, x in test.items())]
        if not hits:
            sys.exit(f"{it['id']}: لا كلمة تحقق الشرط")
        it['n'] = len(hits)
        it['places'] = [[w['s'], w['a'][5], p, w['i'], w.get('h') or ''] for w, p in hits[:PLACES]]
        print(f"{it['id']:16}{it['n']:7}")
    out = WEB / 'dabt_masahif.json'
    out.write_text(json.dumps(src, ensure_ascii=False, separators=(',', ':')))
    print(out, out.stat().st_size)


if __name__ == '__main__':
    main()
