#!/usr/bin/env python3
"""ينقل ما صُحّح على صور طبعة دار اللؤلؤة إلى نص «غاية النهاية» المعروض: data/ghaya/tashih.json.

المصدر سطور ~ في مواصفات التراجم المسبوكة (scripts/alam/sabk.py): «~ لفظ الخانجي => لفظ اللؤلؤة». نص ghaya.json يبقى
على لفظ الخانجي كما هو، والتصحيح يُطبَّق عند العرض (packages/mushaf/lib/ghaya.ts).
الاستعمال: python3 -I scripts/alam/ghaya_tashih.py <مجلد المواصفات> [--fahs]

الناتج {معرّف الترجمة: {c: [[الموضع في النص الخام، طول ما يُستبدل، اللفظ الجديد، لفظ الخانجي]…]، h: الاسم إن تغير، d: سنة الوفاة إن تغيرت}}،
وعلامة ¶ في اللفظ الجديد أول ترجمة سقطت من طبعة الخانجي كلها، تُعرض فقرة مستقلة.
ومع كل ترجمة n طول نصها الخام، فيتوقف البناء إن أُعيد توليد ghaya.json وتغيّر النص ولم يُعد تشغيل هذا الملف.
"""
import difflib, glob, json, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from build_ghaya import death  # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
SYM = re.compile(r'"(?:مب|غا|[نتجحكسفعصض])(?: (?:مب|غا|[نتجحكسفعصض]))*" ?')
TK = re.compile('[\u064b-\u0652\u0640]')
MARK = re.compile(r'\[\^\d+\]|\(\^[٠-٩]+\)|(?<=[\u0621-\u064a])[٠-٩]{1,2}(?![٠-٩])|[«(\[]\s*[*٠-٩]{1,3}\s*[»)\]]')
NOTE = re.compile(r'\[\^\d+\]')
FN = {'بن', 'ابن', 'أبو', 'أبي', 'بالاحتياطي'}  # ألفاظ إعرابها من سياق النص، فلا تُنقل إلى العنوان


def words(s):
    return [(m[0], m.start(), m.end()) for m in re.finditer(r'\S+', s)]


def clean(raw):
    """النص المنظف كما يراه sabk.py، ومع كل حرف موضعه في الخام"""
    t, at = raw, list(range(len(raw)))
    for rx in (SYM, TK, MARK):
        keep, last = [], 0
        for m in rx.finditer(t):
            keep += range(last, m.start()); last = m.end()
        keep += range(last, len(t))
        t, at = ''.join(t[i] for i in keep), [at[i] for i in keep]
    return t, at


def specs(d):
    out, cur = {}, None
    for f in sorted(glob.glob(os.path.join(d, '[0-9]*.txt'))):
        for l in open(f, encoding='utf-8'):
            m = re.match(r'@(\S+)(?: (\S+))?', l)
            if m: cur = m[2] or m[1]
            elif l.startswith('~') and '=>' in l:
                a, b = (x.strip() for x in l[1:].split('=>', 1))
                if (a, b) not in out.setdefault(cur, []): out[cur].append((a, b))
    return out


