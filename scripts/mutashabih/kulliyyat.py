"""يستخرج قواعد «الكليات في المتشابهات اللفظية القرآنية» (عبد الرحمن القصير، مركز المهرة، ١٤٣٦هـ)
من ملف الوورد، ويربط كل موضع بالآية عبر نص المصحف في data/core/words.tsv، ويحسب كلمات موضع
التشابه (الألفاظ المذكورة بين قوسين في القاعدة) بمعرّفات s:a:w.

الاستعمال: python3 -I scripts/mutashabih/kulliyyat.py <الكتاب.docx>
الناتج: data/mutashabih/kulliyyat.json ، وتقرير بما لم يُحسم على المخرج القياسي.
"""
import json, re, sys, zipfile, difflib
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'data/mutashabih/kulliyyat.json'
FIXES = ROOT / 'data/mutashabih/kulliyyat-fixes.json'

NAMES = ('الفاتحة البقرة آل_عمران النساء المائدة الأنعام الأعراف الأنفال التوبة يونس هود يوسف الرعد إبراهيم الحجر '
         'النحل الإسراء الكهف مريم طه الأنبياء الحج المؤمنون النور الفرقان الشعراء النمل القصص العنكبوت الروم لقمان '
         'السجدة الأحزاب سبأ فاطر يس الصافات ص الزمر غافر فصلت الشورى الزخرف الدخان الجاثية الأحقاف محمد الفتح '
         'الحجرات ق الذاريات الطور النجم القمر الرحمن الواقعة الحديد المجادلة الحشر الممتحنة الصف الجمعة المنافقون '
         'التغابن الطلاق التحريم الملك القلم الحاقة المعارج نوح الجن المزمل المدثر القيامة الإنسان المرسلات النبأ '
         'النازعات عبس التكوير الانفطار المطففين الانشقاق البروج الطارق الأعلى الغاشية الفجر البلد الشمس الليل الضحى '
         'الشرح التين العلق القدر البينة الزلزلة العاديات القارعة التكاثر العصر الهمزة الفيل قريش الماعون الكوثر '
         'الكافرون النصر المسد الإخلاص الفلق الناس').split()
DIGITS = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')


def skel(x, alif=False):
    """هيكل الحروف للمطابقة بين الرسم العثماني ونص الكتاب: بلا حركات ولا همزات ولا مسافات،
    وبلا ألفات أيضًا ما لم يُطلب إبقاؤها (alif=True)."""
    x = re.sub(r'[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06ed\u0640]', '', x)
    x = x.replace('ک', 'ك').replace('ی', 'ي').replace('ى', 'ي').replace('ة', 'ه').replace('ؤ', 'و').replace('ئ', 'ي')
    x = re.sub('[أإآٱ]', 'ا', x) if alif else re.sub('[اأإآٱ]', '', x)
    x = x.replace('ء', '')
    return re.sub(r'[^\u0621-\u064a]', '', x)


SURAH = {skel(n.replace('_', ' ')): i + 1 for i, n in enumerate(NAMES)}
SURAH[skel('المنافقين')] = 63
SURAH[skel('سورة ص')] = 38


def surah_no(name):
    k = skel(re.sub(r'^\s*سورة\s+', '', name))
    return SURAH.get(k) or SURAH.get(skel(name))


def docx_lines(path):
    z = zipfile.ZipFile(path)
    x = z.read('word/document.xml').decode()
    lines = []
    for p in re.findall(r'<w:p[ >].*?</w:p>', x, re.S):
        t = ''.join(re.findall(r'<w:t[^>]*>([^<]*)</w:t>', p))
        lines.append(t.replace('\u2060', '').replace('\u200f', '').replace('ک', 'ك').replace('\t', ' '))
    text = '\n'.join(lines)
    # بعض القواعد مرقمة «٤٢.» أو ملتصقة بآخر السطر السابق
    text = re.sub(r'(سورة [^\s٠-٩]+(?: [^\s٠-٩]+)?)\s*([٠-٩]{1,3})\s*\.\s*(?=كل آي)', r'\n\1\n(\2) ', text)
    text = re.sub(r'(?:^|(?<=[\s.]))([٠-٩]{1,3})\s*\.\s*(?=كل\s+آي)', r'\n(\1) ', text)
    return [l.strip() for l in text.split('\n')]


