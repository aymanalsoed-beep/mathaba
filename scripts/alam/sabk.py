#!/usr/bin/env python3
"""يبني تراجم «أعلام» المسبوكة (data/tarajim/<معرّف>.json) من مواصفة مختصرة، فلا يُكتب نقل باليد.

الاستعمال: python3 -I scripts/alam/sabk.py <مواصفة.txt> --src <مجلد ملفات الكتب <رقم الشاملة>.json> [--ocr <مجلد ocr-vN.json>]

كل نقل يُعيَّن بأول كلماته وآخرها، فيُستخرج نصه من ملف الكتاب نفسه ومعه موضعه المطبوع وصفحته في الشاملة، ويتوقف
البناء إن لم يوجد النص أو تكرر أوله قبل آخره. و«غاية النهاية» نصها من ط الخانجي (data/ghaya/ghaya.json) وموضعها من طبعة
دار اللؤلؤة، وسطور ~ تثبت ما قُرئ على صورة طبعة دار اللؤلؤة مخالفًا لط الخانجي.

المواصفة، ولكل ترجمة:
  @p0254 2091            معرّف العلم ورقم ترجمته في الغاية (وبعده صفحته في كل كتاب لم يلحقه build_ziyadat: 10906=13185)
                         ومن ليس في الغاية فمكان رقمه «-»: @p0156 - 10906=1931
  slug: / name: (وإن تُركا فاسم السجل) / full: / born: / died: / death: / roles: (بينها |)
  ~ لفظ الخانجي => لفظ اللؤلؤة
  # الشيوخ                عنوان قسم
  G أول النقل … آخره      نقل من الغاية (G) أو من كتاب برقمه في الشاملة، و++ بين نقلين متفرقين
  G@572 أول … آخر         صفحة اللؤلؤة مثبتة باليد إن أخطأها الحساب (أو G@571-572، أو G@1/651 بالجزء إن خلت الترجمة من موضعها)
  G قال تلميذه: > أول … آخر   بتمهيد غير «قال فلان:»
  ? سنة المولد            مسألة خلاف، وتحتها سطورها:  - 9788 «سنة…» … » | تعليق
"""
import functools, glob, html, json, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import build_marifa as M  # noqa: E402
import build_ziyadat as Z  # noqa: E402

arg = lambda k, d=None: sys.argv[sys.argv.index(k) + 1] if k in sys.argv else d
SRC, OCR = arg('--src'), arg('--ocr')
OUT = os.path.join(M.ROOT, 'data', 'tarajim')
NOTE = ('ترجمة مسبوكة: كل فقرة معها مواضعها في كتب التراجم (c: [الكتاب، الموضع، رقم صفحة الشاملة]). ما بين «» نقل بلفظه، '
        'استخرجه scripts/alam/sabk.py من نص الكتاب نفسه. ما اختلفت فيه الكتب يُذكر بأقواله. لا يُكتب شيء بلا مصدر.')
KUTUB = {m[1]: (m[2], m[3], int(m[4])) for m in re.finditer(
    r"(\d+): \['([^']+)', '([^']+)', (\d+)\]", open(os.path.join(M.ROOT, 'packages/mushaf/lib/ziyadat.ts'), encoding='utf-8').read())}
KUTUB.update({'8349': ('معرفة القراء الكبار', 'الذهبي', 748), '12288': ('الاستيعاب في معرفة الأصحاب', 'ابن عبد البر', 463),
              '1110': ('أسد الغابة في معرفة الصحابة', 'عز الدين ابن الأثير', 630)})
GH = '12040'
AR = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')
TK = re.compile('[\u064b-\u0652\u0640]')
MARK = re.compile(r'\[\^\d+\]|\(\^[٠-٩]+\)|(?<=[\u0621-\u064a])[٠-٩]{1,2}(?![٠-٩])|[«(\[]\s*[*٠-٩]{1,3}\s*[»)\]]')
SYM = re.compile(r'"(?:مب|غا|[نتجحكسفعصض])(?: (?:مب|غا|[نتجحكسفعصض]))*" ?')
_b = {}


def clean(t):
    t = MARK.sub('', TK.sub('', html.unescape(re.sub(r'<[^>]+>', '', t))))
    return re.sub(r'(?<=[\u0600-\u06ff])\)(?=\s*(?:\n|$))', '', t) if t.count(')') != t.count('(') else t


def pages(b):
    """[نص كل صفحة بلا حواشٍ] ومواضعها المطبوعة"""
    if b not in _b:
        raw = json.load(open(os.path.join(SRC, b + '.json'), encoding='utf-8'))
        pr = next((v for d in raw.values() if isinstance(d, dict) for v in d.values()
                   if isinstance(v, dict) and v and re.match(r'.*,\S', str(next(iter(v))))), {})
        at = {i: f"{p['vol']},{p['page']}" for i, p in enumerate(raw['pages'], 1) if p.get('vol') and p.get('page')}  # لصفحات خلا منها الفهرس
        _b[b] = ([clean(p['text'].split('_________')[0]) for p in raw['pages']], {**at, **{v: k for k, v in pr.items()}})
    return _b[b]


