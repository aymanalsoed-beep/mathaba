#!/usr/bin/env python3
"""يعيّن لكل ترجمة في data/ghaya/ghaya.json صفحتها في طبعة دار اللؤلؤة (ت أبي إبراهيم عمرو بن عبد الله): الحقل q «ج/ص».

المدخل: مجلد التفريغ الضوئي ocr-v1..v4.json (pages[i] = الصفحة المطبوعة i+1)، ويُستعمل لتحديد الموضع لا للنص.
الطبعتان على ترتيب واحد، فتُحاذى التراجم بالصفحات محاذاة مرتبة: كل ترجمة إلى الصفحة الأشبه بأولها، ولا يرجع الترتيب.
الاستعمال: python3 -I scripts/alam/ghaya_lulua.py مجلد-التفريغ
"""
import json, math, os, re, sys
from collections import Counter

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
F = os.path.join(ROOT, 'data', 'ghaya', 'ghaya.json')


def words(s):
    s = re.sub(r'\[\^\d+\]|[ً-ٰٟـ]', '', s).translate(str.maketrans('أإآىةؤئ', 'ااايهوي'))
    return [w for w in re.findall('[ء-ي]+', s) if len(w) > 2]


def grams(ws):
    return set(ws) | set(zip(ws, ws[1:]))


def main(folder):
    d = json.load(open(F, encoding='utf-8'))
    pages = []
    for v in (1, 2, 3, 4):
        for i, t in enumerate(json.load(open(os.path.join(folder, f'ocr-v{v}.json'), encoding='utf-8'))['pages'], 1):
            pages.append(((v, i), grams(words(t))))
    df = Counter(g for _, s in pages for g in s)
    N = len(pages)
    inv = {}
    for j, (_, s) in enumerate(pages):
        for g in s: inv.setdefault(g, []).append(j)
    T = [x for x in d['items'] if x['k'] == 't']
    # الدرجة: مجموع أوزان ما اشترك من ألفاظ أول الترجمة مع الصفحة
    best = [0.0] * N; back = []
    for x in T:
        sc = [0.0] * N
        ws = words(x['t'][:260])[:32]
        for g in grams(ws):
            if g in inv and len(inv[g]) < 400:
                w = math.log(N / df[g]) * (2 if isinstance(g, tuple) else 1)
                for j in inv[g]: sc[j] += w
        top = max(sc) or 1
        nb, bk, m, mj = [0.0] * N, [0] * N, -1.0, 0
        for j in range(N):
            if best[j] > m: m, mj = best[j], j
            nb[j] = m + sc[j] / top; bk[j] = mj
        back.append((bk, sc, top)); best = nb
    j = max(range(N), key=lambda k: best[k])
    weak = []
    for x, (bk, sc, top) in zip(reversed(T), reversed(back)):
        q = sc[j] / top
        if q >= 0.6: x['q'] = '%d/%d' % pages[j][0]
        else: x.pop('q', None); weak.append(x['i'])
        j = bk[j]
    lines = json.dumps({k: v for k, v in d.items() if k != 'items'}, ensure_ascii=False)[:-1]
    with open(F, 'w', encoding='utf-8') as f:
        f.write(lines + ',\n"items": [\n' + ',\n'.join(json.dumps(y, ensure_ascii=False, separators=(',', ':')) for y in d['items']) + '\n]}\n')
    print('عُيّن', sum('q' in x for x in T), 'من', len(T), '| بلا موضع:', len(weak), weak[:40])


if __name__ == '__main__':
    main(sys.argv[1])
