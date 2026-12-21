#!/usr/bin/env python3
"""استخراج «دراسات لأسلوب القرآن الكريم» لعضيمة (تراث 17037) إلى data/uslub/adhima.json.

المدخل: مجلد صفحات الكتاب كما يعيدها api.turath.io (<page_id>.json) وملف الكتاب (book.json فيه indexes).
  python3 -I scripts/uslub/extract.py <مجلد الصفحات> <book.json>
والتنزيل (مرة واحدة، خارج المستودع):
  curl -s "https://api.turath.io/book?id=17037&include=indexes" -o book.json
  seq 1 6998 | xargs -P 4 -I{} curl -s -f -o pages/{}.json "https://api.turath.io/page?book_id=17037&pg={}"

ماذا يستخرج: كل آية يحيل إليها المؤلف، مع الباب الذي وردت فيه (مسار العناوين) وما تحتها من كلامه.
  - «موضع»: سطر مرقّم (١ - … [٢: ٢٠]) أو (ب) …، ومعه نص الآية كما نقله والأسطر التي تليه إلى الموضع التالي.
  - «قائمة»: سطر فيه عنوان ثم أرقام مضغوطة («مفعول القول في: ٢: ٥٥، ٦١، ٣: ٢٤»).
  - «إحالة»: آية بين ﴿﴾ يتبعها رقمها داخل كلام المؤلف.
الإحالات إلى الكتب (البحر ٣: ١٣٢) لا تُعدّ آيات: تُقبل الأرقام بين معقوفين أو قوسين، أو بعد ﴾، أو في سطر قائمة.

التحقق بالمصحف (data/core/words.tsv):
  - الموضع والإحالة: يُطابَق نص الآية المنقول بكلمات الآية المذكورة بهيكل الحروف. فإن لم يطابق
    بُحث عن النص في المصحف كله، فإن وُجد في آية واحدة صُحّح الرقم وحُفظ رقم المطبوع في fix.
    وما لم يطابق ولم يوجد لا يُنشر، ويُعدّ في التقرير.
  - في أبواب حروف المعاني (القسم الأول) تُربط الأداة بكلمتها في الآية؛ وفي القائمة لا يُقبل الرقم
    إلا إن وقعت الأداة في الآية، وإلا فلا تحقق ممكن فيُقبل إن وُجدت الآية.
  - الكلمة: سطر تعليق يبدأ بلفظ ثم نقطتين («عربيا: صفة…») يُربط بكلمات ذلك اللفظ في الآية.
"""
import json, re, sys, unicodedata
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
D = '٠١٢٣٤٥٦٧٨٩'
num = lambda s: int(s.translate(str.maketrans(D, '0123456789')))
N = r'[٠-٩]{1,3}'

# ---------- المصحف ----------
def skel(t):
    """هيكل الكلمة للمطابقة بين الرسم العثماني والإملائي: بلا حركات ولا حروف مد ولا همزات."""
    t = unicodedata.normalize('NFD', t)
    t = ''.join(c for c in t if not unicodedata.combining(c) and c not in 'ـ۟۠ۢۥۦ۪ۭۧۨ۫۬')
    t = re.sub('[اأإآٱءؤئىوي]', '', t).replace('ة', 'ه')
    t = re.sub('[^ء-ي]', '', t)
    return t.translate(DOTLESS)            # بلا إعجام: تصحيف النص الرقمي («تحزني» و«تخزني») لا يمنع المطابقة

DOTLESS = str.maketrans('بتثنجخذزشضظغق', 'ٮٮٮٮححدرسصطعف')

def plain(t):
    """بلا حركات، مع إبقاء صور الهمزة: «كأن» غير «كان»، و«إن» غير «أن»."""
    t = unicodedata.normalize('NFC', t).replace('\u0670', 'ا').replace('آ', 'ا')
    t = ''.join(c for c in unicodedata.normalize('NFD', t) if not unicodedata.combining(c) or c in '\u0654\u0655')
    return unicodedata.normalize('NFC', t).replace('ٱ', 'ا').replace('ـ', '')

AY = defaultdict(list)          # "s:a" -> [(key, skel, plain)]
for ln in (ROOT / 'data/core/words.tsv').read_text(encoding='utf8').splitlines()[1:]:
    k, _, _, t = ln.split('\t')
    s, a, _ = k.split(':')
    AY[f'{s}:{a}'].append((k, skel(t), plain(t)))
