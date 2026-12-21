#!/usr/bin/env python3
"""أقسام القرآن من «التبيان في أقسام القرآن» لابن القيم (content/library/ibnqayyim-aqsam/).

يسوق ابن القيم أقسام القرآن قسمًا قسمًا: «ومن ذلك قوله تعالى ﴿والشمس وضحاها…﴾» أو «وأما سورة ﴿…﴾»،
ثم يتكلم في المقسم به والمقسم عليه وسرّ التناسب بينهما. لكل قسم مدخل qasam: مواضعه آيات القسم التي ساقها
(تُعيَّن بمطابقة أول لفظها وآخره)، والنقل أول كلامه بحروفه إلى نهاية جملة، وبقيته في قارئ الكتاب.

الاستعمال: python3 scripts/aqsam/build.py  ← يكتب content/aqsam/aqsam.json
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'links'))
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'amthal'))
from quran_match import Quran  # noqa: E402
from build import locate, excerpt  # noqa: E402  (scripts/amthal/build.py)

LIB = os.path.join(ROOT, 'content', 'library', 'ibnqayyim-aqsam')
OUT = os.path.join(ROOT, 'content', 'aqsam')
AYAH = re.compile(r'﴿([^﴿﴾]{2,600})﴾')
# بداية الكلام على قسم: «ومن ذلك قوله/إقسامه/قسمه … ﴿» أو «وأما سورة ﴿»
START = re.compile(r'(?:ومن ذلك|وأما سورة)(?!\s*﴿سَأَلَ)(?=[^﴿.]{0,45}﴿|\s+اقسامه بالعصر)')
# في الكتاب أرقام صفحات المطبوع ملصقة بالكلام: «السورة 84على»
PAGE_NO = re.compile(r'\s?\d{1,3}(?=[\u0621-\u064a﴿])')


def stream():
    text, marks = '', []
    for x in json.load(open(os.path.join(LIB, '1.json'), encoding='utf-8')):
        marks.append((len(text), int(x['p'])))
        t = re.sub(r'^## [^\n]{0,80}\n', '', x['t']).replace('## ', '')
        text += PAGE_NO.sub(' ', t.replace('\n', ' ')) + ' '
    return text, marks


def page_at(marks, i):
    return max(p for o, p in marks if o <= i)


def main():
    q = Quran()
    text, marks = stream()
    cuts = [m.start() for m in START.finditer(text)]
    # الفصول في خلق الإنسان (ومن ذلك الأذنان…) ليست أقسامًا: يُقطع عندها كلام القسم السابق
    stops = sorted(cuts + [m.start() for m in re.finditer(r'فصل\s+ونحن نذكر فصلًا مختصرًا|ومن ذلك الأذنان', text)] + [len(text)])
    out, seen, miss = [], {}, []
    for i in cuts:
        j = next(s for s in stops if s > i)
        sec = text[i:j]
        anchors, quotes = [], []
        if 'اقسامه بالعصر' in sec[:40]:
            anchors = [(103, 1), (103, 2)]
            quotes = ['والعصر']
        tried = bool(anchors)
        for m in AYAH.finditer(sec[:400]):
            # الآيات المسوقة في صدر الكلام: الأولى، وما عُطف عليها بـ«وقوله»
            if tried and not re.search(r'وقوله\s*$', sec[:m.start()]):
                break
            tried = True
            h = locate(q, m.group(1))
            if not h and m.group(1).startswith('حم وَالْكِتَابِ الْمُبِينِ'):
                # اللفظ نفسه أول الزخرف والدخان
                anchors += [(43, 1), (43, 2), (44, 1), (44, 2)]
                quotes.append(m.group(1))
            if h:
                anchors += [(h[0], a) for a in range(h[1], h[2] + 1)]
                quotes.append(m.group(1))
        if not anchors:
            miss.append((page_at(marks, i), sec[:60]))
            continue
        s, a = anchors[0]
        eid = f'qasam-{s}-{a}'
        seen[eid] = seen.get(eid, 0) + 1
        p, p2 = page_at(marks, i), page_at(marks, j - 1)
        t = quotes[0].split()
        out.append({
            'id': eid + (f'-{seen[eid]}' if seen[eid] > 1 else ''),
            'kind': 'qasam',
            'title': '﴿' + ' '.join(t[:10]) + ('…' if len(t) > 10 else '') + '﴾',
            'status': 'draft',
            'anchors': [{'s': s2, 'a': a2, 'role': 'main'} for s2, a2 in dict.fromkeys(anchors)],
            'evidence': [{'book': 'ibnqayyim-aqsam', 'loc': f'ص{p}' + (f'–{p2}' if p2 != p else ''),
                          'text': excerpt(sec), 'verified': False}],
        })
    os.makedirs(OUT, exist_ok=True)
    with open(os.path.join(OUT, 'aqsam.json'), 'w', encoding='utf-8') as fh:
        json.dump(out, fh, ensure_ascii=False, indent=1)
        fh.write('\n')
    print(f'{len(out)} قسمًا في {len({e["anchors"][0]["s"] for e in out})} سورة')
    for p, t in miss:
        print('  ؟ ص', p, t, file=sys.stderr)


if __name__ == '__main__':
    main()