def edits(raw, fixes, who):
    """[(موضع، نهاية، جديد، قديم)] في النص الخام، على أصغر قدر من الكلمات"""
    t, at = clean(raw)
    cells = [(c, p) for c, p in zip(t, at)]  # الموضع None لما أُدخل
    got = []
    for a, b in fixes:
        s = ''.join(c for c, _ in cells)
        ix = [k for k, (c, _) in enumerate(cells) if c]  # خلايا الحذف لا حرف فيها
        sl = lambda a, z: cells[ix[a]:ix[z - 1] + 1]
        i = s.find(a)
        if s.count(a) != 1:
            print(f'{who}: «{a}» ورد {s.count(a)} مرة'); continue
        # يُمد الموضع إلى حدود الكلمات
        i0, j0 = i, i + len(a)
        while i0 and not s[i0 - 1].isspace(): i0 -= 1
        while j0 < len(s) and not s[j0].isspace(): j0 += 1
        old, new = s[i0:j0], s[i0:i] + b + s[i + len(a):j0]
        W, V = words(old), words(new)
        pieces = []
        for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, [w[0] for w in W], [w[0] for w in V], False).get_opcodes():
            if op == 'equal':
                pieces += sl(i0 + W[i1][1], i0 + W[i2 - 1][2]) + [(' ', 'S')]
                continue
            seg = sl(i0 + W[i1][1], i0 + W[i2 - 1][2]) if i2 > i1 else []
            txt = ' '.join(v[0] for v in V[j1:j2])
            pieces += [('\0' + json.dumps([txt, [c for c in seg]], ensure_ascii=False), None), (' ', 'S')]
        # يُبنى الناتج: ما لم يتغير بخلاياه، وما تغير بخلايا جديدة تحمل ما حلّت محله
        out = []
        for c, p in pieces[:-1]:
            if p is None:
                txt, seg = json.loads(c[1:])
                tag = ('N', len(got)); got.append((txt, seg))
                out += [(ch, tag) for ch in txt] or [('', tag)]
            elif p == 'S': out.append((' ', 'S'))
            else: out.append((c, p))
        cells[ix[i0]:ix[j0 - 1] + 1] = out
    want = ''.join(c for c, _ in cells)
    # الخلايا الجديدة المتتابعة تعديل واحد يحل محل ما بين الموضعين الخامين المحيطين بها
    res, k = [], 0
    while k < len(cells):
        if not isinstance(cells[k][1], tuple): k += 1; continue
        z = k
        while z < len(cells) and (not isinstance(cells[z][1], int)): z += 1
        while z > k and cells[z - 1][1] == 'S': z -= 1
        prev = next((cells[x][1] for x in range(k - 1, -1, -1) if isinstance(cells[x][1], int)), -1)
        nxt = next((cells[x][1] for x in range(z, len(cells)) if isinstance(cells[x][1], int)), len(raw))
        new = re.sub(' +', ' ', ''.join(c for c, _ in cells[k:z])).strip()
        res.append([prev + 1, nxt, new])
        k = z
    out = []
    for a, z, new in res:
        # التشكيل الذي يلي آخر حرف قبله من الكلمة السابقة، والفراغ يبقى خارج التعديل، والرموز التي قبل ما بعده تبقى
        while a < z and TK.match(raw[a]): a += 1
        while a < z and (m := NOTE.match(raw, a)): a = m.end()
        seg = raw[a:z]
        m = re.search(r'(?:\s*"(?:مب|غا|[نتجحكسفعصض])(?: (?:مب|غا|[نتجحكسفعصض]))*" ?)+$', seg)
        if m: z = a + m.start()
        while a < z and raw[a].isspace(): a += 1
        while z > a and raw[z - 1].isspace(): z -= 1
        old = raw[a:z]
        tail = ''.join(NOTE.findall(old))
        # رموز الكتب داخل الموضع تبقى في مكانها: «و"ك" عمرو» => «و"ك" عمر»
        mid = SYM.findall(NOTE.sub('', old))
        if mid:
            m = re.fullmatch(r'(و?)("[^"]+") ?([^"]+)', NOTE.sub('', old).strip())
            if len(mid) == 1 and m and new:
                if m[1] and new.startswith('و'): new = f'و{m[2]} {new[1:]}'
                elif (w := new.split(' ', 1))[0] == 'عن' and len(w) == 2: new = f'عن {m[2]} {w[1]}'
                else: new = f'{m[2]} {new}'
            if '--fahs' in sys.argv: print(f'{who}: رمز {mid} «{old}» => «{new}»')
        old = re.sub(r'\s+', ' ', NOTE.sub('', old)).strip()
        if TK.sub('', old) == new and not tail: continue
        # لفظ أُدخل ولم يحل محل شيء، أو حُذف: يُضبط الفراغ
        ins = new + tail
        if a == z and new:
            if a and not raw[a - 1].isspace(): ins = ' ' + ins
            elif a < len(raw) and not raw[a].isspace(): ins += ' '
        out.append([a, z - a, ins.replace(' ¶', '\n').replace('¶', '\n'), old])
    # تحقق: النص الخام بعد التصحيح إذا نُظّف وافق النص المنظف بعد التصحيح
    r = raw
    for a, l, new, _ in reversed(out): r = r[:a] + new + r[a + l:]
    sq = lambda x: re.sub(r'\s+', ' ', x).strip()
    x, y = sq(clean(r)[0]), sq(want.replace('¶', ' '))
    if x != y:
        k = next((k for k, (p, q) in enumerate(zip(x, y)) if p != q), min(len(x), len(y)))
        print(f'{who}: خالف التحقق «{x[max(0, k - 30):k + 30]}» «{y[max(0, k - 30):k + 30]}»')
    return out


def main():
    items = json.load(open(os.path.join(ROOT, 'data/ghaya/ghaya.json'), encoding='utf-8'))['items']
    by, S, out, n = {x['i']: x for x in items}, specs(sys.argv[1]), {}, 0
    for x in items:
        if x['i'] not in S: continue
        E = edits(x['t'], S[x['i']], x['i'])
        if not E: continue
        t, off = x['t'], 0
        for a, l, new, _ in reversed(E): t = t[:a] + new.split('\n')[0] + t[a + l:]  # بلا ما زيد من تراجم
        r = {'n': len(x['t']), 'c': E}
        # الاسم في العنوان: ما صُحح من ألفاظه في أول الترجمة
        h = x.get('h', '')
        for a, l, new, old in E:
            o, w = TK.sub('', old).strip('،. '), NOTE.sub('', new).strip('،. ')
            w = w.split(':')[0]
            m = re.search(rf'(?<!\S){re.escape(o)}(?![\u0621-\u064a])', TK.sub('', x['t'])) if o else None
            first = m and m.start() == len(TK.sub('', x['t'][:a]))  # أول ورود اللفظ، لا «وقيل: …» بعده
            if a < 160 and first and o and w and not FN & {*o.split(), *w.split()} and w[0] != 'و' and len(re.findall(rf'(?<!\S){re.escape(o)}(?!\S)', h)) == 1:
                h = re.sub(rf'(?<!\S){re.escape(o)}(?!\S)', w, h)
        if h != x.get('h', ''): r['h'] = h
        d = death(t)
        if d != death(x['t']) and x['k'] == 't': r['d'] = d or 0
        out[x['i']] = r; n += len(E)
        if '--fahs' in sys.argv:
            for a, l, new, old in E: print(x['i'], '|', x['t'][max(0, a - 25):a].replace('\n', '/'), f'⟦{old} ⇐ {new}⟧', x['t'][a + l:a + l + 20].replace('\n', '/'))
            if 'h' in r: print('  اسم', x.get('h'), '⇐', h)
            if 'd' in r: print('  وفاة', x.get('d'), '⇐', d)
    for i in S:
        if i not in by: print('ليس في الغاية', i)
    with open(os.path.join(ROOT, 'data/ghaya/tashih.json'), 'w', encoding='utf-8') as f:
        f.write('{\n' + ',\n'.join(json.dumps(k) + ':' + json.dumps(v, ensure_ascii=False, separators=(',', ':')) for k, v in out.items()) + '\n}\n')
    print('تراجم', len(out), 'تصحيحات', n)


if __name__ == '__main__':
    main()
