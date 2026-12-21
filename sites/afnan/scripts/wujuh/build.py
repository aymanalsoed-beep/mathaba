#!/usr/bin/env python3
"""الوجوه والنظائر من «الإتقان» للسيوطي: النوع التاسع والثلاثون (ج٢ ص١٤٤–١٦٥).

يسوق السيوطي «عيونًا» من الألفاظ: «﴿الهدى﴾: يأتي على تسعة عشر وجهًا:» ثم سطرًا لكل وجه:
«[و]بمعنى الثبات: ﴿اهدنا الصراط المستقيم﴾». لكل وجه آيته معيَّنة مدخل wajh عنوانه «اللفظ بمعنى كذا»،
ونقله سطر اللفظ وسطر الوجه بحروفهما. الشاهد القصير الذي يتكرر لفظه في المصحف لا يُعيَّن فيُترك.

الاستعمال: python3 scripts/wujuh/build.py  ← يكتب content/wujuh/wujuh.json
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'links'))
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'amthal'))
from quran_match import Quran  # noqa: E402
from build import locate  # noqa: E402

LIB = os.path.join(ROOT, 'content', 'library', 'itqan', '2.json')
OUT = os.path.join(ROOT, 'content', 'wujuh')
P1, P2 = 145, 165
DIAC = re.compile('[\u064b-\u065f\u0670]')
# سطر اللفظ (يُطابَق بلا حركات): ﴿الهدى﴾: يأتي…/ " السوء ": يأتي… / " الصلاة " تأتي… / " الدعاء " ورد…
WORD = re.compile(r'^[﴿"«]\s*([^"«»﴿﴾:،]{1,30})\s*[﴾"»]?\s*[:،]?\s*(?:يأتي|تأتي|ورد|وردت|على|له|لها|بمعنى|جاء|جاءت)')
SENSE = re.compile(r'^(?:وَ?بِ?مَعْنَى\s+)?([^﴿:]{2,60}?)\s*:\s*﴿')
AYAH = re.compile(r'﴿([^﴿﴾]{3,300})﴾')


def main():
    q = Quran()
    out, seen, miss = [], {}, 0
    word, head, hp, done = None, None, None, False
    for x in json.load(open(LIB, encoding='utf-8')):
        if not (x['p'].isdigit() and P1 <= int(x['p']) <= P2):
            continue
        for l in x['t'].split('\n'):
            l = l.strip()
            if not l or l.startswith('## '):
                continue
            if l == 'فصل' or DIAC.sub('', l) == 'فصل':
                done = True            # بعده «الأفراد» لابن فارس (كل ما في القرآن من كذا فهو كذا إلا…)، وهي من الكليات
            if done:
                break
            m = WORD.match(DIAC.sub('', l))
            if m:
                word, head, hp = m.group(1).strip(), l, x['p']
                continue
            sm = SENSE.match(l)
            if not (word and sm):
                continue
            sense = re.sub(r'^و(?=\S)', '', DIAC.sub('', sm.group(1)).strip())
            sense = re.sub(r'^بمعنى\s+', '', sense)
            hits = [locate(q, a.group(1)) for a in AYAH.finditer(l)]
            hits = [h for h in hits if h]
            if not hits:
                miss += 1
                continue
            s, a, _ = hits[0]
            eid = f'wajh-{s}-{a}'
            seen[eid] = seen.get(eid, 0) + 1
            out.append({
                'id': eid + (f'-{seen[eid]}' if seen[eid] > 1 else ''),
                'kind': 'wajh',
                'title': f'«{DIAC.sub("", word)}» بمعنى {sense}',
                'status': 'draft',
                'anchors': [{'s': s2, 'a': a2, 'role': 'main'} for s2, a2, _ in dict.fromkeys(hits)],
                'evidence': [{'book': 'itqan', 'loc': f"ج2/ص{hp}" + (f"–{x['p']}" if x['p'] != hp else ''), 'text': head + '\n' + l, 'verified': False}],
            })
    os.makedirs(OUT, exist_ok=True)
    with open(os.path.join(OUT, 'wujuh.json'), 'w', encoding='utf-8') as fh:
        json.dump(out, fh, ensure_ascii=False, indent=1)
        fh.write('\n')
    print(f'{len(out)} وجهًا لـ{len({e["title"].split("»")[0] for e in out})} لفظًا؛ شواهد لم تُعيَّن: {miss}')


if __name__ == '__main__':
    main()