fold = lambda s: re.sub('[^\u0621-\u064a٠-٩]', '', TK.sub('', s)).translate(str.maketrans('أإآىةؤئ', 'ااايهوي'))


@functools.lru_cache(maxsize=16)
def index(t):
    """حروف النص وحدها ومع كل حرف موضعه"""
    s, at = [], []
    for i, c in enumerate(t):
        f = fold(c)
        if f:
            s.append(f); at.append(i)
    return ''.join(s), at


def cut(t, a, z, who):
    s, at = index(t)
    i = s.find(fold(a))
    if i < 0:
        raise SystemExit(f'{who}: لا يوجد «{a}»')
    j = s.find(fold(z), i) if z else i
    if j < 0:
        raise SystemExit(f'{who}: لا يوجد آخره «{z}» بعد «{a}»')
    e = j + len(fold(z or a)) - 1
    e = at[e] + 1
    for o, c in ('()', '«»', '[]', '﴿﴾'):  # قوس فُتح في النقل يُغلق معه
        if t[at[i]:e].count(o) > t[at[i]:e].count(c) and t[e:e + 1] == c:
            e += 1
    m = re.match('[ ]?(?:-[\ufd40-\ufd4f\ufdf0-\ufdfb]-|[\ufd40-\ufd4f\ufdf0-\ufdfb])', t[e:])  # صيغة الصلاة والترضي بعد آخر كلمة
    return at[i], e + (m.end() if m else 0)


def tidy(t):
    lines = [re.sub(r'\s+', ' ', re.sub(r'\[\s*\]', '', x)).strip() for x in t.split('\n')]  # [] موضع رقم حاشية محذوف
    out = ''
    for x in filter(None, lines):
        v = re.search(r'\.\.\.|…', x)
        x = x.strip('() ') if v else x
        out += ('' if not out else ' / ' if v or prev else ' ') + x
        prev = v
    return re.sub(r'\s+([،.؛:])', r'\1', out).strip(' ،؛:').replace('«', '“').replace('»', '”')


class Person:
    def __init__(s, pid, gid, extra):
        s.pid, s.g, s.at = pid, None if gid == '-' else GHAYA[gid], extra
        s.fix = []
        if gid == '-':  # ليس من أهل الغاية، فتراجمه من غيرها ولا أصل لها
            return
        for m in MARIFA:
            if m.get('g') == gid:
                s.at.setdefault('8349', m['s'])
        f = os.path.join(Z.OUT, f'{(max(1, int(re.match(r"[0-9]+", gid)[0])) - 1) // 100 + 1}.json')
        for z in json.load(open(f, encoding='utf-8')).get(gid, []) if os.path.exists(f) else []:
            s.at.setdefault(str(z['k']), z['s'])

    def text(s, b):
        if b == 'G':
            t = clean(SYM.sub('', s.g['t']))
            for a, z in s.fix:
                if t.count(a) != 1:
                    raise SystemExit(f'{s.pid}: التصويب «{a}» ورد {t.count(a)} مرة')
                t = t.replace(a, z)
            return t, None
        P, _ = pages(b)
        if b not in s.at:
            raise SystemExit(f'{s.pid}: صفحة الكتاب {b} غير معروفة')
        o, off = '', []
        for i in range(s.at[b], min(s.at[b] + 60, len(P) + 1)):
            off.append((len(o), i)); o += P[i - 1] + '\n'
        return o, off

    def quote(s, b, a, z):
        """النص ومواضعه"""
        t, off = s.text(b)
        i, j = cut(t, a, z, f'{s.pid} {b}')
        q = tidy(t[i:j])
        if b == 'G':
            return q, s.ghaya_cites(q, i / len(t), j / len(t))
        _, pr = pages(b)
        got = [p for k, (o, p) in enumerate(off) if o < j and (off[k + 1][0] if k + 1 < len(off) else 1e9) > i]
        got = [p for p in got if fold(t[max(i, dict((p, o) for o, p in off)[p]):min(j, next((o for o, x in off if x == p + 1), 10**9))])]
        out = []
        for p in got:
            l = pr.get(p, '')
            v, _, n = l.partition(',')
            out.append([b, ((f'ج{v}/' if v.isdigit() else f'{v}/') if v and v.strip('0') and len(VOLS(b)) > 1 else '') + f'ص{n}', p])
        return q, out

    def ghaya_cites(s, q, fa, fz):
        w = [fold(x) for x in q.split() if fold(x)]
        v, p0 = (s.g.get('q') or '/').split('/')
        kp = khanji(s.g['s'], w)
        if not p0 or v not in OC:
            return [['ghaya', f"ط الخانجي ج{s.g['v']}/ص{pages(GH)[1].get(k, '').split(',')[-1]}", k] for k in kp]
        hi = NEXT.get(str(s.g['i']), (v, int(p0) + 1))
        hi = hi[1] if hi[0] == v else int(p0) + 1
        a, z = locate(v, int(p0), hi, w[:12], fa), locate(v, int(p0), hi, w[-12:], fz)
        z = max(a, z)
        return [['ghaya', f'ج{v}/ص{p}', kp[0] if p == a else kp[-1]] for p in range(a, z + 1)]


