# يستخرج نقلًا حرفيًا لكل موضع في فهرس ابن العربي (c*.py): أول كلامه في الآية من الصفحة نفسها،
# ونقلًا من الكيا الهراسي إن تكلّم على الآية نفسها. النص من «تراث» بلا تشكيل ولا حواشي المحقق.
# الناتج: scripts/ahkam/cq.tsv (أعمدة مفصولة بـTab: الكتاب، المفتاح، الموضع، النص) يقرؤه build.py؛
# وكل نقل يطابق نص صفحته حرفًا حرفًا يُعلَّم في vok.txt فيظهر «روجع على النص».
# تشغيل: python3 scripts/ahkam/quotes.py   (يحتاج api.turath.io، والصفحات تُحفظ في .cache/turath/)
import glob, os, re, sys
D = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(D))
sys.path.insert(0, D); sys.path.insert(0, os.path.dirname(D))
from fetch_books import fetch_page  # noqa: E402
from match import load, find, nz  # noqa: E402

IA, KIYA = 1464, 23582
TASHKEEL = re.compile(r'[ؐ-ًؚ-ٰٟۖ-ۭـ]')
TITLE = re.compile(r'<span[^>]*data-type=["\']?title["\']?[^>]*>(.*?)</span>', re.S)
FOOT = re.compile(r'\n?_{4,}[\s\S]*$')
MARK = re.compile(r'\s*«[٠-٩0-9]+»')
AR = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')


def plain(t):
    t = FOOT.sub('', t or '')
    t = MARK.sub('', t)
    t = TASHKEEL.sub('', t)
    return re.sub(r'[ \t]+', ' ', t)


def page(bid, i):
    d = fetch_page(bid, i)
    return plain(d['text']), d['meta']


def loc(meta): return f"ج{meta['vol']}/ص{meta['page']}"


def pick(text, lo=110, hi=330):
    """جملة أو جملتان من أول النص، تنتهي عند نقطة أو فاصلة منقوطة أو آخر السطر."""
    text = text.strip()
    if len(text) <= hi and len(text) >= 40:
        m = re.search(r'[.؛]\s|\n', text[lo:])
        return text[:lo + m.start() + 1].strip() if m else text
    m = re.search(r'[.؛](?=\s)|\n', text[lo:hi])
    if m: return text[:lo + m.start() + 1].strip().rstrip('\n')
    cut = max(text.rfind('،', 0, hi), text.rfind('؛', 0, hi))
    if cut < lo: cut = text.rfind(' ', 0, hi)
    return text[:cut].strip()


def tidy_q(q):
    q = re.sub(r'\s*\n\s*', ' ', q).strip().lstrip('،:؛.- ')
    q = q.rstrip('،:؛ ')
    # لا ينتهي النقل بفعل قول ينتظر مقوله
    if re.search(r'(?:^| )(?:[فو]?قال|[فو]?قالت|[فو]?قالوا|يقول|[فو]?قيل|فقال له)$', q):
        k = max(q.rfind('.'), q.rfind('؛'), q.rfind('،'))
        q = q[:k].rstrip('،:؛ ') if k > 40 else ''
    return q


HEAD = re.compile(r'(?:الآية|الآيتان|الآيات) [^\n:﴿]{0,60}?قوله تعالى|قوله تعالى')
NEXT = re.compile(r'\n\s*(?:\[?الآية|\[?الآيتان|\[?الآيات|\[?سورة) ')