INV = defaultdict(set)          # هيكل كلمة -> آيات
for r, ws in AY.items():
    for _, sk, _ in ws:
        if len(sk) > 1:
            INV[sk].add(r)

def qtoks(q):
    return [x for x in (skel(w) for w in re.split(r'[\s،.؛:!؟«»()\[\]﴿﴾"…]+', q)) if len(x) > 1]

def overlap(toks, ref):
    have = {sk for _, sk, _ in AY.get(ref, [])}
    return sum(t in have for t in toks) / len(toks) if toks else 0

def nxt(r):
    s, a = r.split(':')
    return f'{s}:{int(a) + 1}'

def locate(q, ref, deep=True):
    """يتحقق أن النص المنقول في الآية. يعيد (آياته، رقم المطبوع إن صُحّح) أو None.
    قد يمتد النص على آيتين فتُعاد الاثنتان."""
    toks = qtoks(q)
    s, a = ref.split(':')
    own = [r for r in (ref, f'{a}:{s}') if r in AY]       # في بعض الأجزاء انقلب ترتيب الرقمين في النص الرقمي
    if len(toks) < 2:
        for r in own:
            if toks and overlap(toks, r) == 1:
                return [r], None
        return None
    for r in own:
        if overlap(toks, r) >= 0.6:
            return [r], None
    for r in own:                                          # نص يمتد على آيتين أو ثلاث
        run = [r, nxt(r), nxt(nxt(r))]
        if overlap(toks, r) >= 0.25:
            for n in (2, 3):
                if run[n - 1] in AY and overlap(toks, run[n - 1]) > 0 and qtoks_in(toks, run[:n]) >= 0.85:
                    return run[:n], None
    if deep:                                               # كلام المؤلف قبل الآية: «… في قوله تعالى: نص»
        m = re.search(r'(?:تعالى|قوله|كقوله)\s*:?\s*(.+)$', q)
        if m:
            return locate(m.group(1), ref, False)
    if len(toks) < 3:
        return None
    cand = defaultdict(int)
    for t in set(toks):
        for r in INV.get(t, ()):
            cand[r] += 1
    full = [r for r, n in cand.items() if n / len(set(toks)) >= 0.8]
    if len(full) > 1:                                      # عند التعدد: ما في سورة الرقم المذكور
        full = [r for r in full if r.split(':')[0] in (s, a)]
    if len(full) == 1:
        return [full[0]], ref
    if not full:                                           # الرقم خطأ والنص على آيتين
        pair = [r for r, n in cand.items() if n / len(set(toks)) >= 0.3 and nxt(r) in AY
                and qtoks_in(toks, [r, nxt(r)]) >= 0.9 and overlap(toks, nxt(r)) > 0]
        if len(pair) > 1:
            pair = [r for r in pair if r.split(':')[0] in (s, a)]
        if len(pair) == 1 and len(toks) >= 4:
            return [pair[0], nxt(pair[0])], ref
    return None

def qtoks_in(toks, refs):
    have = {sk for r in refs for _, sk, _ in AY.get(r, [])}
    return sum(t in have for t in toks) / len(toks)

def span(text, ref):
    """كلمات الآية التي يقع فيها لفظ (متتابعة)."""
    toks = qtoks(text)
    ws = AY.get(ref, [])
    if not toks or len(toks) > 6:
        return []
    for i in range(len(ws) - len(toks) + 1):
        if all(ws[i + j][1] == toks[j] for j in range(len(toks))):
            return [ws[i + j][0] for j in range(len(toks))]
    return []

# ---------- الأداة في أبواب القسم الأول ----------
LETTERS = {'الهمزه', 'الهمزة', 'الباء', 'التاء', 'تاء', 'السين', 'الفاء', 'فاء', 'الكاف', 'اللام', 'لام', 'الميم', 'النون', 'نون', 'الهاء', 'الواو', 'واو', 'الياء', 'ياء'}
PRE = ['', 'و', 'ف', 'أ', 'أو', 'أف', 'وب', 'فب', 'ب', 'ل', 'ول', 'فل', 'ك', 'وك']
def tool_forms(title):
    m = re.search(r'[(\[«]+([^)\]»]+)', title)
    if not m:
        return None
    t = plain(m.group(1).split()[0].strip('«»'))
    if t in LETTERS or t == 'حروف':                             # الحروف المتصلة (الباء، اللام…) لا تُفرد بكلمة
        return None
    t = re.sub(r'^(ال)(?=.{2})', r'\1', t)
    return {p + t for p in PRE} | ({p + t[2:] for p in PRE if p} if t.startswith('ال') else set())