def load_quran():
    words = defaultdict(list)
    with open(ROOT / 'data/core/words.tsv', encoding='utf-8') as f:
        next(f)
        for line in f:
            key, _slot, _mid, t = line.rstrip('\n').split('\t')
            s, a, w = map(int, key.split(':'))
            words[(s, a)].append((w, t))
    return words


REF = re.compile(r'\[\s*([^\]\[:]+?)\s*:\s*([٠-٩0-9][٠-٩0-9\s،,\-–]*)\]')
NAME_ALT = '|'.join(sorted({re.escape(n.replace('_', ' ')) for n in NAMES} | {'المنافقين', 'الجاثية', 'ابراهيم', 'سبا', 'يس'}, key=len, reverse=True))
# إحالة بلا أقواس في الأسطر المنقولة بالرسم الإملائي: «﴾ يوسف :» أو «. يس :»
LOOSE = re.compile(r'(?:[﴾}).*\-]|\s)\s*(?:سورة\s+)?(' + NAME_ALT + r')\s*:\s*([٠-٩0-9\s،\-]*)')
NOTE = re.compile(r'^\s*[.:]?\s*(تنبيه|التنبه|التنبيه|فائدة|مع التنب|ولا يشكل|ملاحظة|سواء|هذا الموضع)')


def ayah_nums(txt):
    out = []
    for part in re.split(r'[،,]', txt.translate(DIGITS)):
        nums = [int(x) for x in re.findall(r'\d+', part)]
        if len(nums) == 2 and re.search(r'[\-–]', part):
            out += list(range(nums[0], nums[1] + 1))
        else:
            out += nums
    return out
PAREN = re.compile(r'[()]\s*([^()]+?)\s*[()]')


class Matcher:
    def __init__(self, words):
        self.raw = words
        self.flat = {k: ''.join(skel(t) for _, t in v) for k, v in words.items()}

    def fits(self, q, key, nxt=None):
        a = self.flat.get(key)
        if a and nxt:
            a += self.flat.get(nxt, '')
        if not a or not q:
            return False
        if q in a:
            return True
        m = difflib.SequenceMatcher(None, q, a, autojunk=False)
        return sum(b.size for b in m.get_matching_blocks()) >= 0.85 * len(q)

    def find(self, q):
        exact = [k for k, a in self.flat.items() if q in a]
        if exact or len(q) < 15:
            return exact
        # نص الكتاب بالرسم الإملائي أحيانًا: نجمع المرشحين بقطع من النص ثم نأخذ أعلاها تطابقًا
        cands = {k for i in range(0, len(q) - 8, 4) for k, a in self.flat.items() if q[i:i + 8] in a}
        scored = []
        for k in cands:
            m = difflib.SequenceMatcher(None, q, self.flat[k], autojunk=False)
            scored.append((sum(b.size for b in m.get_matching_blocks()) / len(q), k))
        scored.sort(reverse=True)
        if scored and scored[0][0] >= 0.8 and (len(scored) == 1 or scored[0][0] - scored[1][0] >= 0.08):
            return [scored[0][1]]
        return []

    def span(self, phrase, key):
        """أرقام كلمات الآية التي يقع فيها اللفظ المذكور في القاعدة."""
        # بالألف أولًا (حتى لا يطابق «عليها» «عليهم»)، ثم بلا ألف لفروق الرسم
        for alif in (True, False):
            p = skel(phrase, alif)
            if len(p) < 2:
                return []
            if len(p) <= 3:  # لفظ قصير مثل «هم»: كلمة تامة، أو بحرف عطف أو جر ملتصق
                hits = [w for w, t in self.raw[key] if re.fullmatch('[وفبل]?' + p, skel(t, alif))]
                if hits:
                    return hits
                continue
            flat, owner = '', []
            for w, t in self.raw[key]:
                t = skel(t, alif)
                flat += t
                owner += [w] * len(t)
            hits, i = set(), flat.find(p)
            while i >= 0:
                hits.update(owner[i:i + len(p)])
                i = flat.find(p, i + 1)
            if hits:
                return sorted(hits)
        return []


