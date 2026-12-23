#!/usr/bin/env python3
"""«البهجة المرضية» للضباع (خزانة المعارف 1300231) → ملف شرح مقسوم على أبيات الدرة.
المدخل نص الكتاب بصفحاته المطبوعة: =====الصفحة، § عنوان، ~ شعر ليس من الدرة. عبارة المتن تُعرف بكثافة شكلها، ثم تُحاذى كلماتها كلمات الدرة.
    python3 scripts/shuruh_dabbagh.py النص data/mutun/src/durra_7749.txt data/mutun/src/shuruh/durra_bahja_1300231.txt"""
import difflib, re, sys

HARAKAT = re.compile('[\u064b-\u065f\u0670\u0640]')


def words(s):
    s = re.sub(r'\(¬.*?\)', '', s)
    s = HARAKAT.sub('', re.sub(r'[()«»\[\]؟:.،]', '', s)).replace('ـ … ـ', '').replace('…', ' ')
    return re.sub('[إأآٱ]', 'ا', s).replace('ى', 'ي').split()


def main(src, matn, outp):
    M = []  # (كلمة، رقم البيت)
    for l in open(matn, encoding='utf-8'):
        m = re.match(r'([٠-٩]+) - (.*)', l)
        if m:
            M += [(w, int(m[1])) for w in words(m[2])]
    page, L = None, []
    for l in open(src, encoding='utf-8').read().split('\n'):
        if l.startswith('====='):
            page = int(l[5:])
        elif l.strip():
            L.append([page, l.strip(), None])
    P = []
    for i, (pg, l, _) in enumerate(L):
        letters = len(re.findall('[ء-ي]', l))
        if l[0] not in '§~' and letters and len(re.findall('[\u064b-\u0652]', l)) / letters > .35:
            P += [(w, i) for w in words(l)]
    sm = difflib.SequenceMatcher(None, [w for w, _ in M], [w for w, _ in P], autojunk=False)
    # كل كلمة من عبارات الشرح ← بيتها؛ وما اختلف رسمه يأخذ موضعه بين جاريه
    hit = {}
    for op, a, b, c, d in sm.get_opcodes():
        for k in range(c, d):
            if op != 'insert':
                j = a + (k - c) * (b - a) // (d - c)
                hit.setdefault(P[k][1], []).append((M[j][1], op == 'equal'))
    phr = sorted({i for _, i in P})
    for i in phr:
        h = hit.get(i, [])
        eq = [v for v, e in h if e] or [v for v, _ in h]
        if not eq or sum(e for _, e in h) < len(h) / 3:
            print('ضعيف المطابقة', L[i], h, file=sys.stderr)
        if eq:
            L[i][2] = (min(eq), max(eq))
    seen = {v for i in phr if L[i][2] for v in range(L[i][2][0], L[i][2][1] + 1)}
    print('أبيات بلا عبارة:', sorted({v for _, v in M} - seen), file=sys.stderr)
    out = ['# البهجة المرضية شرح الدرة المضية لعلي محمد الضباع (ت 1380) — خزانة المعارف 1300231، ص5-128، بحروف المطبوع.',
           '# مقسوم على الأبيات بـ scripts/shuruh_dabbagh.py. @p الصفحة، @v مدى الأبيات.']
    segs, cur, pend = [], None, []
    for pg, l, v in L:
        if l[0] == '§':
            pend.append((pg, l[1:]))
            continue
        if v and (cur is None or v[0] > cur[0]):
            cur = [v[0], v[1], pend]
            pend = []
            segs.append(cur)
        elif v:
            cur[1] = max(cur[1], v[1])
        if pend or cur is None:
            pend.append((pg, l))  # كلام بعد عنوان الباب وقبل أول بيته
        else:
            cur[2].append((pg, l.lstrip('~')))
    assert not pend, pend[:2]
    for a, b, body in segs:
        last = body[0][0]
        out += [f'@p {last}', f'@v {a}' + (f'-{b}' if b > a else '')]
        for pg, l in body:
            if pg != last:
                out.append(f'@p {pg}')
                last = pg
            out.append(l)
    open(outp, 'w', encoding='utf-8').write('\n'.join(out) + '\n')
    print(len(segs), 'مقطعًا')


main(*sys.argv[1:])
