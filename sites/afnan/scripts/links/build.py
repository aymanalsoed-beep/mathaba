#!/usr/bin/env python3
"""روابط بين الآيات من «أضواء البيان في إيضاح القرآن بالقرآن» للشنقيطي (content/library/adwa/).

الكتاب مرتب على السور، وكل مسألة فيه عنوان «قوله تعالى: ﴿…﴾» ثم بيانها بآيات أخر. لكل عنوان مدخل
link واحد: الآية المبيَّنة (من العنوان) وكل آية استشهد بها في البيان، والنقل نص الشنقيطي بحروفه من صفحته.

link_kind:
  bayan   المجمل والمبيَّن: يبدأ البيان بنفي البيان في موضعه («لم يبين هنا…» «لم يذكر هنا…») ثم يذكره من موضع آخر
  tafsir  تفسير آية بآية: سائر ما فسّر فيه الآية بآية أخرى أو استشهد لمعناها

الاستعمال: python3 scripts/links/build.py 1 [2 …]  ← أرقام السور، ويكتب content/links/NNN.json
"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from quran_match import Quran, skel  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
LIB = os.path.join(ROOT, 'content', 'library', 'adwa')
OUT = os.path.join(ROOT, 'content', 'links')
QURAN = json.load(open(os.path.join(ROOT, 'src/data/quran.json'), encoding='utf-8'))
NAMES = {s['n']: s['name'] for s in QURAN['surahs']}
AR = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')
BAYAN = re.compile(r'^\s*(لم يبين|لم يبينه|لم يذكر|لم يصرح|أبهم|أجمل)')
MAX_QUOTE = 700
# ما بعد البيان من تنبيهات ومسائل وفوائد استطراد في غير بيان الآية، فيُقطع عنده
DIGRESS = re.compile(r'^\s*(تنبيه|تنبيهان|تنبيهات|مسألة|مسائل|المسألة|فائدة|فوائد|فرع)\b.*$', re.M)


def pages():
    """كل صفحات الكتاب بترتيبها: (الجزء، الصفحة، النص)."""
    meta = json.load(open(os.path.join(LIB, 'meta.json'), encoding='utf-8'))
    for v in meta['volumes']:
        for x in json.load(open(os.path.join(LIB, f"{v['v']}.json"), encoding='utf-8')):
            yield v['v'], x['p'], x['t']


def surah_heading(h):
    """رقم السورة من عنوان «سورة …»، أو None."""
    m = re.match(r'سُ?ورة\s+(.+)$', h.strip())
    if not m:
        return None
    name = skel(m.group(1).replace('بني إسرائيل', 'الإسراء'))
    for n, nm in NAMES.items():
        if skel(nm) == name or skel('ال' + nm) == name:
            return n
    return None


def sections():
    """أقسام الكتاب: (سورة، عنوان، [(الجزء، الصفحة، نص القسم في الصفحة)])."""
    cur, sec = None, None
    for v, p, t in pages():
        parts = re.split(r'^## (.*)$', t, flags=re.M)
        if sec is not None:
            sec[2].append((v, p, parts[0]))
        for i in range(1, len(parts), 2):
            h, body = parts[i], parts[i + 1]
            n = surah_heading(h)
            if n:
                cur = n
                if sec: yield sec
                sec = None
                continue
            if sec: yield sec
            sec = (cur, h, [(v, p, body)])
    if sec: yield sec


def clip(text):
    """نص النقل: من أول البيان إلى آخر جملة قبل MAX_QUOTE حرفًا."""
    text = re.sub(r'\s*•\s*$', '', text.strip())
    if len(text) <= MAX_QUOTE:
        return text
    cut = max(text.rfind('. ', 0, MAX_QUOTE), text.rfind('.\n', 0, MAX_QUOTE), text.rfind('﴾.', 0, MAX_QUOTE) + 1)
    return text[:cut + 1].strip() if cut > 200 else text[:MAX_QUOTE].strip() + '…'


def ref(a, b):
    s1, a1 = a.split(':'); s2, a2 = b.split(':')
    x = {'s': int(s1), 'a': int(a1)}
    if s2 == s1 and a2 != a1:
        x['to'] = int(a2)
    return x


def build(surah, q):
    out, seen, last = [], {}, 1
    for s, h, chunks in sections():
        if s != surah or not h.lstrip('و ').startswith('قوله'):
            continue
        hq = re.search(r'﴿(.*?)﴾', h)
        if not hq:
            continue
        main = q.find(hq.group(1), prefer_surah=surah, min_len=4, from_ayah=last)
        if not main or main[0][0].split(':')[0] != str(surah):
            print('  ؟ عنوان لم يُطابق:', h, file=sys.stderr)
            continue
        main_ref = ref(main[0][0], main[-1][1])
        last = main_ref['a']
        body = chunks[0][2]
        v, p = chunks[0][0], chunks[0][1]
        last_p = p
        # البيان يمتد في الصفحات التالية حتى العنوان التالي
        for v2, p2, t2 in chunks[1:]:
            if t2.strip():
                body += '\n' + t2; last_p = p2
        d = DIGRESS.search(body)
        if d:
            body = body[:d.start()]
        quote = clip(body)
        # النقل في صفحة واحدة يُطابق حرفيًّا؛ الممتد يُعزى إلى أول صفحة وآخرها
        loc = f'ج{v}/ص{p}' + (f'–{last_p}' if last_p != p and quote not in chunks[0][2] else '')
        cited, missing = [], 0
        for m in re.finditer(r'﴿(.*?)﴾', body, re.S):
            f = q.find(m.group(1))
            if not f:
                missing += 1
                continue
            r = ref(f[0][0], f[-1][1])
            if r['s'] == main_ref['s'] and r['a'] <= main_ref.get('to', main_ref['a']) and r.get('to', r['a']) >= main_ref['a']:
                continue
            if f[0][2] > 1 and r['s'] != surah:
                continue  # عبارة متكررة في المصحف لا يُعرف موضعها
            if r not in cited:
                cited.append(r)
        if not cited:
            continue
        kind = 'bayan' if BAYAN.match(body) else 'tafsir'
        aid = f"{main_ref['s']}-{main_ref['a']}"
        seen[aid] = seen.get(aid, 0) + 1
        e = {
            'id': f"link-adwa-{aid}" + (f"-{seen[aid]}" if seen[aid] > 1 else ''),
            'kind': 'link',
            'link_kind': kind,
            'title': '﴿' + hq.group(1).strip() + '﴾',
            'status': 'draft',
            'anchors': [{**main_ref, 'role': 'mujmal' if kind == 'bayan' else 'main'}]
                       + [{**r, 'role': 'mubayyin' if kind == 'bayan' else 'mufassir'} for r in cited],
            'evidence': [{'book': 'adwa', 'loc': loc, 'text': quote, 'verified': quote.rstrip('…') in body}],
        }
        if missing:
            e['unmatched'] = missing
        out.append(e)
    return out


def main():
    q = Quran()
    os.makedirs(OUT, exist_ok=True)
    for n in map(int, sys.argv[1:]):
        es = build(n, q)
        with open(os.path.join(OUT, f'{n:03d}.json'), 'w', encoding='utf-8') as f:
            json.dump(es, f, ensure_ascii=False, indent=1)
            f.write('\n')
        links = sum(len(e['anchors']) - 1 for e in es)
        print(f'{n} {NAMES[n]}: {len(es)} مدخلًا، {links} رابطًا، {sum(e.get("unmatched", 0) for e in es)} آية لم تُطابق')


if __name__ == '__main__':
    main()
