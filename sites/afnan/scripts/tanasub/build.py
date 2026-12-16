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
MAXLEN = 1600  # نقل أطول من هذا يُترك (غالبًا ليس تمهيدًا واحدًا)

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


def build_surah(n, pages, span):
    i, j = span
    # نص السورة متصلًا، مع حدود كل صفحة لمعرفة موضع النقل
    text, marks = '', []
    for k in range(i, j + 1):
        v, p, t = pages[k]
        t = re.sub(r'\n## ', '', t)  # عناوين الشاملة داخل نص الآية
        marks.append((len(text), v, p))
        text += t + ' '  # فاصل الصفحة مسافة لا سطر: لئلا تُعد «لما» أول الصفحة أول جملة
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
    for m in re.finditer('﴿([^﴾]*)﴾', text):
        if re.match(r'\s*\[', text[m.end():m.end() + 4]):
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
        lo = text.rfind('﴾', 0, x) + 1
        seg = text[lo:x]
        # آخر جملة تمهيد: «ولما» حيث وقعت، أو «لما» في أول سطر أو بعد نقطة
        ks = [m.start(1) if m.group(1) else m.start(2) for m in re.finditer(r'(ولما )|(?:^|\n|\. )(لما )', seg)]
        k = max([x for x in ks if x >= 0], default=-1)
        if k < 0 or len(seg) - k > MAXLEN:
            stats['missed'].append(a)
            continue
        close = text.find('﴾', x)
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
    want = [int(x) for x in args] or sorted(spans)
    os.makedirs(OUT, exist_ok=True)
    tot_a = tot_f = 0
    for n in want:
        if n not in spans:
            print(f'{n}: لم تُعرف بدايتها في فهرس الكتاب')
            continue
        out, st = build_surah(n, pages, spans[n])
        if not st['found'] and n - 1 in spans:  # موضع السورة في فهرس الكتاب خطأ (فصلت): يُبحث من بداية السورة قبلها
            out, st = build_surah(n, pages, (spans[n - 1][0], spans[n][1]))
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
