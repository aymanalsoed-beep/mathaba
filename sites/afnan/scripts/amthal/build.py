#!/usr/bin/env python3
"""أمثال القرآن من «الأمثال في القرآن» لابن القيم (content/library/ibnqayyim-amthal/).

الكتاب فصول، يبدأ كل مثل بـ«فصل: ومنها قوله تعالى: (نص الآية)» ثم شرحه، وقد يتبعه «فصل» يكمل شرح المثل نفسه
بلا آية جديدة فيُضم إليه. لكل مثل مدخل mathal: مواضعه الآيات التي ساقها (تُعيَّن بمطابقة أول لفظها وآخره)،
والنقل أول شرح ابن القيم بحروفه إلى نهاية جملة، والكلام كاملًا في قارئ الكتاب.

الاستعمال: python3 scripts/amthal/build.py  ← يكتب content/amthal/amthal.json
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'links'))
from quran_match import Quran, skel  # noqa: E402

LIB = os.path.join(ROOT, 'content', 'library', 'ibnqayyim-amthal')
OUT = os.path.join(ROOT, 'content', 'amthal')
FIRST_PAGE, LAST_PAGE = 9, 58          # متن الكتاب (قبله المقدمة وصور المخطوط، وبعده المراجع)
MAX_QUOTE = 900
AYAH = re.compile(r'\(([^()]{6,1200})\)')
FASL = re.compile(r'(?:## )?فصل\s*:?\s*')


def stream():
    """نص المتن متصلًا، وبداية كل صفحة فيه."""
    text, marks = '', []
    for x in json.load(open(os.path.join(LIB, '1.json'), encoding='utf-8')):
        p = int(x['p'])
        if FIRST_PAGE <= p <= LAST_PAGE:
            marks.append((len(text), p))
            t = re.sub(r'^## (?!فصل)[^\n]{0,80}\n', '', x['t']).replace('## ', '')   # عناوين المحقق
            t = re.sub(r'\s*\([٠-٩]+»', ') ', t)               # قوس الآية مطبوع خطأً «(٣٠٢»»
            t = re.sub(r'\s*\([٠-٩]+\)\s*', ' ', t)          # أرقام الحواشي
            text += t.replace('\n', ' ') + ' '
    return text, marks


def page_at(marks, i):
    return max(p for o, p in marks if o <= i)


def rasm(k):
    """كلمات تُكتب في المصحف بالواو: الحيوة، الصلوة، الزكوة."""
    return re.sub(r'(حي|صل|زك|نج|مشك)ه', r'\1وه', k)


def locate(q, quote):
    """أول آية وآخر آية في المنقول: تُطابَق الكلمات الأولى ثم الأخيرة (قد يُصحَّف وسطه في الطبعة)."""
    quote = re.split(r'-?\s*إلى قوله\s*-?', quote)
    head, tail = quote[0].split(), quote[-1].split()
    start, many = None, None
    if head and head[0].startswith('و'):
        head = [head[0][1:]] + head[1:]
    for off in range(0, 6):                       # أول كلمات تطابق المصحف (قد يُصحَّف أول المنقول)
        for n in (5, 4, 3):
            k = rasm(skel(' '.join(head[off:off + n])))
            if len(k) < (9 if n < len(head) else 6):
                continue
            hits = [m.start() for m in re.finditer(re.escape(k), q.text)]
            if len(hits) == 1:
                start = hits[0]
                # وُجد بعد كلمات مصحَّفة في أوله: يُرجع إليها إن كانت قبله في المصحف
                k0 = rasm(skel(' '.join(head[:off])))
                if k0 and q.text[start - len(k0):start] == k0:
                    start -= len(k0)
                break
            if hits and many is None:
                many = hits
        if start is not None:
            break
    if start is None and many:
        # اللفظ في أكثر من موضع: يُختار الموضع الذي يليه آخر المنقول عن قرب
        tk = rasm(skel(' '.join(tail[-4:])))
        near = [h for h in many if 0 <= q.text.find(tk, h) - h < 1500]
        start = near[0] if len(near) == 1 else None
    if start is None:
        return None
    end = start + len(skel(' '.join(head[:3])))
    for n in range(min(6, len(tail)), 1, -1):
        k = rasm(skel(' '.join(tail[-n:])))
        if len(k) < 8:
            continue
        i = q.text.find(k, start)
        if 0 <= i - start < 4000:
            end = i + len(k) - 1
            break
    a, b = q.where(start), q.where(end)
    s = a.split(':')[0]
    if b.split(':')[0] != s:
        b = a
    return int(s), int(a.split(':')[1]), int(b.split(':')[1])


def excerpt(t):
    t = t.strip()
    if len(t) <= MAX_QUOTE:
        return t
    cut = max(t.rfind(c, 0, MAX_QUOTE) for c in '.؛')
    return t[:cut + 1] if cut > MAX_QUOTE // 2 else t[:MAX_QUOTE] + '…'


def main():
    q = Quran()
    text, marks = stream()
    start = text.index('كقوله تعالى في حق المنافقين')
    cuts = [start] + [m.start() for m in FASL.finditer(text, start)] + [len(text)]
    items = []
    for i, j in zip(cuts, cuts[1:]):
        sec = text[i:j]
        body = FASL.sub('', sec[:12], count=1) + sec[12:]
        m = AYAH.search(body[:1500])
        m = m if m and m.start() < 160 else None
        hit = locate(q, m.group(1)) if m and 'تعالى' in body[:m.start() + 1] else None
        if hit is None and items:
            items[-1]['p2'] = page_at(marks, j - 1)       # فصل يكمل شرح المثل السابق
            for m2 in AYAH.finditer(body):                # وما ساقه فيه من آيات المثل
                if 'تعالى' in body[max(0, m2.start() - 40):m2.start()] and len(m2.group(1)) > 30:
                    h2 = locate(q, m2.group(1))
                    if h2 and h2[0] == items[-1]['s'] and h2[2] - h2[1] <= 5:
                        items[-1]['more'].update(range(h2[1], h2[2] + 1))
            continue
        if hit is None:
            print('  ؟ فصل بلا آية:', body[:60], file=sys.stderr)
            continue
        s, a, b = hit
        if b - a > 15:
            b = a
        items.append({'s': s, 'a': a, 'b': b, 'q': m.group(1), 'p': page_at(marks, i), 'p2': page_at(marks, j - 1),
                      'text': excerpt(body), 'more': set()})
    out, seen = [], {}
    for it in items:
        eid = f"mathal-{it['s']}-{it['a']}"
        seen[eid] = seen.get(eid, 0) + 1
        title = re.split(r'-?\s*إلى قوله', it['q'])[0].split()
        out.append({
            'id': eid + (f'-{seen[eid]}' if seen[eid] > 1 else ''),
            'kind': 'mathal',
            'title': '﴿' + ' '.join(title[:12]) + ('…' if len(title) > 12 else '') + '﴾',
            'status': 'draft',
            'anchors': [{'s': it['s'], 'a': a, 'role': 'main'}
                        for a in sorted(set(range(it['a'], it['b'] + 1)) | it['more'])],
            'evidence': [{'book': 'ibnqayyim-amthal',
                          'loc': f"ص{it['p']}" + (f"–{it['p2']}" if it['p2'] != it['p'] else ''),
                          'text': it['text'], 'verified': False}],
        })
    os.makedirs(OUT, exist_ok=True)
    with open(os.path.join(OUT, 'amthal.json'), 'w', encoding='utf-8') as fh:
        json.dump(out, fh, ensure_ascii=False, indent=1)
        fh.write('\n')
    print(f'{len(out)} مثلًا في {len({e["anchors"][0]["s"] for e in out})} سورة')


if __name__ == '__main__':
    main()
