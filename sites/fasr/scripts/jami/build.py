#!/usr/bin/env python3
"""الإعراب الجامع: يجمع أوجه الإعراب من الكتب الأربعة على الكلمة أو الجملة.

المصدر: scripts/jami/src/<السورة>.txt، مستخرج من الجدول والدرويش والدعاس والتفصيل.
الناتج: content/jami/<السورة>.json. الاستعمال من أي مجلد: python3 -I sites/fasr/scripts/jami/build.py

صيغة المصدر:
  # 19:69        آية
  W 3-5          كلمة أو كلمات متتابعة (المفردات)       J 1-5 (هو)   جملة، وما بين القوسين مقدَّر قبلها
  G البناء       عنوان يجمع ما بعده من الأوجه
  الحكم|الكتب|القائل|النص|تعقيب
الحكم: r رفع، n نصب، j جر، z جزم، l لا محل لها، أو فراغ إن لم يُنص عليه.
الكتب: j الجدول، d الدرويش، s الدعاس، t التفصيل. و{6} كلمة من الآية نفسها، و{2:1-3} من آية أخرى في السورة، و{105:5:1} من سورة أخرى.

ويفشل البناء إن كان كتابٌ معزوٌّ إليه لا كلام له على الآية، أو قائلٌ لا ذكر له في كلام الكتاب المعزو إليه على الآية أو جارتيها،
أو نقلٌ بين «» بعد «في التفصيل» أو «قال» ليس بلفظه، أو بقيت كلمة من الآية بلا إعراب.
وإن سمّى الكتاب القائل في آية أبعد كُتب رقمها بعده، نحو: الأخفش@3، فيُبحث عنه فيها وحدها.
"""
import glob
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
C = os.path.join(HERE, '..', '..', 'content')
CORE = os.path.join(HERE, '..', '..', '..', '..', 'data', 'core', 'words.tsv')
BOOKS = {'j': ('jadwal', 'الجدول'), 'd': ('darwish', 'الدرويش'), 's': ('daas', 'الدعاس'), 't': ('tafseel', 'التفصيل')}
SKIP = {'صاحب', 'وغيره', 'والجمهور', 'وابن', 'ابن', 'بعض', 'فيما', 'رُوي', 'عنه', 'على', 'قول', 'أبو'}


def norm(t):
    t = re.sub(r'[\u064b-\u065f\u0670\u0640]|\[\^?\d+\]|\*\*', '', t)
    t = re.sub('[أإآٱ]', 'ا', t).replace('ى', 'ي').replace('ة', 'ه')
    return ' '.join(re.sub(r'[^\u0621-\u064a]+', ' ', t).split())


def rng(x):
    a, _, b = x.partition('-')
    return list(range(int(a), int(b or a) + 1))


# نص آية وقع في نسخة الكتاب داخل نص آية قبلها، لأن رأسها لم يُعرف عنوانًا: (الكتاب، السورة، الآية) إلى الآية التي فيها النص
JOINED = {('j', '9', '97'): '96'}

words, text = {}, {}
with open(CORE, encoding='utf-8') as f:
    next(f)
    for ln in f:
        c = ln.rstrip('\n').split('\t')
        text[c[0]] = c[3]
        s, a, _ = c[0].split(':')
        words[s, a] = words.get((s, a), 0) + 1

