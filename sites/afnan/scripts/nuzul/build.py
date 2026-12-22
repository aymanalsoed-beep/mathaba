#!/usr/bin/env python3
"""أحوال النزول من «الإتقان» للسيوطي (ج١): الأنواع ٢–٨ و١٠–١٥.

الأنواع: الحضري والسفري، النهاري والليلي، الصيفي والشتائي، الفراشي والنومي، الأرضي والسمائي، أول ما نزل،
آخر ما نزل، ما نزل على لسان بعض الصحابة، ما تكرر نزوله، ما تأخر حكمه عن نزوله، ما نزل مفرقًا وجمعًا،
ما نزل مشيّعًا ومفردًا، ما أُنزل على بعض الأنبياء. (المكي والمدني وأسباب النزول علمان قائمان في أفنان.)
يسوق السيوطي أمثلة كل نوع: «ومنها: ﴿الآية﴾ نزلت …» ثم الروايات. لكل مثال آيته مذكورة بلفظها مدخل nuzul
عنوانه النوع، ونقله كلام السيوطي في المثال بحروفه. ما ذُكر بوصفه لا بلفظه («آية التيمم»، «أول المائدة») لا يُعيَّن.

الاستعمال: python3 scripts/nuzul/build.py  ← يكتب content/nuzul/nuzul.json
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'links'))
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'amthal'))
from quran_match import Quran  # noqa: E402
from build import locate, excerpt  # noqa: E402

LIB = os.path.join(ROOT, 'content', 'library', 'itqan', '1.json')
OUT = os.path.join(ROOT, 'content', 'nuzul')
# (أول صفحة، آخر صفحة، عنوان المدخل)
ANWA = [
    (73, 80, 'من السفري والحضري'),
    (81, 85, 'من النهاري والليلي'),
    (86, 87, 'من الصيفي والشتائي'),
    (88, 89, 'من الفراشي والنومي'),
    (90, 90, 'من الأرضي والسمائي'),
    (91, 100, 'من أول ما نزل'),
    (101, 106, 'من آخر ما نزل'),
    (127, 129, 'مما نزل على لسان بعض الصحابة'),
    (130, 131, 'مما تكرر نزوله'),
    (132, 135, 'مما تأخر حكمه عن نزوله أو نزوله عن حكمه'),
    (136, 137, 'مما نزل مفرقًا أو جمعًا'),
    (138, 141, 'مما نزل مشيّعًا أو مفردًا'),
    (142, 145, 'مما أُنزل على بعض الأنبياء أو لم ينزل على أحد قبله'),
]
AYAH = re.compile(r'﴿([^﴿﴾]{3,600})﴾')
DIAC = re.compile('[\u064b-\u065f\u0670]')
# بداية مثال: «ومنها/منها/ومن أمثلته…» أو سطر يبدأ بآية مذكورة في أوله
ITEM = re.compile(r'^(?:و?منها|ومنه|ومن أمثلته|ومن ذلك)\b')


def lines(p1, p2, lib=LIB):
    for x in json.load(open(lib, encoding='utf-8')):
        if x['p'].isdigit() and p1 <= int(x['p']) <= p2:
            for l in x['t'].split('\n'):
                l = l.strip()
                if l and not l.startswith('## '):
                    yield int(x['p']), l


def extract(anwa, kind, prefix, lib=LIB, vol='1'):
    """أمثلة أنواع من «الإتقان»: كل فقرة تذكر آية بلفظها مدخلٌ عنوانه اسم النوع. يُرجع (المداخل، عدد ما لم يُعيَّن)."""
    q = Quran()
    out, seen, miss = [], {}, 0
    for p1, p2, title in anwa:
        items = []
        for p, l in lines(p1, p2, lib):
            # مثال جديد: «ومنها…» أو فقرة تذكر آية بلفظها؛ وما سواهما تتمة المثال السابق (رواية أخرى فيه)
            m = AYAH.search(l[:300])
            h = locate(q, m.group(1)) if m else None
            if h or ITEM.match(DIAC.sub('', l)):
                items.append({'p': p, 'p2': p, 'text': [l], 'h': h})
            elif items:
                items[-1]['text'].append(l)
                items[-1]['p2'] = p
        for it in items:
            if not it['h']:
                miss += 1
                continue
            s, a, b = it['h']
            text = ' '.join(it['text'])
            eid = f'{prefix}-{s}-{a}'
            seen[eid] = seen.get(eid, 0) + 1
            out.append({
                'id': eid + (f'-{seen[eid]}' if seen[eid] > 1 else ''),
                'kind': kind,
                'title': title,
                'status': 'draft',
                'anchors': [{'s': s, 'a': x, 'role': 'main'} for x in range(a, min(b, a + 10) + 1)],
                'evidence': [{'book': 'itqan', 'loc': f"ج{vol}/ص{it['p']}" + (f"–{it['p2']}" if it['p2'] != it['p'] else ''),
                              'text': excerpt(text), 'verified': False}],
            })
    return out, miss


def main():
    out, miss = extract(ANWA, 'nuzul', 'nuzul')
    os.makedirs(OUT, exist_ok=True)
    with open(os.path.join(OUT, 'nuzul.json'), 'w', encoding='utf-8') as fh:
        json.dump(out, fh, ensure_ascii=False, indent=1)
        fh.write('\n')
    print(f'{len(out)} مثالًا في {len({e["anchors"][0]["s"] for e in out})} سورة؛ أمثلة بلا آية معيَّنة: {miss}')


if __name__ == '__main__':
    main()
