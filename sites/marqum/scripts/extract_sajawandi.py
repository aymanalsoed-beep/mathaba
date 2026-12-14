#!/usr/bin/env python3
"""يستخرج رموز الوقف من «علل الوقوف» للسجاوندي ويربطها بكلمات المصحف.

المدخل: نص الكتاب (data/waqf/sources/sajawandi.json، يجلبه scripts/fetch_waqf_source.py)،
وصفحات المصحف (web/data/v2). المخرج: أسطر السجاوندي في data/waqf/entries.tsv،
تُستبدل الأسطر المستخرجة آليًّا (draft) ويبقى ما أُدخل يدويًّا وما سواه من الكتب.

صيغة الكتاب منتظمة: ﴿آخر اللفظ - رقم الآية - الرمز﴾ ثم علّته، مثل «﴿الدين- ٤ - ط﴾ للعدول…».
الرموز: م لازم، ط مطلق، ج جائز، ز مجوَّز، ص مرخَّص، لا ممنوع.
يُطابَق اللفظ بهيكل حروفه (كما في extract_dani.py) داخل الآية المذكورة أولًا (العدّ الكوفي
في ترقيم المحقق)، فإن لم يوجد فبالقرب من الموضع السابق. النقل بلفظه، وكل سطر draft.

الاستعمال: scripts/extract_sajawandi.py [--report] [--src ملف]
"""
import collections, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'scripts'))
from extract_dani import skel, squeeze, surah_words, find, TSV  # noqa: E402

SRC = os.path.join(ROOT, 'data', 'waqf', 'sources', 'sajawandi.json')
KEY = 'sajawandi'
SIGNS = ['لا', 'م', 'ط', 'ج', 'ز', 'ص']
DASH = r'[-–—ـ]'
ORD = {'الأول': 1, 'الأولى': 1, 'الثاني': 2, 'الثانية': 2, 'الثالث': 3, 'الثالثة': 3}
ENTRY = re.compile(r'(﴿)?(?P<f>[^﴾﴿\[\]().،؛:]{1,80}?)\s*' + DASH + r'\s*(?:(?P<n>[٠-٩0-9]{1,3})\s*' + DASH + r'?\s*)?'
                   r'(?:(?P<o>' + '|'.join(sorted(ORD, key=len, reverse=True)) + r'|كذلك)\s*' + DASH + r'?\s*)?'
                   r'(?P<g>' + '|'.join(SIGNS) + r')\s*﴾')
HEAD = re.compile(r'(?m)^\s*\(?\s*سورة\s+[^\s\]\[]+(?:\s+[^\s\]\[]+)?\s*(?:\[[^\]]*\])?\s*\)?\s*$')
DIG = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')


def stream(book):
    """النص كله متصلًا، وبداية كل صفحة فيه: (النص، [(البداية، page_id، الموضع)])."""
    parts, marks, pos = [], [], 0
    for p in sorted(book['pages'], key=lambda p: p['page_id']):
        t = p['text'].replace('\r', '\n') + '\n'
        marks.append((pos, p['page_id'], p['location']))
        parts.append(t)
        pos += len(t)
    return ''.join(parts), marks


def page_at(marks, i):
    lo, hi = 0, len(marks) - 1
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if marks[mid][0] <= i:
            lo = mid
        else:
            hi = mid - 1
    return marks[lo]


def in_ayah(words, frag, ayah, nth=None):
    """آخر كلمة من اللفظ داخل الآية المذكورة (أو ما يمتد إليها من الآية قبلها).
    nth: ترتيب الموضع في الآية إذا تكرر اللفظ فيها («الأول»، «الثاني»…)، وإلا فآخر موضع."""
    target = squeeze(skel(frag))
    if not target:
        return None
    idx = [j for j, w in enumerate(words) if w[0] == ayah]
    if nth:
        hits = [j for j in idx if in_ayah(words[:j + 1], frag, ayah) == j]
        return hits[nth - 1] if len(hits) >= nth else None
    for j in reversed(idx):
        acc = ''
        for k in range(j, max(-1, j - 12), -1):
            acc = words[k][2] + acc
            a = squeeze(acc)
            if len(a) >= len(target):
                if a == target:
                    return j
                break
    return None


