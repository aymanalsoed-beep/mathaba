"""ربط نكت «موسوعة التفسير البلاغي» بكلمات المصحف.

لكل نكتة في «الإيضاح اللغوي والبلاغي» يذكر عنوانها لفظًا بين ﴿﴾ (مثل «سر التعبير بـ﴿هُوَ﴾»)،
يُبحث عن اللفظ في آيات المقطع نفسه (from..to) في data/core/words.tsv، فإن وُجد رُبطت النكتة بكلماته.
العبارة إلى أربع كلمات تُربط كلماتها كلها، والأطول تُترك للآية (تظهر في صفحتها لا على الكلمة).

الناتج: data/balagha/links/<سورة>.json = {"w": {"س:آ:ك": [[مقطع، باب، نكتة], ...]}}
(أرقام المقطع والباب والنكتة مواضع في data/balagha/hqsa/<سورة>.json، من الصفر).

python3 -I scripts/balagha/link_words.py [سورة ...]
"""
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'data/balagha/hqsa'
OUT = ROOT / 'data/balagha/links'
MAXW = 4

MARKS = re.compile('[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06ed\u0640\u08d3-\u08ff]')
DIGITS = re.compile('[0-9\u0660-\u0669\u06f0-\u06f9]')


def norm(t):
    t = MARKS.sub('', t)
    t = DIGITS.sub('', t)
    for a, b in (('ٱأإآ', 'ا'), ('ىی', 'ي'), ('ة', 'ه'), ('ؤ', 'و'), ('ئ', 'ي')):
        t = re.sub(f'[{a}]', b, t)
    return re.sub(r'[^\u0621-\u064a ]', ' ', t).split()


def skel(w):
    """هيكل الكلمة بلا ألف ولا همزة ولا حروف مد، لاختلاف الرسم بين المصحف ونص الموسوعة."""
    return re.sub('[اويءى]', '', w)


def load_words():
    by_ayah = defaultdict(list)
    with open(ROOT / 'data/core/words.tsv', encoding='utf-8') as f:
        next(f)
        for line in f:
            key, _, _, text = line.rstrip('\n').split('\t')[:4]
            s, a, _ = key.split(':')
            n = norm(text)
            by_ayah[(int(s), int(a))].append((key, ' '.join(n)))
    return by_ayah


def find(phrase, seq, f):
    """مواضع العبارة (قائمة كلمات) في seq [(key, word)] بدالة تسوية f."""
    p = [f(x) for x in phrase]
    ws = [f(w) for _, w in seq]
    out = []
    for i in range(len(ws) - len(p) + 1):
        if ws[i:i + len(p)] == p:
            out.append([k for k, _ in seq[i:i + len(p)]])
    return out


def link(s, by_ayah):
    d = json.loads((SRC / f'{s}.json').read_text(encoding='utf-8'))
    links = defaultdict(list)
    st = {'quoted': 0, 'linked': 0, 'long': 0, 'miss': 0}
    for gi, g in enumerate(d['groups']):
        seq = [w for a in range(g['from'], g['to'] + 1) for w in by_ayah.get((s, a), [])]
        for si, sec in enumerate(g['sections']):
            if sec['k'] != 'idah':
                continue
            for ii, it in enumerate(sec['items']):
                qs = re.findall('﴿([^﴾]+)﴾', it.get('h') or '')
                if not qs:
                    continue
                st['quoted'] += 1
                keys, long_ = [], False
                for q in qs:
                    ph = norm(q)
                    if not ph:
                        continue
                    if len(ph) > MAXW:
                        long_ = True
                        continue
                    hits = find(ph, seq, lambda x: x) or find(ph, seq, skel)
                    # لفظ ملتصق بسابقة في المصحف (﴿رَيۡبَ﴾ و«لَا رَيۡبَ» كلمتان، أما ﴿ٱلۡكِتَٰبُ﴾ فقد يكون «وَٱلۡكِتَٰبِ»)
                    if not hits and len(ph) == 1:
                        sk = skel(ph[0])
                        hits = [[k] for k, w in seq if len(sk) >= 3 and skel(w).endswith(sk) and len(skel(w)) - len(sk) <= 2]
                    for h in hits:
                        keys += h
                if keys:
                    st['linked'] += 1
                    for k in dict.fromkeys(keys):
                        links[k].append([gi, si, ii])
                elif long_:
                    st['long'] += 1
                else:
                    st['miss'] += 1
    OUT.mkdir(parents=True, exist_ok=True)
    body = {'w': dict(sorted(links.items(), key=lambda kv: [int(x) for x in kv[0].split(':')]))}
    (OUT / f'{s}.json').write_text(json.dumps(body, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')
    return st


def main():
    by_ayah = load_words()
    ss = [int(x) for x in sys.argv[1:]] or [int(p.stem) for p in SRC.glob('*.json')]
    tot = defaultdict(int)
    for s in sorted(ss):
        for k, v in link(s, by_ayah).items():
            tot[k] += v
    print(dict(tot))


if __name__ == '__main__':
    main()
