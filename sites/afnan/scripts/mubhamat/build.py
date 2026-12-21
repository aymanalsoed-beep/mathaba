#!/usr/bin/env python3
"""مبهمات القرآن من «مفحمات الأقران» للسيوطي (content/library/mufhimat/).

الكتاب مرتب على السور، وكل مسألة سطر يبدأ بلفظ الآية بين قوسين، وقد يليه رقمها، ثم «:» وبيان المبهم
(من هو، أو ما هو) معزوًّا إلى من أخرجه، وتليه أسطر «وقيل/وأخرج…» إلى المسألة التالية.
لكل مسألة مدخل mubham: موضعه الآية (تُعيَّن بمطابقة لفظها في سورتها، أو برقمها)، والنقل نص السيوطي بحروفه.

الاستعمال: python3 scripts/mubhamat/build.py  ← يكتب content/mubhamat/NNN.json
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'links'))
from quran_match import Quran, skel  # noqa: E402

LIB = os.path.join(ROOT, 'content', 'library', 'mufhimat')
OUT = os.path.join(ROOT, 'content', 'mubhamat')
QJ = json.load(open(os.path.join(ROOT, 'src/data/quran.json'), encoding='utf-8'))
NAMES = {s['n']: s['name'] for s in QJ['surahs']}
WEST = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
# بداية مسألة: [سورة …] [قوله:] (لفظ الآية) [رقمها] :
ITEM = re.compile(r'^(?:## )?(?:سورة\s+(\S+(?:\s\S+)?)\s+)?(?:قوله(?: تعالى)?:?\s*)?\(([^()]{2,200})\)\s*(?:["“”]?\s*([٠-٩0-9]{1,3})\s*["“”]?\s*:?|:)')
SURAH = re.compile(r'^(?:## )?سورة\s+(.+?)\s*$')


def surah_no(name):
    k = skel(re.sub(r'^سورة\s+', '', name))
    for n, nm in NAMES.items():
        if skel(nm) == k or skel('ال' + nm) == k:
            return n
    return None


def lines():
    for x in json.load(open(os.path.join(LIB, '1.json'), encoding='utf-8')):
        for l in x['t'].split('\n'):
            if l.strip():
                yield x['p'], l.strip()


def main():
    q = Quran()
    cur, pos, items = 1, 0, []
    started = False
    for p, l in lines():
        m = SURAH.match(l)
        if m and not ITEM.match(l):
            n = surah_no(m.group(1))
            if n:
                started = True
                if n >= cur:
                    cur, pos = n, q.pos(f'{n}:1')
            continue
        m = ITEM.match(l)
        if m and started:
            if m.group(1):
                n = surah_no(m.group(1))
                if n and n >= cur:
                    cur, pos = n, q.pos(f'{n}:1')
            items.append({'s': cur, 'p': p, 'p2': p, 'q': m.group(2), 'n': m.group(3), 'text': [l], 'pos': pos})
            continue
        if items and started:
            items[-1]['text'].append(l)
            items[-1]['p2'] = p
    out, miss = {}, []
    for it in items:
        s = it['s']
        base = q.pos(f'{s}:1')
        allc = q.candidates(it['q'], min_len=4)
        cands = [(h, f) for h, f in allc if f[0][0].split(':')[0] == str(s)]
        if not cands and it['n']:
            # لفظ الآية في غير السورة الحالية برقمها نفسه: يعود المؤلف أحيانًا إلى سورة قبلها
            n = int(it['n'].translate(WEST))
            same = [(h, f) for h, f in allc if int(f[0][0].split(':')[1]) <= n <= int(f[-1][1].split(':')[1])]
            if len(same) == 1:
                cands = same
                s = int(same[0][1][0][0].split(':')[0])
        if not cands:
            # سورة لم يُكتب عنوانها في الكتاب: أقرب موضع بعد المسألة السابقة في السور الثلاث التالية
            nxt = [(h, f) for h, f in allc if h >= it['pos'] and s < int(f[0][0].split(':')[0]) <= s + 3]
            if nxt:
                h, f = min(nxt, key=lambda c: c[0])
                s = int(f[0][0].split(':')[0])
                cands = [(h, f)]
                for later in items[items.index(it) + 1:]:
                    if later['s'] < s:
                        later['s'], later['pos'] = s, max(later['pos'], h)
        a = None
        if it['n']:
            n = int(it['n'].translate(WEST))
            if any(int(f[0][0].split(':')[1]) <= n <= int(f[-1][1].split(':')[1]) for h, f in cands) or not cands:
                a = n if f'{s}:{n}' in QJ['ayat'] else None
        if a is None and cands:
            fwd = [c for c in cands if c[0] >= it['pos']]
            h, f = min(fwd or cands, key=lambda c: c[0])
            a = int(f[0][0].split(':')[1])
        if a is None:
            miss.append((s, it['q']))
            continue
        it['pos'] = max(it['pos'], base)
        text = '\n'.join(it['text'])
        text = re.sub(r'^(?:## )?سورة\s+\S+(?:\s\S+)?\s+(?=(?:قوله|\())', '', text)
        text = re.sub(r'\s*؟{1,3}\s*$', '', text)
        loc = f"ص{it['p']}" + (f"–{it['p2']}" if it['p2'] != it['p'] else '')
        lst = out.setdefault(s, [])
        eid = f'mubham-{s}-{a}'
        k = sum(1 for e in lst if e['id'].startswith(eid))
        lst.append({
            'id': eid + (f'-{k + 1}' if k else ''),
            'kind': 'mubham',
            'title': '﴿' + it['q'].strip() + '﴾',
            'status': 'draft',
            'anchors': [{'s': s, 'a': a, 'role': 'main'}],
            'evidence': [{'book': 'mufhimat', 'loc': loc, 'text': text, 'verified': it['p2'] == it['p']}],
        })
    os.makedirs(OUT, exist_ok=True)
    for f in os.listdir(OUT):
        os.remove(os.path.join(OUT, f))
    for s, es in sorted(out.items()):
        with open(os.path.join(OUT, f'{s:03d}.json'), 'w', encoding='utf-8') as fh:
            json.dump(es, fh, ensure_ascii=False, indent=1)
            fh.write('\n')
    print(f'{sum(map(len, out.values()))} مبهمًا في {len(out)} سورة؛ لم يُطابق {len(miss)}')
    for s, t in miss[:40]:
        print('  ؟', s, t, file=sys.stderr)


if __name__ == '__main__':
    main()