def ia_quote(s, pid, frag):
    """أول كلام ابن العربي في الآية: من «المسألة الأولى» إن وُجدت، وإلا مما بعد نص الآية."""
    t1, m1 = page(IA, pid)
    t2, m2 = page(IA, pid + 1)
    t1, t2 = (TITLE.sub(lambda m: '\n' + m.group(1).strip('[]') + '\n', x) for x in (t1, t2))
    t = t1 + '\n' + t2; cut = len(t1) + 1
    want = nz(frag.split('|')[0].lstrip('#0123456789 '))[:12]
    pos = None
    if frag == '*':
        m = re.search(r'(?:^|\n)سورة [^\n]*\n', t)
        if m: pos = m.end()
    else:
        for m in HEAD.finditer(t):
            if nz(t[m.end():m.end() + 80]).startswith(want[:10]): pos = m.end(); break
    if pos is None: return None
    ae = re.search(r'﴾\s*\[[^\]]+\]', t[pos:pos + 1500])
    nxt = NEXT.search(t, pos + (ae.end() if ae else 20))
    seg_end = nxt.start() if nxt else len(t)
    seg = t[pos:seg_end]
    m = re.search(r'المسألة الأولى\s*:?\s*', seg)
    if m: start = pos + m.end()
    else:
        m = re.search(r'﴾\s*\[[^\]]+\]\s*[.:،]?\s*(?:﴿[^﴾]*﴾\s*\[[^\]]+\]\s*[.:،]?\s*)*(?:(?:فيها|فيه)[^:\n]{0,40}:)?\s*', seg)
        if not m: return None
        start = pos + m.end()
    if start < cut and cut - start < 70:  # لم يبق في الصفحة ما يكفي: من أول سطر في التالية
        k = t.find('\n', cut); start = k + 1 if k >= 0 and k - cut < 200 else cut
    if start >= cut: meta, end = m2, seg_end
    else: meta, end = m1, min(seg_end, cut)
    body = t[start:end]
    nm = re.search(r'[\s.]المسألة (?:الثانية|الثالثة|الرابعة|الخامسة|السادسة|السابعة|الثامنة|التاسعة|العاشرة)', body)
    if nm and nm.start() >= 80: body, end = body[:nm.start() + 1], -1  # لا يتجاوز النقل مسألته
    if end == cut and len(body) < 330:  # انتهت الصفحة: لا يُقطع النقل وسط كلمة أو جملة
        k = max(body.rfind('.'), body.rfind('؛'), body.rfind('،'))
        body = body[:k + 1] if k >= 60 else body[:body.rstrip().rfind(' ')]
    q = tidy_q(pick(body))
    return (loc(meta), q) if len(q) >= 40 else None


# ---------------------------------------------------------------- الكيا الهراسي
def kiya_sections():
    """(السورة، الآية) → page_id من فهرس «تراث»: «[سورة البقرة (٢): آية ١٢٤]» أو «آية ٢٢٨ الى ٢٣٠»."""
    from fetch_books import fetch_book_meta
    _, idx = fetch_book_meta(KIYA)
    out = {}
    for h in idx['headings']:
        m = re.match(r'\[سورة .*?\(([٠-٩]+)\): (?:آية|الآيات) ([٠-٩]+)(?: [اإ]لى ([٠-٩]+))?\]', h['title'])
        if not m: continue
        s, a = int(m.group(1).translate(AR)), int(m.group(2).translate(AR))
        to = int(m.group(3).translate(AR)) if m.group(3) else a
        for x in range(a, to + 1): out.setdefault((s, x), h['page'])
    return out


