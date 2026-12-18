#!/usr/bin/env python3
"""يبني مداخل «مناسبة الآية لما قبلها» من «نظم الدرر» للبقاعي (content/library/nazm) إلى content/tanasub/NNN.json.

طريقة البقاعي: يفسر الآية جملةً جملة، ثم يمهّد للآية التالية بجملة تبدأ غالبًا بـ«ولما كان …» أو «ولما …»
تبيّن وجه اتصالها بما قبلها، ثم يسوق أول الآية بين ﴿ ﴾. وكل آية تنتهي في نصه بـ«*﴾».
فلكل آية (من الثانية): يُعيَّن موضع أول ﴿ بعد نهاية الآية السابقة يطابق أول الآية (بمقارنة هيكل الحروف)،
ويؤخذ ما بين آخر «ولما» قبله وذلك الموضع، مع أول الآية. النص منقول بحروفه من ملف الكتاب، وموضعه صفحة بداية النقل.

الاستعمال:
  python3 scripts/tanasub/build.py            كل السور
  python3 scripts/tanasub/build.py 67 103     سور بعينها
  --stats   يعرض الإحصاء ولا يكتب
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
LIB = os.path.join(ROOT, 'content', 'library', 'nazm')
OUT = os.path.join(ROOT, 'content', 'tanasub')
Q = json.load(open(os.path.join(ROOT, 'src', 'data', 'quran.json')))
SURAHS = {s['n']: s for s in Q['surahs']}
AR = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')
MAXLEN = 1600
# أفعال الربط في تمهيد البقاعي إذا لم يبدأ بـ«ولما»
LINKS = 'أتبع|عطف|علل|عقب|أعقب|استأنف|مستأنف|فسر|مسبب|تسبب|سبب عن|رتب|وصل|تعليل|مبين|أكد|مؤكد'  # نقل أطول من هذا يُترك (غالبًا ليس تمهيدًا واحدًا)

DIAC = re.compile('[ؐ-ًؚ-ٰٟۖ-ۭـ]')


def skel(s):
    """هيكل الحروف: بلا تشكيل ولا حروف مد ولا همزات، ليتطابق الرسم العثماني والإملائي."""
    s = DIAC.sub('', s)
    s = re.sub('[اٱأإآءئؤوىيۥۦ]', '', s)
    s = s.replace('ة', 'ه')
    return re.sub(r'[^ء-ي]', '', s)


def ayah_text(s, a):
    return Q['ayat'].get(f'{s}:{a}', {}).get('t', '')


def load_book():
    meta = json.load(open(os.path.join(LIB, 'meta.json')))
    pages = []  # (vol, p, text)
    for vol in meta['volumes']:
        v = str(vol['v'])
        for pg in json.load(open(os.path.join(LIB, f'{v}.json'))):
            pages.append((v, str(pg['p']), pg['t']))
    return meta, pages


def surah_spans(meta, pages):
    """فهرس الكتاب: موضع بداية كل سورة في قائمة الصفحات."""
    pos = {(v, p): i for i, (v, p, _) in enumerate(pages)}
    names = {s['name']: n for n, s in SURAHS.items()}
    names.update({'سبأ': 34, 'النبأ': 78})  # إملاء الفهرس
    starts = []
    for t in meta['toc']:
        if t['l'] == 1 and t['t'] in names and (str(t['v']), str(t['p'])) in pos:
            starts.append((names[t['t']], pos[(str(t['v']), str(t['p']))]))
    starts.sort(key=lambda x: x[1])
    spans = {}
    for k, (n, i) in enumerate(starts):
        j = starts[k + 1][1] if k + 1 < len(starts) else len(pages) - 1
        spans[n] = (i, j)
    return spans


# في صفحات من ملف الكتاب أُحيطت الآيات بأقواس عادية مقلوبة بدل ﴿ ﴾ (فصلت كلها، وكثير من البقرة):
# فتُبنى كل سورة مرتين، مرة بـ﴿ ﴾ وحدها ومرة يُعد فيها كل ما بين قوسين مقتبسًا محتملًا، وتُجمع النتيجتان.
# بداية السورة في الكتاب إذا أخطأ الفهرس: (الجزء، الصفحة، النص الذي يبدأ به تفسيرها)
START_FIX = {41: ('17', '134', ') حم)')}


def build_surah(n, pages, span, start_at=None, loose=False):
    i, j = span
    # نص السورة متصلًا، مع حدود كل صفحة لمعرفة موضع النقل
    text, marks = '', []
    for k in range(i, j + 1):
        v, p, t = pages[k]
        t = re.sub(r'\n## ', '', t)  # عناوين الشاملة داخل نص الآية
        marks.append((len(text), v, p))
        text += t + ' '  # فاصل الصفحة مسافة لا سطر: لئلا تُعد «لما» أول الصفحة أول جملة
    if start_at:  # يُمحى ما قبل بداية تفسير السورة في صفحتها الأولى، ويبقى طول النص كما هو لأجل المواضع
        cut = text.find(start_at)
        text = ' ' * cut + text[cut:]
    OPEN, CLOSE = ('[(﴿)﴾]', '[(﴿)﴾]') if loose else ('﴿', '﴾')
    frag = re.compile('[(﴿)﴾]([^(﴿)﴾]*)(?=[(﴿)﴾])') if loose else re.compile('﴿([^﴾]*)﴾')
    loc_at = lambda x: next((f'ج{v}/ص{p.split("-")[0]}' for (o, v, p) in reversed(marks) if o <= x), '')
    # تتبع نص السورة في المقتبسات بين ﴿ ﴾ بالترتيب: هيكل حروف السورة متصلًا مع حدود الآيات،
    # وكل مقتبس يطابق الموضع الجاري (أو قريبًا بعده) يتقدم به، وما سواه استشهاد بآية أخرى فيُترك.
    ayat = SURAHS[n]['ayat']
    sk, bounds = '', {}
    for a in range(1, ayat + 1):
        bounds[len(sk)] = a
        sk += skel(ayah_text(n, a))
    starts = {}  # رقم الآية -> موضع ﴿ التي تبدأ بها في النص
    ptr = 0
    for m in frag.finditer(text):
        if re.match(r'.?\s*\[', text[m.end():m.end() + 5]):
            continue  # استشهاد معزو [السورة: الآية]
        f = skel(m.group(1))
        if len(f) < 1:
            continue
        hit = sk.find(f, ptr, ptr + max(len(f) + 3, 40 if len(f) >= 4 else len(f) + 3))
        if hit < 0:
            continue
        for pos, a in bounds.items():
            if ptr <= pos <= hit + len(f) - 1 and a not in starts and pos >= hit and pos < hit + max(1, len(f)):
                if pos == hit:
                    starts[a] = m.start()
        ptr = hit + len(f)
    out, stats = [], {'ayat': ayat, 'found': 0, 'missed': []}
    prev_end = None
    for a in range(2, ayat + 1):
        x = starts.get(a)
        if x is None:
            stats['missed'].append(a)
            continue
        # من بعد آخر مقتبس قبل بداية هذه الآية إلى بدايتها
        lo = max(text.rfind(c, 0, x) for c in ('(﴿)﴾' if loose else '﴾')) + 1
        seg = text[lo:x]
        # آخر جملة تمهيد: «ولما» حيث وقعت، أو «لما» في أول سطر أو بعد نقطة
        ks = [m.start(1) if m.group(1) else m.start(2) for m in re.finditer(r'(ولما )|(?:^|\n|\. )(لما )', seg)]
        k = max([x for x in ks if x >= 0], default=-1)
        if k < 0:
            # إن لم يمهّد بـ«ولما» فقد يمهّد بجملة أخيرة أولها «ثم» أو «فلما» تختم بـ«فقال:» أو «بقوله:»
            # مثل: «ثم أتبع هذا الدليل تأييدًا له ما يدل على ... فقال:»
            m2 = re.search(r'(?:^|[.؛:\n]\s*)((?:ثم|فلما) [^.؛\n]*?(?:فقال|فقالوا|قال|بقوله|قوله)(?: تعالى| سبحانه)?\s*:?\s*)$', seg)
            if not m2:
                # أو جملة أخيرة فيها فعل من أفعال الربط عنده (أتبع، عطف، علل، استأنف…) وتختم كذلك
                m2 = re.search(r'(?:^|[.؛:\n]\s*)([^.؛:\n]*?(' + LINKS + r')[^.؛:\n]*?(?:فقال|فقالوا|قال|بقوله|قوله)(?: تعالى| سبحانه)?\s*:?\s*)$', seg)
                if m2:  # يبدأ النقل من أول الجملة الصغرى (بعد آخر فاصلة) التي فيها فعل الربط
                    c = seg.rfind('،', m2.start(1), m2.start(2))
                    k = c + 1 if c >= 0 else m2.start(1)
                    k += len(seg[k:]) - len(seg[k:].lstrip())
            else:
                k = m2.start(1)
            r = re.match(r'[\d٠-٩]+\]\s*', seg[k:]) if k >= 0 else None
            if r:  # بقية عزو آية مثل «[الحديد: ٢٧]» قبل الجملة
                k += r.end()
            if k >= 0 and (len(seg) - k > 400 or re.match(r'(أي|\[|\(|\))', seg[k:])):
                k = -1  # جملة قصيرة مستقلة، لا بقية تفسير الآية السابقة
        if k < 0 or len(seg) - k > MAXLEN:
            stats['missed'].append(a)
            continue
        close = text.find('﴾', x) if not loose else min([y for y in (text.find(c, x + 1) for c in '(﴿)﴾') if y > 0] or [len(text) - 1])
        quote = re.sub(r'\s+', ' ', (seg[k:] + text[x:close + 1]).strip())
        stats['found'] += 1
        out.append({
            'id': f'tan-{n}-{a}', 'kind': 'munasaba', 'scope': 'ayah', 'status': 'draft',
            'title': f'مناسبة الآية {str(a).translate(AR)} لما قبلها',
            'anchors': [{'s': n, 'a': a, 'role': 'main'}],
            'evidence': [{'book': 'nazm', 'loc': loc_at(lo + k), 'speaker': 'البقاعي', 'text': quote, 'verified': True}],
        })
    return out, stats


def main():
    args = [x for x in sys.argv[1:] if not x.startswith('--')]
    only_stats = '--stats' in sys.argv
    meta, pages = load_book()
    spans = surah_spans(meta, pages)
    pos = {(v, p): k for k, (v, p, _) in enumerate(pages)}
    for n, (v, p, _) in START_FIX.items():
        spans[n] = (pos[(v, p)], spans[n][1])
    want = [int(x) for x in args] or sorted(spans)
    os.makedirs(OUT, exist_ok=True)
    tot_a = tot_f = 0
    for n in want:
        if n not in spans:
            print(f'{n}: لم تُعرف بدايتها في فهرس الكتاب')
            continue
        start_at = START_FIX.get(n, (0, 0, None))[2]
        # تُجمع نتائج الطريقتين: ما وُجد بـ﴿ ﴾ أولًا، ثم ما زادته الأقواس العادية
        out, st = build_surah(n, pages, spans[n], start_at, False)
        out2, _ = build_surah(n, pages, spans[n], start_at, True)
        have = {e['id'] for e in out}
        out += [e for e in out2 if e['id'] not in have]
        out.sort(key=lambda e: e['anchors'][0]['a'])
        st['missed'] = [a for a in range(2, st['ayat'] + 1) if f'tan-{n}-{a}' not in {e['id'] for e in out}]
        st['found'] = len(out)
        tot_a += st['ayat'] - 1
        tot_f += st['found']
        if only_stats or len(want) <= 5:
            print(f"{n} {SURAHS[n]['name']}: {st['found']}/{st['ayat'] - 1}", ('فاتت: ' + ' '.join(map(str, st['missed'][:15]))) if st['missed'] else '')
        if not only_stats:
            with open(os.path.join(OUT, f'{n:03d}.json'), 'w') as f:
                f.write('[\n' + ',\n'.join(json.dumps(e, ensure_ascii=False) for e in out) + '\n]\n')
    print(f'الجملة: {tot_f} من {tot_a} آية ({round(100 * tot_f / max(tot_a, 1))}%)')


if __name__ == '__main__':
    main()
