#!/usr/bin/env python3
"""يستخرج أحكام الوقف على مواضع بعينها من «الوقف والابتداء» لابن سعدان (ت ٢٣١) ويربطها بكلمات المصحف.

الكتاب مرتب على أبواب النحو لا على السور، وأكثره في كيفية الوقف على أواخر الكلم (بالياء أو بغيرها،
بالتاء أو بالهاء)، فلا يُستخرج منه إلا ما حكم فيه على كلمة بعينها في آية بعينها:
- «التمام على (…)» و«الوقف التمام على (…)» ← التمام
- «أتم منه/من ذلك أن تقف على (…)» ← أتم منه
- «الوقف على (…) أجود/أحسن» ← أجود/أحسن
- «لا تقف/لا يوقف/لا يجوز الوقف على (…)» ← لا يوقف
- «قف/تقف/يوقف/وقف على (…)» ← يوقف عليه
ويُشترط أن يكون ما بين القوسين كلمةً تامة من الآية، فيُترك الوقف على بعض الكلمة («لا تقف على (لا)» في «ألا»).

الموضع: كل فقرة مرقّمة تبدأ بلفظ آية بين قوسين، وقد تسبقه السورة («وفي المائدة:»، و«وفيها» للسورة السابقة).
يُطلب اللفظ في السورة المذكورة، وإلا في المصحف كله ولا يُقبل إلا إن وقع في موضع واحد. ثم تُطلب الكلمة
المحكوم عليها في اللفظ نفسه أو بعده بقليل (٤٠ كلمة).
النقل بلفظ الكتاب، وكل سطر draft حتى يُراجع.

الاستعمال: scripts/extract_ibnsaadan.py [--report] [--dry]
"""
import collections, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'scripts'))
from extract_dani import skel, squeeze, surah_words, TSV  # noqa: E402
from waqf_names import surah_of  # noqa: E402

KEY = 'ibnsaadan'
ITEM = re.compile(r'^\s*([٠-٩]+)\s*-\s*')
PAREN = r'\(\s*(?:قوله:?\s*)?([^()]{1,120}?)\s*\)'
SURAH = re.compile(r'(?:^|[،.:\s])و?(?:في|فى)\s+(?:سورة\s+)?(\([^()]{2,25}\)|[ء-ي][ء-ي ]{1,22}?)\s*(?:أيضًا|أيضا)?\s*:')
FIHA = re.compile(r'(?:^|\s)و?(?:فيها|وفيه|فيه)\s+(?:أيضًا|أيضا)?\s*:?\s*$')
X = r'(?:قوله\s*:?\s*)?(?:اسم\s+)?' + PAREN
RULES = [
    (re.compile(r'أتم (?:منه|من (?:ذلك|هذا)) أن (?:تقف|يوقف|أقف)\s+(?:عليه\s+)?على\s*:?\s*' + X), 'أتم منه'),
    (re.compile(r'(?:الوقف\s+)?التمام\s+(?:على|معلى)\s*:?\s*' + X), 'التمام'),
    (re.compile(r'(?:التمام\s+على\s+)(اسم الله|الاسم)'), 'التمام'),
    (re.compile(r'الوقف\s+على\s*:?\s*' + X + r'\s*(?:[^.،()]{0,12})?\s*(أجود|أحسن)'), None),
    (re.compile(r'الوقف\s+على\s*:?\s*' + X + r'\s*(?:هو\s+)?التمام'), 'التمام'),
    (re.compile(r'(?:لا\s+(?:تقف|يوقف|يقف))\s+إلا\s+على\s*:?\s*' + X), 'يوقف عليه'),
    (re.compile(r'(?:لا\s+(?:تقف|يوقف|يقف)|لا\s+يجوز\s+الوقف|لم\s+يجز\s+الوقف)\s+على\s*:?\s*' + X), 'لا يوقف'),
    (re.compile(r'(?<!لا )(?<!ولا )(?:قف|تقف|يوقف|وقف|وقفت)\s+على\s*:?\s*' + X), 'يوقف عليه'),
]


DIA = re.compile(r'[ً-ْٰـ]')


def norm(w):
    w = DIA.sub('', w)
    w = re.sub('[أإآٱ]', 'ا', w).replace('ى', 'ي').replace('ة', 'ه')
    return re.sub(r'[^ء-ي]', '', w)


def whole_word(x, frag):
    """True: الكلمة من لفظ الآية بتمامها؛ False: بعض كلمة منه («لا» من «ألا»)؛ None: ليست فيه."""
    nx = norm(x)
    ws = [norm(w) for w in frag.split()]
    if nx in ws or any(w in ('و' + nx, 'ف' + nx) for w in ws):
        return True
    if any(nx in w for w in ws):
        return False
    return None


def all_hits(words, frag):
    """كل مواضع اللفظ في السورة: (أول كلمة، آخر كلمة)."""
    target = squeeze(skel(frag))
    out = []
    if len(target) < 3:
        return out
    for j in range(len(words)):
        acc = ''
        for k in range(j, min(len(words), j + 14)):
            acc += words[k][2]
            a = squeeze(acc)
            if a == target:
                out.append((j, k))
                break
            if len(a) >= len(target) or not target.startswith(a):
                break
    return out