VOLS = lambda b: {str(k).split(',')[0] for k in pages(b)[1].values()}


def khanji(s0, w):
    P, _ = pages(GH)
    s, a = '', []
    for i in range(s0, min(s0 + 12, len(P) + 1)):
        x = fold(SYM.sub('', P[i - 1])); a.append((len(s), i)); s += x
    pos = []
    for ws in (w[:4], w[-4:]):
        k = s.find(''.join(ws), pos[0] if pos else 0)
        pos.append(k if k >= 0 else (pos[0] if pos else 0))
    f = lambda k: [i for o, i in a if o <= k][-1]
    return list(range(f(pos[0]), max(f(pos[0]), f(pos[1])) + 1))


def locate(v, p0, hi, w, frac):
    """صفحة اللؤلؤة التي فيها أكثر هذه الكلمات من p0 إلى hi (أول الترجمة التالية)، ويُرجَّح ما قرب من موضعها في الترجمة"""
    w = list(dict.fromkeys(w))
    ex = p0 + frac * (hi - p0) - .4 * (hi > p0)
    best = (-99, p0)
    for p in range(p0, min(max(p0, hi), len(OC[v])) + 1):
        toks = OCW(v, p)
        sc = sum(1 for x, y in zip(w, w[1:]) if (x + y) in toks) * 2 + sum(1 for x in w if len(x) > 3 and x in toks)
        sc -= 8 * abs(p - ex)
        if sc > best[0]:
            best = (sc, p)
    return best[1]


_o = {}


def OCW(v, p):
    if (v, p) not in _o:
        _o[v, p] = fold(OC[v][p - 1])
    return _o[v, p]


GHAYA = {str(x['i']): x for x in json.load(open(M.GHAYA, encoding='utf-8'))['items']}
MARIFA = json.load(open(M.OUT, encoding='utf-8'))['items']
_q = [(i, x['q'].split('/')) for i, x in GHAYA.items() if x.get('q')]
NEXT = {i: (q[0], int(q[1])) for (i, _), (_, q) in zip(_q, _q[1:])}
OC = {re.search(r'v(\d)', f)[1]: json.load(open(f, encoding='utf-8'))['pages'] for f in glob.glob(os.path.join(OCR, 'ocr-v*.json'))} if OCR else {}


def src(P, b, cites):
    ls = [c[1] for c in cites]
    rng = lambda: (lambda a: a[0] if a[0] == a[-1] else f"{a[0]}–{re.sub(r'.*ص', '', a[-1])}")(sorted(set(ls), key=lambda l: [int(x) for x in re.findall(r'\d+', l)]))
    if b == 'ghaya':
        g = P.g
        return {'title': 'غاية النهاية في أسماء رجال القراءات أولي الرواية', 'edition': 'ت أبي إبراهيم عمرو بن عبد الله، دار اللؤلؤة',
                'author': 'ابن الجزري', 'death': 833, 'shamela': 12040, 'where': f"{rng()}، الترجمة {str(g.get('n') or int(str(g['i']).rstrip('abcd'))).translate(AR)}",
                'link_note': f"الرابط إلى الترجمة في طبعة برجستراسر (الخانجي) في الشاملة ج{g['v']}/ص{g['p']}، لأن طبعة دار اللؤلؤة ليست فيها."}
    t, a, d = KUTUB[b[1:]]
    return {'title': t, 'author': a, 'death': d, 'shamela': int(b[1:]), 'where': rng()}


ERR = []
NAMES = {p['id']: p['name'] for p in json.load(open(os.path.join(M.ROOT, 'data', 'core', 'persons.json'), encoding='utf-8'))['persons']}


