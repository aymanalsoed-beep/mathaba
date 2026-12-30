#!/usr/bin/env python3
"""قواعد التفسير من «القواعد الحسان لتفسير القرآن» للسعدي (content/library/saadi-hisan/).

لكل قاعدة من الإحدى والسبعين مدخل qaida: نصها كاملًا فقرةً فقرة (paras) بصفحة كل فقرة، والآيات التي مثّل بها فيها
(refs)، فتعرض صفحة الآية الفقرة التي فيها ذكرها. وanchors كل آيات القاعدة، وevidence أول القاعدة (بيانها).

الآية تُعيَّن من عزو الكتاب ﴿…﴾ [السورة: رقم] ويُتحقق منه بمطابقة نصها على المصحف؛ فإن خالف العزو النص ووُجد النص
في موضع واحد أُخذ بالنص (وطُبع في التقرير)، وما لا عزو له يُعيَّن إن كان نصه في موضع واحد من المصحف.

الاستعمال: python3 scripts/qawaid/build.py  ← يكتب content/qawaid/qawaid.json
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, 'scripts', 'links'))
from quran_match import Quran, skel  # noqa: E402

KEY = 'saadi-hisan'
LIB = os.path.join(ROOT, 'content', 'library', KEY)
OUT = os.path.join(ROOT, 'content', 'qawaid')
MAX_QUOTE = 900
MIN_SKEL = 12        # أقل هيكل لنص بلا عزو حتى يُعيَّن موضعه

# تقسيم القواعد في صفحة العلم: من وضع مثابة لا من الكتاب
BABS = {
    'dalalat': [2, 3, 4, 5, 11, 12, 14, 16, 17, 18, 20, 26, 27, 31, 32, 33, 42, 47, 48, 51, 54, 68, 71],
    'tariqa': [1, 6, 7, 8, 9, 10, 13, 21, 22, 23, 28, 29, 39, 40, 50, 57, 58, 59, 60, 66, 67, 70],
    'asma': [19, 30],
}
BAB_OF = {n: b for b, ns in BABS.items() for n in ns}      # وما سواها: hidayat

QUOTE = re.compile(r'﴿([^﴾]+)﴾')
REF = re.compile(r'[\[﴿]\s*([^\]\[﴿﴾\d٠-٩:]+?)\s*(?::|من(?= [٠-٩])|(?=\s*[٠-٩]))\s*([^\]﴾]*[٠-٩][^\]﴾]*)[\]﴾]')
DIGITS = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
# اختلاف أسماء السور وأخطاء الطباعة في العزو
NAMES = {'لأنفال': 'الأنفال', 'لأعراف': 'الأعراف', 'الدهر': 'الإنسان', 'المؤمن': 'غافر', 'حم السجدة': 'فصلت', 'لنجم': 'النجم'}
# مواضع في النسخة الرقمية أو المطبوع لا يستقيم بها النص أو العزو
TEXT_FIX = [
    (8, '\nبالإيمان، قوموا بشكر هذه النعمة، بفعل كذا وترك كذا.', ''),        # سطر من ص٢٨ وقع في آخر ص٢٦
    (9, 'الله عليهم\nفالوجه', 'الله عليهم بالإيمان، قوموا بشكر هذه النعمة، بفعل كذا وترك كذا.\nفالوجه'),
    (9, 'الظاهرة والباطن.', 'الظاهرة والباطنة.'),
    (9, 'تقتضي فهم القيام', 'تقتضي منهم القيام'),
    (12, 'جَاْنٌ', 'جَانٌّ'),
    (12, 'التو حيد', 'التوحيد'),
    (10, 'والله أعلم.\nرحمته.', 'والله أعلم.'),                       # كلمة من ص٣٢ وقعت في آخر ص٣١
    (11, 'وسعة\nفإذا', 'وسعة رحمته.\nفإذا'),
]
REF_FIX = {'[الشمس من ١٨:١٥]': [(92, 15), (92, 16), (92, 17), (92, 18)]}      # الآيات من سورة الليل
# قواعد جُعل أول كلامها عنوانًا في الطبعة، فيُوصل العنوان بأول النص ليتم الكلام
TITLE_IS_TEXT = {46, 47, 53}
# آية القاعدة في عنوانها
TITLE_REFS = {59: '17:9'}


def nm(t):
    return re.sub('[أإآٱ]', 'ا', re.sub('[\u064b-\u0652\u0670]', '', t)).strip()


def surahs(q):
    s = json.load(open(os.path.join(ROOT, 'src/data/quran.json'), encoding='utf-8'))['surahs']
    return {nm(x['name']): x['n'] for x in s}, {x['n']: x['ayat'] for x in s}


def numbers(t):
    """أرقام الآيات في العزو: ١٥١، ١٥٢ | ٨٨-٨٩ | ٧٥/٧٧ | من ٦٢: ٦٤."""
    t = t.translate(DIGITS)
    out = []
    for m in re.finditer(r'(\d+)(?:\s*[-–/:]\s*(\d+))?', t):
        a, b = int(m.group(1)), int(m.group(2) or m.group(1))
        out += range(min(a, b), max(a, b) + 1)
    return out


def paragraphs(pages):
    """فقرات القاعدة متصلةً عبر الصفحات: [(النص، من صفحة، إلى صفحة)]."""
    out = []
    for p, text in pages:
        for line in text.split('\n'):
            line = line.strip()
            if not line:
                continue
            # سطر لم يتم قبله الكلام (فاصلة، أو كلمة بلا علامة وقف) تتمةٌ له
            if out and (line.startswith('[') or not re.search(r'[.:؛!؟﴾\]]$', out[-1][0])):
                out[-1] = (out[-1][0] + ' ' + line, out[-1][1], p)
            else:
                out.append((line, p, p))
    return out


def excerpt(t):
    if len(t) <= MAX_QUOTE:
        return t
    cut = max(t.rfind(c, 0, MAX_QUOTE) for c in '.؛')
    return t[:cut + 1] if cut > MAX_QUOTE // 3 else t[:t.rfind(' ', 0, MAX_QUOTE)] + '…'


def main():
    q = Quran()
    names, count = surahs(q)
    span = {k: (s, e) for k, s, e in zip(q.ids, q.starts, q.starts[1:] + [len(q.text)])}
    report = []

    def hits(k):
        return [m.start() for m in re.finditer(re.escape(k), q.text)]

    def at(k, i):
        """الآيات التي يشملها هيكل k عند الموضع i."""
        a, b = q.where(i), q.where(i + len(k) - 1)
        s, x = map(int, a.split(':'))
        s2, y = map(int, b.split(':'))
        return [(s, n) for n in range(x, y + 1)] if s == s2 else [(s, x)]

    def cited(rule, text):
        found = []
        for m in QUOTE.finditer(text):
            k = max((skel(p) for p in re.split(r'إلى قوله|\.\.\.|…|\*', m.group(1))), key=len)
            r = re.match(r'[\s،,.:]*(?:الآيات|الآية)?[\s،,.:]*' + REF.pattern, text[m.end():])
            if re.match(REF.pattern + '$', m.group(0)) and nm(NAMES.get(m.group(1).split(':')[0].strip(), m.group(1).split(':')[0])) in names:
                continue                                        # عزو طُبع بين قوسي الآية
            fix = next((v for t, v in REF_FIX.items() if text[m.end():].lstrip().startswith(t)), None)
            if fix:
                report.append((rule, 'عزو صُحح', m.group(0)[:50], str(fix)))
                found += fix
                continue
            h = hits(k) if len(k) >= 4 else []
            if r:
                nme = re.sub(r'\s*(من )?(الآية|الآيات|الآيتين|الآيتان)\s*$', '', r.group(1)).strip()
                s = names.get(nm(NAMES.get(nme, nme)))
                ns = [n for n in numbers(r.group(2)) if s and 1 <= n <= count[s]]
                if s and ns:
                    ok = [i for i in h if any((s, n) in at(k, i) for n in ns)]
                    if ok or not h:
                        if not h:
                            report.append((rule, 'نص لم يُطابق', m.group(0)[:70], f'{s}:{ns}'))
                        found += [(s, n) for n in ns]
                        continue
                    if len(h) == 1:
                        report.append((rule, 'العزو يخالف النص', m.group(0)[:70] + ' ' + r.group(0).strip(), f'→ {at(k, h[0])}'))
                        found += at(k, h[0])
                        continue
                    same = [i for i in h if at(k, i)[0][0] == s]
                    report.append((rule, 'العزو يخالف النص، والنص متكرر', m.group(0)[:70] + ' ' + r.group(0).strip(), f'→ {[at(k, i) for i in (same or h)][:4]}'))
                    if len(same) == 1:
                        found += at(k, same[0])
                    continue
                report.append((rule, 'عزو لم يُقرأ', r.group(0), ''))
            if len(h) == 1 and len(k) >= MIN_SKEL:
                found += at(k, h[0])
        return sorted(set(found))

    # صفحات الكتاب إلى قواعد
    rules, cur = [], None
    for x in json.load(open(os.path.join(LIB, '1.json'), encoding='utf-8')):
        for part in re.split(r'(?=^## )', x['t'], flags=re.M):
            m = re.match(r'## (القاعدة [^:\n]+):\s*([^\n]+)\n?', part)
            if m:
                cur = {'title': m.group(2).strip().rstrip(':'), 'ord': m.group(1), 'pages': []}
                rules.append(cur)
                part = part[m.end():]
            if cur is not None and part.strip():
                cur['pages'].append((int(x['p']), part))
    assert len(rules) == 71, len(rules)

    out = []
    for n, r in enumerate(rules, 1):
        for k, a, b in TEXT_FIX:
            if k == n:
                assert any(a in t for _, t in r['pages']), (k, a)
                r['pages'] = [(p, t.replace(a, b)) for p, t in r['pages']]
        paras = []
        for text, p1, p2 in paragraphs(r['pages']):
            if n == 71 and text.startswith('والحمد الله الذي بنعمته'):
                break                                           # خاتمة الكتاب
            refs = cited(n, text)
            if n in TITLE_IS_TEXT and not paras:
                text = r['title'] + ('' if text.startswith('،') else ' ') + text
            paras.append({'t': text, 'p': f'ص{p1}' + (f'–{p2}' if p2 != p1 else ''),
                          **({'refs': [f'{s}:{a}' for s, a in refs]} if refs else {})})
        if n in TITLE_REFS:
            paras[0]['refs'] = sorted({TITLE_REFS[n], *paras[0].get('refs', [])})
        anchors = sorted({tuple(map(int, x.split(':'))) for y in paras for x in y.get('refs', [])})
        # بيان القاعدة: فقراتها الأولى حتى يستقيم الكلام
        head, k = paras[0]['t'], 1
        while len(head) < 160 and k < len(paras):
            head += '\n' + paras[k]['t']
            k += 1
        out.append({
            'id': f'qaida-{n}', 'kind': 'qaida', 'n': n, 'title': f"{r['ord']}: {r['title']}", 'status': 'draft',
            'bab': BAB_OF.get(n, 'hidayat'),
            'anchors': [{'s': s, 'a': a, 'role': 'main'} for s, a in anchors],
            'evidence': [{'book': KEY, 'loc': paras[0]['p'], 'text': excerpt(head), 'verified': True}],
            'paras': paras,
        })
    os.makedirs(OUT, exist_ok=True)
    with open(os.path.join(OUT, 'qawaid.json'), 'w', encoding='utf-8') as fh:
        json.dump(out, fh, ensure_ascii=False, indent=1)
        fh.write('\n')
    for x in report:
        print('  ؟', *x, sep=' | ')
    al = {(x['s'], x['a']) for e in out for x in e['anchors']}
    print(f"{len(out)} قاعدة، {len(al)} آية في {len({s for s, _ in al})} سورة، {sum(len(e['anchors']) for e in out)} صلة")
    print('بلا مواضع:', [e['n'] for e in out if not e['anchors']])


if __name__ == '__main__':
    main()