def kiya_quote(s, a, pid):
    """أول كلام الكيا بعد ذكر الآية «قوله تعالى: (…) (رقمها)» في صفحتها أو التالية."""
    na = str(a).translate(str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩'))
    for p in (pid, pid + 1):
        t, meta = page(KIYA, p)
        lines = t.split('\n')
        for i, x in enumerate(lines):
            m = re.search(rf'(?:\((?:[٠-٩]+[،-] ?)*{na}(?: ?[،-] ?[٠-٩]+)*\)|الآية ?[:/]? ?{na}(?![٠-٩]))\s*(?:[^\n:().]{{0,30}}:)?\s*[.:]?\s*', x)
            if not m or ('قوله' not in x[:m.start()] and not (i and 'قوله' in lines[i - 1])): continue
            if not x[m.end():].strip() and not any(y.strip() for y in lines[i + 1:]):
                t, meta = page(KIYA, p + 1); lines = t.split('\n'); x, i = '', -1  # الآية في آخر الصفحة
            rest = [x[m.end():]] if x and x[m.end():].strip() else []
            for y in lines[i + 1:]:
                if not y.strip(): continue
                if re.match(r'\s*و?قوله( تعالى)?\s*:', y): break
                rest.append(y)
                if sum(len(r) for r in rest) > 400: break
            else:  # انتهت الصفحة: لا يُقطع النقل وسط كلمة أو جملة
                if rest and sum(len(r) for r in rest) < 330:
                    k = max(rest[-1].rfind('.'), rest[-1].rfind('،'), rest[-1].rfind('؛'))
                    rest[-1] = rest[-1][:k + 1] if k >= 0 else ''
            body = '\n'.join(rest)
            if len(body) < 50: continue
            q = tidy_q(pick(body))
            if len(q) >= 40: return loc(meta), q
    return None


if __name__ == '__main__':
    rows, miss = [], []
    K = kiya_sections()
    for p in sorted(glob.glob(f'{D}/c*.py')):
        last = {}
        for s, pid, frag in load(p):
            parts = frag.split('|'); a = None
            if re.match(r'^\d+:\d+$', parts[0]): continue
            if parts[0] != '*':
                m = re.match(r'^#(\d+) ', parts[0])
                a = int(m.group(1)) if m else find(s, parts[0], last.get(s, 0))[0]
                last[s] = a
            r = ia_quote(s, pid, frag)
            if r: rows.append(('ibnarabi', f'{pid}|{frag}', *r))
            else: miss.append(f'ibnarabi {s} {pid} {frag}')
            if a and (s, a) in K:
                r = kiya_quote(s, a, K[(s, a)])
                if r: rows.append(('kiya', f'{s}:{a}', *r))
                else: miss.append(f'kiya {s}:{a} {K[(s, a)]}')
    seen = set(); out = []
    for r in rows:
        if r[:2] in seen: continue
        seen.add(r[:2]); out.append(r)
    with open(f'{D}/cq.tsv', 'w') as f:
        f.write('# الكتاب\tالمفتاح (ابن العربي: page_id|طرف الآية؛ الكيا: سورة:آية)\tالموضع\tالنص\n')
        for r in out: f.write('\t'.join(r) + '\n')
    # التحقق: كل نقل يُطابَق حرفًا حرفًا (بلا تشكيل ومسافات) على نص صفحته المذكورة، ثم يُعلَّم في vok.txt
    from tools import key, vok
    def sq(x): return re.sub(r'[^\u0621-\u064a0-9٠-٩]', '', TITLE.sub(lambda m: m.group(1), x))
    pages = {}
    for bid in (IA, KIYA):
        for f in glob.glob(f'{ROOT}/.cache/turath/{bid}/*.json'):
            i = int(os.path.basename(f)[:-5]); t, meta = page(bid, i)
            pages.setdefault((bid, loc(meta)), []).append(sq(t))
    ok, bad = vok(), 0
    with open(f'{D}/vok.txt', 'a') as f:
        for b, k, l, t in out:
            if any(sq(t) in x for x in pages.get((IA if b == 'ibnarabi' else KIYA, l), [])):
                if key(b, l, t) not in ok: f.write(key(b, l, t) + '\n'); ok.add(key(b, l, t))
            else: bad += 1; print('لم يطابق صفحته:', b, k, l, file=sys.stderr)
    print('غير مطابق:', bad, file=sys.stderr)
    print(len(out), 'نقلًا؛', sum(r[0] == 'kiya' for r in out), 'للكيا؛ لم يُستخرج:', len(miss), file=sys.stderr)
    for m in miss: print(m, file=sys.stderr)