bad = []
for path in sorted(glob.glob(os.path.join(HERE, 'src', '*.txt'))):
    s = os.path.basename(path)[:-4]
    src, far = {}, {}
    for k, (d, _) in BOOKS.items():
        if k == 't':
            for y in json.load(open(os.path.join(C, 'irab', f'{s}.json'), encoding='utf-8'))['ayat']:
                t = y.get('tafseel')
                if t:
                    p = t['pages']
                    fn = ' '.join(x['text'] for x in t.get('footnotes', []))
                    src[k, y['id'].split(':')[1]] = (norm(t['text'] + ' ' + fn), [0, p[0], p[-1]])
        else:
            for g in json.load(open(os.path.join(C, d, f'{s}.json'), encoding='utf-8'))['g']:
                p = g['p']
                for a in range(g['a'][0], g['a'][1] + 1):
                    src[k, str(a)] = (norm(' '.join((x[0] or '') + ' ' + x[1] for x in g.get('irab') or [])), [p[0][0], p[0][1], p[-1][1]])
    for (k, js, ja), at in JOINED.items():
        if js == s:
            src[k, ja] = src[k, at]
    out, a, cur, group = {}, None, None, None
    for n, ln in enumerate(open(path, encoding='utf-8').read().split('\n'), 1):
        err = lambda m: bad.append(f'{s}.txt:{n}: {m}')
        if not ln.strip():
            continue
        if ln.startswith('# '):
            a = ln[2:].split(':')[1].strip()
            out[a] = {'p': {k: src[k, a][1] for k in BOOKS if (k, a) in src}, 'w': [], 'j': []}
        elif m := re.fullmatch(r'([WJ]) (\d+(?:-\d+)?)(?: \((.+)\))?', ln):
            cur, group = {'k': rng(m[2]), 'y': []}, None
            if m[3]:
                cur['pre'] = m[3]
            if cur['k'][-1] > words[s, a]:
                err('رقم كلمة خارج الآية')
            out[a][m[1].lower()].append(cur)
        elif ln.startswith('G '):
            group = ln[2:]
            if '{' in group:
                err('لا تُكتب الإحالة في العنوان')
        else:
            f = ln.split('|')
            if len(f) != 5 or f[0].strip() not in ('', *'rnjzl') or not f[1] or not f[3]:
                err('سطر على غير الصيغة')
                continue
            h, bk, q, t, note = f
            q, _, at = q.partition('@')
            y = {'b': ''.join(k for k in BOOKS if k in bk), 't': t}
            for k in bk:
                if (k, a) not in src:
                    err(f'لا كلام في «{BOOKS[k][1]}» على الآية')
            for k, v in (('h', h.strip()), ('q', q), ('n', note), ('g', group)):
                if v:
                    y[k] = v
            hay = ' '.join(src[k, a][0] for k in bk if (k, a) in src)
            near = ' '.join(src[k, b][0] for k in bk for b in ([at] if at else [str(int(a) + i) for i in (-1, 0, 1)]) if (k, b) in src)
            for w in re.split(r'[\s،]+', q):
                # «الكوفيون» قد يرد «للكوفيين»، ونسبة القول قد تأتي في الآية التي قبله أو بعده
                # والمعطوف «وأبو السعود» يُبحث عنه بلا واو العطف
                if w and not any(v in SKIP or norm(re.sub('^و?ال|ون$|ين$', '', v)) in near for v in (w, w[1:] if w[0] == 'و' else w)):
                    err(f'لا ذكر للقائل «{w}» في الكتب المعزو إليها')
            for w in re.findall(r'(?:«التفصيل»: |قال [^«]*: |أبو حيان: )«([^»]+)»', note):
                if norm(w) not in hay:
                    err(f'نقل ليس بلفظه: {w}')
            for x in re.findall(r'\{([^}]+)\}', t + note):
                *up, r = x.split(':')
                if rng(r)[-1] > words.get(tuple(([s, a] + up)[-2:] if len(up) != 1 else [s, up[0]]), 0):
                    err(f'إحالة خارج الآية: {x}')
                elif len(up) == 2:  # كلمات سورة أخرى تُحفظ مع الملف
                    far.update({k: text[k] for k in (':'.join(up + [str(i)]) for i in rng(r))})
            cur['y'].append(y)
    for a, d in out.items():
        miss = set(range(1, words[s, a] + 1)) - {k for x in d['w'] for k in x['k']}
        if miss:
            bad.append(f'{s}:{a}: كلمات بلا إعراب {sorted(miss)}')
        if any(not x['y'] for x in d['w'] + d['j']):
            bad.append(f'{s}:{a}: موضع بلا وجه')
    os.makedirs(os.path.join(C, 'jami'), exist_ok=True)
    with open(os.path.join(C, 'jami', f'{s}.json'), 'w', encoding='utf-8') as f:
        json.dump({'status': 'draft', **({'x': far} if far else {}), 'a': out}, f, ensure_ascii=False, separators=(',', ':'))
        f.write('\n')
    print(s, len(out), 'آية،', sum(len(x['y']) for d in out.values() for x in d['w'] + d['j']), 'وجهًا')
if bad:
    print('\n'.join(bad))
    sys.exit(1)