def build(P, meta, secs, khil):
    sijill = P.pid[0] == 'p'  # من ليس في السجل معرّفه g ثم رقم ترجمته في الغاية، وملفه في data/tarajim/ghaya
    meta.setdefault('name', NAMES.get(P.pid, '') if sijill else P.g.get('h', ''))
    meta.setdefault('slug', meta['name'].replace(' ', '-') if sijill else '')
    used = {}
    def cites(body):
        b, rest = body.split(None, 1)
        b, _, at = b.partition('@')
        k = 'ghaya' if b == 'G' else 'k' + b  # مفتاح يبدأ بحرف حتى يحفظ JSON ترتيبه
        qs, cs = [], []
        for seg in rest.split('++'):
            a, _, z = seg.partition('…')
            try:
                q, c = P.quote(b, a.strip(), z.strip())
            except SystemExit as e:  # تُجمع الأخطاء كلها ثم يتوقف البناء
                ERR.append(str(e)); q, c = '', [[k, 'ص0', 0]]
            if at:  # صفحة اللؤلؤة كما قُرئت على صورتها
                v, _, at = at.rpartition('/')
                p = [int(x) for x in at.split('-')]
                if v:
                    c = [[x[0], f'ج{v}/ص0', x[2]] for x in c]
                c = [[c[0][0], re.sub(r'ص.*', f'ص{x}', c[0][1]), c[0 if x == p[0] else -1][2]] for x in range(p[0], p[-1] + 1)]
            qs.append(q); cs += [x for x in c if x not in cs]
        cs = [[k, *x[1:]] for x in cs]
        used.setdefault(k, []).extend(cs)
        return b, qs, cs
    out = []
    for h, ls in secs:
        ps = []
        for ln in ls:
            b, rest = ln.split(None, 1)
            lead = None
            if '>' in rest:
                lead, rest = (x.strip() for x in rest.split('>', 1))
            _, qs, cs = cites(f'{b} {rest}')
            b = b.split('@')[0]
            who = 'ابن الجزري' if b == 'G' else KUTUB[b][1]
            ps.append({'t': (lead if lead is not None else f'قال {who}:') + ' «' + '»، «'.join(qs) + '».', 'c': cs})
        if ps:  # ما كان كله خلافًا يظهر في جدول الخلاف وحده
            out.append({'h': h, 'p': ps})
    kh = []
    for h, ls in khil:
        rows = []
        for ln in ls:
            body, _, n = ln.partition('|')
            _, qs, cs = cites(body.strip())
            r = {'q': '«' + '»، «'.join(qs) + '»'}
            if n.strip():
                r['n'] = n.strip()
            rows.append({**r, 'c': cs})
        kh.append({'h': h, 'rows': rows})
    if ERR:
        return
    d = {'_note': NOTE, 'id': P.pid, 'slug': meta['slug'], 'name': meta['name'], 'full_name': meta['full']}
    for k in ('born', 'died'):
        if meta.get(k):
            d[k] = meta[k]
    d['death'] = int(meta['death']) if meta.get('death') else None
    d['roles'] = [x.strip() for x in meta['roles'].split('|')]
    d.update(status='draft', **({'base': 'ghaya'} if P.g else {}), sources={k: src(P, k, c) for k, c in used.items()}, sections=out)
    if kh:
        d['khilaf'] = kh
    f = os.path.join(OUT, P.pid + '.json') if sijill else os.path.join(OUT, 'ghaya', P.pid[1:] + '.json')
    os.makedirs(os.path.dirname(f), exist_ok=True)
    open(f, 'w', encoding='utf-8').write(json.dumps(d, ensure_ascii=False, indent=1) + '\n')
    print(P.pid, d['name'], '|', sum(len(x['p']) for x in out), 'فقرة |', len(used), 'كتب |', d['sources']['ghaya']['where'] if 'ghaya' in d['sources'] else '')


def main(path):
    P = None
    for ln in open(path, encoding='utf-8').read().split('\n') + ['@']:
        ln = ln.strip()
        if ln.startswith('@'):
            if P:
                build(P, meta, secs, khil)
            if len(ln) > 1:
                p = ln[1:].split()
                P, meta, secs, khil = Person(p[0], p[1], {x.split('=')[0]: int(x.split('=')[1]) for x in p[2:]}), {}, [], []
        elif not ln or ln.startswith('//'):
            pass
        elif ln.startswith('~'):
            P.fix.append(tuple(x.strip() for x in ln[1:].split('=>')))
        elif ln.startswith('#'):
            secs.append((ln[1:].strip(), []))
        elif ln.startswith('?'):
            khil.append((ln[1:].strip(), []))
        elif ln.startswith('- '):
            khil[-1][1].append(ln[2:])
        elif re.match(r'(slug|name|full|born|died|death|roles):', ln):
            k, _, v = ln.partition(':'); meta[k] = v.strip()
        else:
            secs[-1][1].append(ln)
    if ERR:
        raise SystemExit('\n'.join(ERR))


if __name__ == '__main__':
    main(sys.argv[1])
