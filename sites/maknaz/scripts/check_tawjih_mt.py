#!/usr/bin/env python3
"""فحص توجيه القراءات المتواترة (data/tawjih-mt/*.json): كل موضع كلمته في data/core/words.tsv
وله خلاف في data/farsh، ولا يتكرر في مسألتين، ولكل مسألة خلاصة ونصوص بعزو تام، وليس في النصوص
أرقام حواشٍ. ومع مجلد ملفات turath يطابق كل نص بأصله حرفًا بحرف (بلا علامات ترقيم).
وتوجيه الأصول (usul.json) مفاتيحه أسماء القواعد في data/usul أو الأبواب أو كلمات بعينها، وقد يكون للمفتاح أكثر من مسألة.
  python3 -I scripts/check_tawjih_mt.py [مجلد ملفات turath]"""
import json, os, re, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
words = {l.split('\t')[0] for l in open(os.path.join(ROOT, '..', '..', 'data', 'core', 'words.tsv'), encoding='utf-8')}
khilaf = {}
for f in os.listdir(os.path.join(ROOT, 'data', 'farsh')):
    if f.endswith('.json'):
        for it in json.load(open(os.path.join(ROOT, 'data', 'farsh', f), encoding='utf-8')).get('items', []):
            for r in it.get('keys', []):
                a, _, z = r.partition('-')  # قد يكون الموضع مدى: 2:102:11-2:102:12
                p = a.rsplit(':', 1)[0]
                for w in range(int(a.split(':')[2]), int((z or a).split(':')[2]) + 1): khilaf.setdefault(int(a.split(':')[0]), set()).add(f'{p}:{w}')
khilaf.setdefault(1, set()).add('1:7:4')  # عليهم: خلافها في الأصول، ووجهها عندهم في الفاتحة
titles = {'هاء هو وهي', 'سورة أم القرآن', 'ياءات الإضافة', 'ياءات الزوائد'}  # أبواب بلا أسماء قواعد
for f in os.listdir(os.path.join(ROOT, 'data', 'usul')):
    if not f.endswith('.json'): continue
    d = json.load(open(os.path.join(ROOT, 'data', 'usul', f), encoding='utf-8'))
    for x in (d, *d.get('rules', []), *d.get('items', [])): titles |= {x[t] for t in ('title', 'bab') if isinstance(x.get(t), str)}
letters = lambda t: re.sub('[^ء-ي\u064b-\u0652]', '', t)
orig = {}


def source(sid, url):
    if sid == 'hasanin':  # الحاشية المفرّغة: قسما الأصول والفرش
        if sid not in orig: orig[sid] = letters(''.join(t for p in ('usul', 'farsh') for t in json.load(open(os.path.join(sys.argv[1], f'wafi-{p}-notes.json'), encoding='utf-8')).values()))
        return orig[sid]
    if sid not in orig:
        d = json.load(open(os.path.join(sys.argv[1], url.rsplit('/', 1)[1] + '.json'), encoding='utf-8'))
        orig[sid] = letters(''.join(re.sub('<[^>]+>', '', re.split(r'\n_{5,}|<hr>' if sid == 'irab' else r'\n_{5,}', p['text'])[0]) for p in d['pages']))
    return orig[sid]


bad = n = tx = 0
keys = {}  # سورة: كلماتها التي لها مسألة، لفحص الإحالات
src = os.path.join(ROOT, 'data', 'tawjih-mt')
for f in sorted(os.listdir(src)):
    if not f.endswith('.json'): continue
    d = json.load(open(os.path.join(src, f), encoding='utf-8'))
    seen, usul = set(), d['surah'] == 'usul'
    for it in d['items']:
        n += 1
        err = []
        for k in it['keys'] if usul else ():
            if k not in titles and k not in words: err.append(f'قاعدة {k}')
        for k in () if usul else it['keys']:
            if k not in words or not k.startswith(f"{d['surah']}:"): err.append(f'كلمة {k}')
            if k not in khilaf.get(d['surah'], ()): err.append(f'لا خلاف في {k}')
            if k in seen: err.append(f'مكرر {k}')
            seen.add(k)
        if usul and it.get('ref') and it['ref'] not in keys.get(int(it['ref'].split(':')[0]), ()): err.append(f"إحالة {it['ref']}")
        if not usul and it.get('ref', '').split(':')[0] in map(str, keys) and it['ref'] in keys[int(it['ref'].split(':')[0])]: pass  # خلاصته في سورة سابقة
        elif len(it.get('khulasa', '')) < 40: err.append('خلاصة')
        if not it['texts']: err.append('بلا نصوص')
        for e in it['texts']:
            tx += 1
            s = d['sources'].get(e['src'], {})
            if not (s.get('title') and s.get('author') and (e.get('note') or s.get('url') and e.get('page'))): err.append(f"عزو {e['src']}")
            if len(e['text']) < (25 if usul else 60) or re.search(r'\(\^|<|_{3}', e['text']): err.append(f"نص {e['src']}")
            if len(sys.argv) > 1:
                o = source(e['src'], s.get('url'))
                # ما أُسقطت منه حاشية متداخلة يُطابق طرفاه
                t = letters(e['text'])
                if t not in o:
                    print(f"  قُطعت منه حاشية: {it['keys'][0]} {e['src']}")
                    if t[:60] not in o or t[-60:] not in o: err.append(f"مطابقة {e['src']}")
        if err: bad += 1; print(f, it['keys'][0], '; '.join(err))
    if usul: print(f"{f}: {len({k for i in d['items'] for k in i['keys']})} قاعدة وكلمة"); continue
    keys[d['surah']] = set(seen)
    for k, to in d.get('refs', {}).items():
        if k not in khilaf.get(d['surah'], ()) or k in seen or to not in keys.get(int(to.split(':')[0]), ()): bad += 1; print(f, 'إحالة', k, to)
        seen.add(k)
    miss = sorted(khilaf.get(d['surah'], set()) - seen, key=lambda k: [int(x) for x in k.split(':')])
    print(f"{f}: {len(seen)} كلمة؛ بقي بلا توجيه {len(miss)}: {' '.join(miss)}")
print(f'{n} مسألة، {tx} نصًّا، {bad} فيها خلل')
sys.exit(1 if bad else 0)