def tool_keys(forms, ref):
    return [k for k, _, pl in AY.get(ref, []) if pl in forms]

# ---------- الصرف (القسم الثاني): ربط الموضع بكلمته ----------
# الفعل المذكور عنوانًا للموضع («أورث») يُطابَق بجذر الكلمة في بيانات الصرف في فسر، وإلا فصيغة الباب
# («صيغة (أفعل)») بوزن الفعل. لا يُربط إلا ما وقع في كلمة واحدة من الآية.
QW = json.loads((ROOT / 'sites/fasr/src/data/quran.json').read_text(encoding='utf8'))['words']
WAZN = {'أفعل': 'أَفْعَلَ', 'افتعل': 'افْتَعَلَ', 'انفعل': 'انْفَعَلَ', 'تفعل': 'تَفَعَّلَ', 'تفاعل': 'تَفاعَلَ',
        'استفعل': 'اسْتَفْعَلَ', 'فاعل': 'فاعَلَ', 'فعل': None}
AUG = set('أاتسنموي')

def root_fits(label, root):
    rl = [c for c in root.split('-') if c not in 'اويءأ']
    lab = [c for c in plain(label) if '\u0621' <= c <= '\u064a']
    i = 0
    rest = []
    for c in lab:
        if i < len(rl) and c == rl[i]:
            i += 1
        else:
            rest.append(c)
    return len(rl) >= 2 and i == len(rl) and all(c in AUG or c in 'ءؤئإآى' for c in rest)

def sarf_keys(e, title, head):
    ws = [k for k, _, _ in AY.get(e['r'], [])]
    for lab in [e.get('l', ''), head.split(' › ')[-1] if head else '']:
        lab = re.sub(r'[()«»]', '', lab).strip()
        if not lab or len(lab.split()) != 1 or not 3 <= len(plain(lab)) <= 7:
            continue
        hit = [k for k in ws if QW.get(k, {}).get('root') and root_fits(lab, QW[k]['root'])]
        if len(hit) == 1:
            return hit
    # الصيغة من عنوان الباب وحده (عناوين الفروع في النص الرقمي قد تبقى بعد انتهاء فرعها)
    m = re.search(r'صيغة \((أفعل|افتعل|انفعل|تفعل|تفاعل|استفعل|فاعل)\)', title)
    if m and not e.get('l'):
        hit = [k for k in ws if QW.get(k, {}).get('wazn') == WAZN[m.group(1)]]
        if len(hit) == 1:
            return hit
    return []

# ---------- القراءة ----------
def refs_in(seq):
    """«٣: ١٠، ٩٠، ٥: ٢٢ - ٢٤» -> ['3:10','3:90','5:22','5:23','5:24']"""
    out, s = [], None
    for tok in re.split(r'[،,]', seq):
        m = re.fullmatch(rf'\s*(?:({N})\s*:\s*)?({N})(?:\s*[-–]\s*({N}))?\s*\.?\s*', tok)
        if not m:
            return out
        if m.group(1):
            s = num(m.group(1))
        if s is None:
            return out
        a, b = num(m.group(2)), num(m.group(3)) if m.group(3) else None
        out += [f'{s}:{x}' for x in range(a, (b if b and b > a and b - a < 15 else a) + 1)]
    return out

REFSEQ = rf'{N}\s*:\s*{N}(?:\s*[-–]\s*{N})?(?:\s*[،,]\s*(?:{N}\s*:\s*)?{N}(?:\s*[-–]\s*{N})?)*'
ITEM = re.compile(rf'^\s*(?:[٠-٩]+\s*[-–]|\([أ-ي]\)|[أ-ي]\s*[-–])\s*(.+?)\s*(?:[\[(]\s*({REFSEQ})\s*[\])]|﴾\s*({REFSEQ}))\.?\s*(.*)$')
LIST = re.compile(rf'^(.{{2,90}}?)[:،]?\s*(?:في|فى)?\s*:\s*({REFSEQ})\s*\.?\s*$')
INLINE = re.compile(rf'﴿([^﴾]{{4,300}})﴾\s*(?:\.\.\.\s*)?[\[(]?\s*({REFSEQ})')
ONLY = re.compile(rf'^\s*({REFSEQ})\s*\.?\s*$')
COLON = re.compile(r'^([^:«"]{2,40}?)\s*:\s*\S')

