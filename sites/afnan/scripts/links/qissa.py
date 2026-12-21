#!/usr/bin/env python3
"""«القصة الواحدة»: مواضع الحدث الواحد من القصة في سور القرآن، من «موسوعة التفسير الموضوعي» (src/data/mawdui.json).

في موضوعات القصص (الأنبياء والأقوام والأعلام) يعقد كتّاب الموسوعة لكل حدث من القصة فقرة
(«موسى عليه السلام والسحرة»، «ثالثًا: سجود الملائكة لآدم»…) ويسوقون آياته من سورها.
فكل فقرة سرد آياتها في سورتين فأكثر مدخل link من نوع qissa، ومواضعه آيات الفقرة مجموعة متصلة.
تُترك فقرات التعريف والصفات والدروس، فليست حدثًا من القصة. ويُعتد بآيات الفقرة نفسها لا بما في النقول.

الاستعمال: python3 scripts/links/qissa.py  ← يكتب content/links/qissa.json
"""
import json
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
D = json.load(open(os.path.join(ROOT, 'src/data/mawdui.json'), encoding='utf-8'))
# موضوعات القصص: الأنبياء، والأقوام والأعلام الذين قُصّت أخبارهم
STORY = {225, 230, 366, 387, 512, 394, 440, 454, 473, 481, 496, 493, 332, 566, 382, 408, 559, 558}
SKIP = re.compile(r'التعريف|اسمه|نسب|لغة|مكانت|صفات|صفته|الدروس|ذكر .* في القرآن|زمان|فضائل|عمر |أخلاق|منزلت|المستفاد|فوائد|عبر|آفاق|الآيات التي|اقتران|أصحاب الأموال')
GAP = 3       # آيتان بينهما أقل من هذا في سورة واحدة مقطع واحد
MAX_PLACES = 14


def spans(refs):
    """آيات الفقرة مقاطع متصلة: [(سورة، من، إلى)] على ترتيب المصحف."""
    out = []
    for s, a, b in sorted(refs):
        if out and out[-1][0] == s and a <= out[-1][2] + GAP:
            out[-1] = (s, out[-1][1], max(out[-1][2], b))
        else:
            out.append((s, a, b))
    return out


def main():
    out = []
    for t in D['topics']:
        if t['id'] not in STORY:
            continue
        name = re.sub(r'\s*عليه(ا)? السلام$', '', t['title'])
        for i, (lvl, head) in enumerate(t['secs']):
            if SKIP.search(head):
                continue
            refs = {(s, a, b) for s, a, b, core, sec in t['refs'] if sec == i and core}
            sp = spans(refs)
            if len({s for s, _, _ in sp}) < 2 or len(sp) > MAX_PLACES:
                continue
            title = re.sub(r'^(أولًا|ثانيًا|ثالثًا|رابعًا|خامسًا|سادسًا|سابعًا|ثامنًا|تاسعًا|عاشرًا):\s*|:$', '', head).strip()
            out.append({
                'id': f"qissa-{t['id']}-{i}",
                'kind': 'link',
                'link_kind': 'qissa',
                'title': f'{name}: {title}' if name not in title else title,
                'status': 'draft',
                'anchors': [{'s': s, 'a': a, **({'to': b} if b != a else {}), 'role': 'member'} for s, a, b in sp],
                'evidence': [{'book': 'mawdui', 'loc': f"{t['title']} › {head.rstrip(':')}",
                              'note': f"{D['source']['url']}/research/{t['id']}"}],
            })
    with open(os.path.join(ROOT, 'content/links/qissa.json'), 'w', encoding='utf-8') as f:
        json.dump(out, f, ensure_ascii=False, indent=1)
        f.write('\n')
    print(len(out), 'حدثًا،', sum(len(e['anchors']) for e in out), 'موضعًا')


if __name__ == '__main__':
    main()