def parse(lines, mt):
    rules, cur, mode, sname, report = [], None, None, None, []
    for l in lines:
        if not l:
            continue
        m = re.match(r'^\(\s*([٠-٩]+)\s*\)\s*(.*)', l)
        if l.startswith('سورة ') and len(l) < 25 and not REF.search(l):
            sname = surah_no(l)
            continue
        if m:
            cur = {'n': int(m.group(1).translate(DIGITS)), 'surah': sname, 'text': m.group(2).strip(),
                   'anchors': [], 'many': False, 'notes': []}
            cur['phrases'] = [q.strip() for p in PAREN.findall(cur['text']) for q in re.split(r'\s[-–]\s|-', p)
                              if len(skel(q)) >= 2]
            rules.append(cur)
            mode = None
            continue
        if not cur:
            continue
        body = l
        if re.match(r'^(ال)?مواضع الأخرى', l):
            mode = 'other'
            cur['many'] = cur['many'] or 'كثيرة' in l
            body = l.split(':', 1)[1] if ':' in l else ''
        elif re.match(r'^(ال)?موضع', l):
            mode = 'main'
            body = l.split(':', 1)[1] if ':' in l else ''
        if not mode:
            cur['notes'].append(l)
            continue
        if NOTE.match(body):
            cur['notes'].append(body.strip(' .:'))
            continue
        if 'كثيرة' in body:
            rest = body.split('كثيرة في القرآن', 1)[-1].strip(' .')
            if len(skel(rest)) > 3:
                cur['notes'].append(rest)
            continue
        # كل إحالة يسبقها نصها؛ إحالتان متتاليتان تشتركان في نص واحد.
        # وقد يسبق الإحالةَ آياتٌ أخرى بإحالات ناقصة («﴾ يوسف :»)، فنقسمها أولًا.
        pos, last_q = 0, ''
        for r in REF.finditer(body):
            *before, q_txt = loose_pieces(body[pos:r.start()])
            for txt, sn, nums in before:
                loose_anchor(cur, mode, txt, sn, nums, mt, report)
            q = skel(q_txt[0]) or last_q
            pos = r.end()
            last_q = q
            sn, nums = surah_no(r.group(1)), ayah_nums(r.group(2))
            fit = [a for a in nums if mt.fits(q, (sn, a))]
            for a in (fit or nums):
                add_anchor(cur, mode, q, sn, a, mt, report, body)
        for txt, sn, nums in loose_pieces(body[pos:]):
            loose_anchor(cur, mode, txt, sn, nums, mt, report)
    return rules, report


def loose_pieces(tail):
    pieces, p0 = [], 0
    for m in LOOSE.finditer(tail):
        pieces.append((tail[p0:m.start()], surah_no(m.group(1)), ayah_nums(m.group(2))))
        p0 = m.end()
    pieces.append((tail[p0:], None, []))
    return pieces


def loose_anchor(cur, role, txt, sn, nums, mt, report):
    q = skel(re.sub(r'\([٠-٩0-9]+\)', '', txt))
    if len(q) < 12:
        return
    if sn and nums and mt.fits(q, (sn, nums[0])):
        add_anchor(cur, role, q, sn, nums[0], mt, report, txt)
    else:
        add_anchor(cur, role, q, None, None, mt, report, txt, hint=sn)