MISS = []
HIDX = {}
VREF = {}                      # page_id -> {الرقم كما في الكتاب: الآية بعد التحقق}، لروابط صفحات القراءة
TEXT = []                      # [page_id، الجزء، الصفحة، النص]؛ سطر العنوان يبدأ بـ «## »
def hits_any(line):
    return '﴿' in line

def main(pages_dir, book_json):
    book = json.loads(Path(book_json).read_text(encoding='utf8'))
    heads = book['indexes']['headings']
    by_page = defaultdict(list)
    for i, h in enumerate(heads):
        by_page[h['page']].append(i)
    path, chapters, entries, pmap = [], [], [], {}
    stat = defaultdict(int)
    ch = None
    cur = None
    prev_line = ''
    lab = ''                                      # عنوان محلي: سطر قصير بلا إحالة («رأي الزمخشري»، «آيات (كلما)»)                                   # الموضع المفتوح لتلحق به الأسطر التالية

    def set_head(i):
        nonlocal path, ch, cur, lab
        h = heads[i]
        path = [x for x in path if heads[x]['level'] < h['level']] + [i]
        sec = next((heads[x]['title'] for x in path if heads[x]['level'] == 1), '')
        top = [x for x in path if heads[x]['level'] >= 3]
        cid = top[1] if len(top) > 1 and heads[top[0]]['level'] == 3 and sec == 'القسم الأول' else (top[0] if top else i)
        if ch is None or ch['i'] != cid:
            ch = {'i': cid, 'title': heads[cid]['title'], 'sec': sec, 'pid': heads[cid]['page'],
                  'forms': tool_forms(heads[cid]['title']) if sec == 'القسم الأول' else None}
            chapters.append(ch)
        cur = None
        lab = ''

    def sub():
        return ' › '.join(heads[x]['title'] for x in path if heads[x]['level'] > heads[ch['i']]['level']) if ch else ''

    def add(kind, refs, quote, pid, label=''):
        nonlocal cur
        if not ch or ch['sec'] not in ('القسم الأول', 'القسم الثاني', 'القسم الثالث'):
            return None
        e = None
        for ref0 in refs:
            stat[f'{kind}:all'] += 1
            fix = None
            if kind == 'list':
                if ref0 not in AY:
                    stat['list:noayah'] += 1; continue
                got = [ref0]
                if ch['forms'] and not tool_keys(ch['forms'], ref0):
                    stat['list:notool'] += 1; continue
                fix = None
            else:
                got, fix = (locate(quote, ref0) if len(refs) == 1 else ([ref0], None) if ref0 in AY else None) or (None, None)
                if not got:
                    stat[f'{kind}:nomatch'] += 1; MISS.append((kind, ref0, quote[:80], pid)); continue
                if fix:
                    stat[f'{kind}:fixed'] += 1
                if len(got) > 1:
                    stat[f'{kind}:two-ayat'] += 1
            VREF.setdefault(pid, {})[ref0] = got[0]
            for ref in got:
                tk = tool_keys(ch['forms'], ref) if ch['forms'] else []
                hs = sub()
                if hs not in HIDX:
                    HIDX[hs] = len(HIDX)
                e = {'c': len(chapters) - 1, 'h': HIDX[hs], 'r': ref, 'p': pid, 'k': kind, 'w': tk}
                if label:
                    e['l'] = label
                if fix:
                    e['fix'] = fix
                if kind != 'list':
                    e['q'] = quote.strip(' .…')[:300]
                    e['n'] = []
                entries.append(e)
        cur = e if kind == 'item' and e and len(refs) == 1 else None
        return e

    for pid in range(1, max(h['page'] for h in heads) + 400):
        f = Path(pages_dir) / f'{pid}.json'
        if not f.exists():
            continue
        pg = json.loads(f.read_text(encoding='utf8'))
        meta = json.loads(pg['meta']) if isinstance(pg['meta'], str) else pg['meta']
        pmap[pid] = [meta['vol'], meta['page']]
        text = pg['text']
        marked = {int(m) - 1 for m in re.findall(r'id=toc-(\d+)', text)}
        for i in by_page.get(pid, []):
            if i not in marked:
                set_head(i)
        TEXT.append([pid, meta['vol'], meta['page'], re.sub(r'<[^>]+>', '', re.sub(
            r'<span data-type="title" id=toc-\d+>(.*?)</span>', lambda m: '\n## ' + re.sub(r'\s+', ' ', m.group(1)).strip() + '\n', text, flags=re.S)).strip()])
        text = re.sub(r'<span data-type="title" id=toc-(\d+)>(.*?)</span>',
                      lambda m: f'\x00{m.group(1)}\x00', text, flags=re.S)
        for line in text.split('\n'):
            raw_prev = prev_line
            prev_line = re.sub(r'<[^>]+>|\x00\d+\x00', '', line).strip() or prev_line
            for m in re.finditer(r'\x00(\d+)\x00', line):
                set_head(int(m.group(1)) - 1)
            line = re.sub(r'\x00\d+\x00', '', line).strip()
            line = re.sub(r'<[^>]+>', '', line)
            if not line:
                continue
            m = ITEM.match(line)
            if m:
                q = m.group(1).replace('﴿', '').replace('﴾', '')
                add('item', refs_in(m.group(2) or m.group(3)), q, pid, label=lab)
                if cur is not None and m.group(4).strip(' .'):
                    cur['n'].append(m.group(4).strip())
                continue
            m = ONLY.match(line)
            if m:                                 # أرقام وحدها: عنوانها السطر السابق («… خبر لإن في:»)
                lbl = raw_prev.rstrip(' .') if raw_prev.endswith(':') else lab
                add('list', refs_in(m.group(1)), '', pid, label=re.sub(r'\s*(?:في|فى)?\s*:$', '', lbl))
                continue
            m = LIST.match(line)
            if m and not re.search(r'(البحر|الكشاف|المغني|المغنى|العكبري|سيبويه|الرضي|الرضى|الجمل|البيان|الإتحاف|النشر|المقتضب|الأمالي|معاني|الخصائص|المحتسب|شرح|ج)\s*$', m.group(1)):
                add('list', refs_in(m.group(2)), '', pid, label=re.sub(r'\s*(?:في|فى)$', '', m.group(1).strip(' :')))
                continue
            if len(line) < 60 and not re.search(r'[.:«»"؟=]|[٠-٩]|المفردات|البحر|الكشاف|المغني|العكبري', line) and not hits_any(line):
                lab = line
                cur = None
                continue
            hits = list(INLINE.finditer(line))
            for h in hits:
                prev = cur
                add('cite', refs_in(h.group(2))[:1], h.group(1), pid)
                cur = prev
            if hits:
                stat['cite:lines'] += 1
            if cur is not None and not hits and len(cur['n']) < 60:
                cur['n'].append(line[:4000])
                cm = COLON.match(line)
                if cm:
                    ks = span(cm.group(1), cur['r'])
                    if ks:
                        cur['w'] = sorted(set(cur['w']) | set(ks), key=lambda k: int(k.split(':')[2]))

    heads_list = list(HIDX)
    for e in entries:
        if not e['w'] and chapters[e['c']]['sec'] == 'القسم الثاني':
            e['w'] = sarf_keys(e, chapters[e['c']]['title'], heads_list[e['h']])
            stat['sarf:linked'] += bool(e['w'])
        if e.get('n') == []:
            del e['n']
        if not e['w']:
            del e['w']
    out = {
        'source': {'book': 'دراسات لأسلوب القرآن الكريم', 'author': 'محمد عبد الخالق عضيمة', 'death': 1404,
                   'turath': 17037, 'link': 'https://app.turath.io/book/17037?page='},
        'status': 'published',
        'chapters': [{'title': c['title'], 'sec': c['sec'], 'pid': c['pid'],
                      **({'tool': plain(re.search(r'[(\[«]+([^)\]»]+)', c['title']).group(1).split()[0].strip('«»'))} if c['forms'] else {})}
                     for c in chapters],
        'heads': list(HIDX),
        'pages': pmap,
        'entries': entries,
    }
    (ROOT / 'data/uslub/adhima.json').write_text(json.dumps(out, ensure_ascii=False, separators=(',', ':')) + '\n', encoding='utf8')
    Path('/tmp/uslub-miss.tsv').write_text('\n'.join('\t'.join(map(str, x)) for x in MISS), encoding='utf8')
    (ROOT / 'data/uslub/adhima-text.json').write_text(json.dumps({
        'toc': [[h['title'], h['level'], h['page']] for h in heads],
        'pages': TEXT,
        'refs': {pid: m for pid, m in VREF.items()},
    }, ensure_ascii=False, separators=(',', ':')) + '\n', encoding='utf8')
    for k in sorted(stat):
        print(k, stat[k])
    print('entries', len(entries), 'ayat', len({e['r'] for e in entries}), 'chapters', len(chapters))

if __name__ == '__main__':
    main(*sys.argv[1:3])