def main():
    src = sys.argv[sys.argv.index('--src') + 1] if '--src' in sys.argv else SRC
    book = json.load(open(src, encoding='utf-8'))
    text, marks = stream(book)
    heads = [m.start() for m in HEAD.finditer(text)]
    # ينتهي الكتاب بالإخلاص، ثم يقول: «ولا وقف في المعوذتين إلى آخرهما» (ج3/ص1182)
    if len(heads) != 112 and '--src' not in sys.argv:
        print(f'تنبيه: وُجد {len(heads)} عنوان سورة لا 112', file=sys.stderr)
    sw = surah_words()
    rows, miss, seen = [], [], set()
    for n, h in enumerate(heads, 1):
        end = heads[n] if n < len(heads) else len(text)
        seg = text[h:end]
        words, cursor = sw[n], 0
        ents = list(ENTRY.finditer(seg))
        for x, m in enumerate(ents):
            frag = ' '.join(m.group('f').split()[-5:])
            grade = m.group('g')
            ayah = int(m.group('n').translate(DIG)) if m.group('n') else None
            nth = ORD.get(m.group('o'))
            j = in_ayah(words, frag, ayah, nth) if ayah else None
            if j is None:
                # الرقم مفقود أو مصحَّف: يُقبل أقرب موضع بعد السابق إن لم يبعد عنه أكثر من 3 آيات
                hit = find(words, frag, cursor)
                prev = words[cursor - 1][0] if cursor else 0
                j = hit[0] if hit and words[hit[0]][0] <= prev + 3 else None
            if j is None:
                miss.append((n, ayah, frag, grade))
                continue
            cursor = j + 1
            # النقل: من بداية الموضع إلى ما قبل الموضع التالي، أو آخر جملة في حدود 400 حرف
            qs = m.start() + (0 if m.group(1) else len(m.group('f')) - len(m.group('f').lstrip()))
            qe = ents[x + 1].start() if x + 1 < len(ents) else len(seg)
            quote = ' '.join(seg[qs:qe].split()).rstrip('،, ')
            if len(quote) > 400:
                cut = quote.rfind('.', 0, 400)
                quote = quote[:cut + 1] if cut > m.end() - qs else quote[:400].rsplit(' ', 1)[0] + ' …'
            _, pid, loc = page_at(marks, h + m.start())
            ku, k, _ = words[j]
            key = (n, ku, k, grade)
            if key in seen:
                continue
            seen.add(key)
            rows.append((n, ku, k, grade, quote, loc, pid))
    url = book['source']['url'] + '/{}'
    lines = open(TSV, encoding='utf-8').readlines()
    got = {(str(r[0]), str(r[1]), str(r[2])) for r in rows}
    manual = [l for l in lines if l.startswith(KEY + '\t') and '\tdraft\t' not in l
              and tuple(l.split('\t')[1:4]) not in got]
    keep = [l for l in lines if not l.startswith(KEY + '\t')]
    while keep and not keep[-1].strip():
        keep.pop()
    if '--dry' not in sys.argv:
        with open(TSV, 'w', encoding='utf-8') as fh:
            fh.writelines(keep)
            fh.write('\n')
            fh.writelines(manual)
            for n, ku, k, grade, quote, loc, pid in rows:
                fh.write('\t'.join([KEY, str(n), str(ku), str(k), grade, quote.replace('\t', ' '), loc, str(pid), '',
                                    'draft', url.format(pid)]) + '\n')
    c = collections.Counter(r[3] for r in rows)
    print(f'السجاوندي: {len(rows)} رمزًا في {len({r[0] for r in rows})} سورة {dict(c)}؛ لم يُربط {len(miss)}')
    if '--report' in sys.argv:
        for r in rows[:40]:
            print(*r[:5])
        for x in miss:
            print('لم يُربط', *x)


if __name__ == '__main__':
    main()