def add_anchor(cur, role, q, s, a, mt, report, raw, hint=None):
    key, how = None, 'ref'
    if s and (mt.fits(q, (s, a)) or mt.fits(q, (s, a - 1), (s, a))):
        key = (s, a)
    else:
        found = mt.find(q) if len(q) >= 10 else []
        if (s or hint) and len(found) > 1:
            found = [k for k in found if k[0] == (s or hint)] or found
        if len(found) == 1:
            key, how = found[0], ('text' if not s else 'ref-fixed')
        elif s and not q and (s, a) in mt.flat:
            key = (s, a)
    # النص لآية والإحالة لأخرى (سطر جمع آيتين): نُبقي الإحالة أيضًا إن وقع فيها لفظ القاعدة
    if s and key != (s, a) and (s, a) in mt.flat and any(mt.span(p, (s, a)) for p in cur['phrases']):
        if not any((x['s'], x['a']) == (s, a) for x in cur['anchors']):
            cur['anchors'].append({'s': s, 'a': a, 'role': role, 'how': 'ref-phrase'})
        if not key:
            return
    if key:
        if not any((x['s'], x['a']) == key for x in cur['anchors']):
            cur['anchors'].append({'s': key[0], 'a': key[1], 'role': role, 'how': how})
    else:
        report.append({'n': cur['n'], 'role': role, 'ref': f'{s}:{a}' if s else None, 'quote': raw[:120]})


def main(docx):
    words = load_quran()
    mt = Matcher(words)
    rules, report = parse(docx_lines(docx), mt)
    fixes = json.loads(FIXES.read_text(encoding='utf-8')) if FIXES.exists() else {}
    for r in rules:
        for f in fixes.get(str(r['n']), []):
            if any((x['s'], x['a']) == (f.get('s'), f.get('a')) for x in r['anchors']):
                continue
            r['anchors'] = [x for x in r['anchors'] if (x['s'], x['a']) != (f.get('drop_s'), f.get('drop_a'))]
            if 's' in f:
                r['anchors'].append({'s': f['s'], 'a': f['a'], 'role': f['role'], 'how': 'manual'})
        for x in r['anchors']:
            focus = set()
            for p in r['phrases']:
                focus.update(mt.span(p, (x['s'], x['a'])))
            x['focus'] = sorted(focus)
        r['id'] = f"kul-{r['n']}"
        r['status'] = 'reviewed'  # اعتمد صاحب المستودع القواعد كلها (٢٠٢٦-١٢-١٨)
    report = [x for x in report if not any(str(x['n']) == k for k in fixes)]
    out = {
        'source': {
            'title': 'الكليات في المتشابهات اللفظية القرآنية',
            'author': 'عبد الرحمن بن عبد الله القصير',
            'publisher': 'مركز المهرة لحفظ القرآن الكريم وإتقانه وتجويده',
            'edition': 'الطبعة الأولى، ١٤٣٦هـ (سلسلة إصدارات مركز المهرة ١)',
            'riwaya': 'حفص عن عاصم',
            'permission': 'نُشرت القواعد كاملة بإذن مركز المهرة.',
        },
        'note': 'focus: أرقام الكلمات التي يقع فيها اللفظ المذكور في القاعدة، محسوبة آليًا. '
                'how: ref إحالة الكتاب طابقت النص، ref-fixed صُحّحت الإحالة من نص الآية، text حُدّدت الآية من نصها، manual تصحيح يدوي.',
        'rules': [{k: r[k] for k in ('id', 'n', 'surah', 'text', 'anchors', 'many', 'notes', 'status')} for r in rules],
    }
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(out, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
    nums = {r['n'] for r in rules}
    print(f'{len(rules)} قاعدة، {sum(len(r["anchors"]) for r in rules)} موضعًا، ناقص الترقيم: {sorted(set(range(1, max(nums) + 1)) - nums)}')
    print(f'بلا موضع مخالف: {[r["n"] for r in rules if not any(x["role"] == "main" for x in r["anchors"])]}')
    print(f'بلا كلمات تشابه: {sum(1 for r in rules for x in r["anchors"] if not x["focus"])}')
    print(f'لم يُحسم: {len(report)}')
    json.dump(report, sys.stdout, ensure_ascii=False, indent=0)


if __name__ == '__main__':
    main(sys.argv[1])