def main():
    book = json.load(open(os.path.join(ROOT, 'data', 'waqf', 'sources', f'{KEY}.json'), encoding='utf-8'))
    sw = surah_words()
    # الفقرات المرقّمة (تُضم الأسطر التالية إلى فقرتها) مع صفحتها
    items, cur = [], None
    for p in sorted(book['pages'], key=lambda p: p['page_id']):
        for line in p['text'].replace('\r', '\n').split('\n'):
            line = re.sub(r'\[[٠-٩]+/[أب]\]\s*', '', line).strip()
            if not line:
                continue
            m = ITEM.match(line)
            if m:
                cur = {'n': m.group(1), 'text': line[m.end():], 'pid': p['page_id'], 'loc': p['location']}
                items.append(cur)
            elif cur:
                cur['text'] += ' ' + line
    rows, miss, seen = [], [], set()
    last_surah, last_pos = None, {}
    for it in items:
        t = it['text'].replace('[', '').replace(']', '')
        # المقاطع: كل لفظ آية بين قوسين يفتح مقطعًا تُحمل عليه الأحكام التي بعده
        anchors = []   # (موضع في النص، سورة، فهرس أول كلمة)
        for m in re.finditer(PAREN, t):
            frag = m.group(1)
            if len(frag.split()) < 2:
                continue
            pre = t[max(0, m.start() - 40):m.start()]
            if re.search(r'(?:على|الوقف|التمام)\s*:?\s*(?:قوله\s*:?\s*)?$', pre):
                continue   # هذه هي الكلمة المحكوم عليها لا لفظ الآية
            sm = SURAH.search(pre)
            s_named = surah_of(sm.group(1)) if sm else None
            if not s_named and FIHA.search(pre):
                s_named = last_surah
            cands = []
            for s in ([s_named] if s_named else sw):
                cands += [(s, a, b) for a, b in all_hits(sw[s], frag)]
            if len(cands) > 1 and s_named and last_pos.get(s_named) is not None:
                after = [c for c in cands if c[1] >= last_pos[s_named]]
                cands = after[:1] or cands
            if len(cands) == 1 or (cands and s_named):
                s, a, _ = cands[0]
                last_pos[s] = a
                anchors.append((m.start(), s, a, frag))
                last_surah = s
            elif re.search(r'كل (?:شيء|ما)', t[m.end():m.end() + 40]):
                continue
            else:
                anchors.append((m.start(), None, len(cands), frag))
        if not anchors:
            continue
        found = []
        for rx, grade in RULES:
            for m in rx.finditer(t):
                if any(m.start() < e and m.end() > s0 for s0, e, _ in found):
                    continue
                found.append((m.start(), m.end(), (m, grade)))
        for st, en, (m, grade) in sorted(found):
            word = m.group(1)
            if word in ('اسم الله', 'الاسم'):
                word = 'الله'
            g = grade or m.group(2)
            if g == 'يوقف عليه':   # «وإن وقفت على (…) فلا بأس، وهو قبيح»
                tail = t[en:en + 60].split('.')[0]
                g = 'قبيح' if 'قبيح' in tail or 'قبح' in tail else 'لا بأس' if 'لا بأس' in tail else 'جائز' if 'جائز' in tail else g
            anc = [a for a in anchors if a[0] < st]
            if not anc:
                continue
            _, s, a, frag = anc[-1]
            ww = whole_word(word, frag)
            if len(word.split()) > 1:
                miss.append((it['n'], word, g, 'أكثر من كلمة', it['loc']))
                continue
            if ww is False or len(squeeze(skel(word))) < 2:
                miss.append((it['n'], word, g, 'بعض كلمة', it['loc']))
                continue
            # النقل: الجملة التي فيها الحكم مع لفظ الآية
            q0 = t.rfind('(', 0, anc[-1][0] + 1)
            q0 = max(t.rfind('.', 0, anc[-1][0]) + 1, 0)
            q1 = t.find('.', en)
            quote = ' '.join(t[q0:q1 + 1 if q1 >= 0 else len(t)].split())
            if len(quote) > 400:
                quote = ' '.join(t[max(q0, st - 200):(q1 + 1 if q1 >= 0 else len(t))].split())[:400]
            if s is None:
                miss.append((it['n'], word, g, 'اللفظ في أكثر من موضع' if a else 'لم يوجد اللفظ', it['loc']))
                continue
            ws = sw[s]
            target = squeeze(skel(word))
            span = len(frag.split()) + 3 if ww else 40
            j = next((k for k in range(a, min(len(ws), a + span)) if squeeze(ws[k][2]) == target
                      or (len(target) >= 3 and squeeze(re.sub('^(و|ف)', '', ws[k][2])) == target)), None)
            if j is None:
                miss.append((it['n'], word, g, 'ليست كلمة تامة في الموضع', it['loc']))
                continue
            ku, k, _ = ws[j]
            if (s, ku, k, g) in seen:
                continue
            seen.add((s, ku, k, g))
            rows.append((s, ku, k, g, quote, it['loc'], it['pid'], f'الفقرة {it["n"]}'))
    rows.sort(key=lambda r: (r[0], r[1], r[2]))
    url = book['source']['url'] + '/{}'
    lines = open(TSV, encoding='utf-8').readlines()
    keep = [l for l in lines if not l.startswith(KEY + '\t')]
    while keep and not keep[-1].strip():
        keep.pop()
    if '--dry' not in sys.argv:
        with open(TSV, 'w', encoding='utf-8') as fh:
            fh.writelines(keep)
            if keep and not keep[-1].endswith('\n'):
                fh.write('\n')
            for s, ku, k, g, quote, loc, pid, note in rows:
                fh.write('\t'.join([KEY, str(s), str(ku), str(k), g, quote.replace('\t', ' '), loc, str(pid), note,
                                    'draft', url.format(pid)]) + '\n')
    c = collections.Counter(r[3] for r in rows)
    print(f'{KEY}: {len(rows)} حكمًا في {len({r[0] for r in rows})} سورة {dict(c.most_common())}؛ لم يُربط {len(miss)}')
    if '--report' in sys.argv:
        for r in rows:
            print('ربط', r[0], r[1], r[2], r[3], '|', r[4][:140])
        for x in miss:
            print('لم يُربط', *x)


if __name__ == '__main__':
    main()
