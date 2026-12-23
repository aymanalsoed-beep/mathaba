#!/usr/bin/env python3
"""يولّد ملف seed لأصلٍ مطّرد من ملف JSON في data/usul/: القاعدة تُكتب مرة واحدة بعبارة مصدرها وشاهدها،
وتُولَّد مواضعها في المصحف كله من نص حفص في القاعدة المبنية.
  scripts/gen_usul.py <قاعدة البيانات> data/usul/040_mim_jam.json

لكل قاعدة "match" اسم دالة تطابق في هذا الملف، تُرجع لكل موضع: (من كلمة، إلى كلمة، نص الوجه المخالف).
وكل موضع يصير span بوجهين أو أكثر: وجه حفص ("hafs": true) ووجه القاعدة ("form": اسم صورة النص)،
ولكل وجه من يقرأ به ("who")، كل نسبة بعبارة مصدرها ("text"). وتُسجَّل المواضع في rule_occurrences."""
import csv, io, json, re, subprocess, sys, pathlib
from collections import Counter

root = pathlib.Path(__file__).resolve().parent.parent
db, spec_path = sys.argv[1], sys.argv[2]
spec = json.loads(pathlib.Path(spec_path).read_text(encoding='utf-8'))
q = lambda s: 'NULL' if s is None else "'" + str(s).replace("'", "''") + "'"
src = lambda name: f"(SELECT id FROM sources WHERE short_title = {q(name)})"
tag = pathlib.Path(spec_path).stem
# المرجع: قواعد النشر (الطيبة) مستقلة عن قواعد الشاطبية والدرة ولو اتفق العنوان (db/005_usul_marja.sql)
MARJA = spec.get('marja', 'sd')


def hafs_words():
    sql = ("SELECT wk.key, wt.text FROM maknaz.word_keys wk JOIN quran.words w ON w.surah_no = wk.surah_no AND w.slot = wk.slot "
           "JOIN quran.word_text wt ON wt.word_id = w.id JOIN quran.editions e ON e.id = wt.edition_id AND e.kind = 'digital' "
           "JOIN quran.readers r ON r.id = e.rawi_id AND r.name = 'حفص' ORDER BY wk.surah_no, wk.slot")
    out = subprocess.run(['psql', db, '-X', '-q', '-c', f"COPY ({sql}) TO STDOUT WITH CSV"], check=True, capture_output=True, text=True).stdout
    return [(k, t) for k, t in csv.reader(io.StringIO(out))]


# ——— المطابقات ———
HAMZ = 'أإآءؤئ'
# ميم الجمع الساكنة في آخر الكلمة: هُمْ وهِمْ، وكُمْ، وتُمْ (وقد تُشدَّد التاء: مِتُّمْ). والكاف والتاء المكسورتان
# ليستا ضميرًا (يَخۡتِمۡ). والمصحف يعرّي الميم من السكون قبل الباء والميم (هُم بِمُؤۡمِنِينَ) للإخفاء والإدغام،
# وقد تليها علامة وقف (عَلَيۡهِمۡۖ).
MIM = re.compile('(?:\u0647[\u064F\u0650]|[\u0643\u062A]\u0651?\u064F)\u0645\u06E1?[\u06D6-\u06DC]*$')
MIM_ASL = re.compile('حۡكُم')       # والميم من أصل الكلمة: يحكم، احكم


def is_mim(t):
    return bool(MIM.search(t)) and not MIM_ASL.search(t)


def mim_jam(words, nxt):
    """ميم الجمع الساكنة قبل متحرك في الآية نفسها. nxt: 'harf' قبل غير الهمز، 'hamz' قبل همز القطع،
    'sakt' مواضع همز القطع نفسها بصورة السكت على الميم.
    ما كان في آخر الآية لا يُعدّ: الوقف عليه بالسكون للجميع، والصلة لا تكون إلا وصلًا."""
    out = []
    for i, (k, t) in enumerate(words[:-1]):
        if not is_mim(t): continue
        k2, t2 = words[i + 1]
        if k.split(':')[:2] != k2.split(':')[:2]: continue        # آخر الآية
        if t2[0] == 'ٱ': continue                                   # قبل ساكن (همزة وصل)
        if (t2[0] in HAMZ) != (nxt != 'harf'): continue
        b = re.sub('\u06E1?[\u06D6-\u06DC]*$', '', t)
        if nxt == 'sakt': out.append((k, k2, b + '\u06E1\u06DC ' + t2)); continue
        if t2[:2] == 'م\u0651': t2 = t2[0] + t2[2:]                 # تشديد الميم من إدغام الميم فيها، ولا إدغام مع الصلة
        out.append((k, k2, b + 'ُو' + ' ' + t2))    # عَلَيۡهِمۡ ← عَلَيۡهِمُو
    return out


def mim_sakin(words):
    """ميم الجمع قبل ساكن (همزة وصل) بعد هاء مكسورة: بِهِمُ ٱلۡأَسۡبَابُ، عَلَيۡهِمُ ٱلۡقِتَالُ. موضع كلمتين لأنه في الوصل وحده؛
    والصورة المخالفة بكسر الميم، والصورة الأخرى (ضم الهاء) بـ "form": "damm"."""
    return [(k, NEXT[k], t[:-1] + '\u0650 ' + W[NEXT[k]]) for k, t in words
            if t.endswith('هِمُ') and k in NEXT and W[NEXT[k]][0] == 'ٱ']


# هاء ضمير الجمع والمثنى المكسورة بعد ياء ساكنة: عليهم، فيهما، أيديهنّ
HA_YA = re.compile('يۡ?هِ(?=مَا|م|نّ)')
HA_THALATH = re.compile('(?:عَلَي|إِلَي|لَدَي)ۡهِم(?!َ)')


def ha_damir(words, kind, keys=()):
    """ضم هاء الضمير: 'thalath' عليهم وإليهم ولديهم، 'ya' سائر ما بعد ياء ساكنة، 'keys' كلمات معدودة (ما زالت ياؤه).
    ويخرج ما بعده ساكن (عليهمُ القتال): له قاعدته (mim_sakin)."""
    out = []
    for k, t in words:
        if t.endswith('مُ'): continue
        if kind == 'keys':
            if k in keys: out.append((k, k, re.sub('هِ(?=مۡ?[\u06D6-\u06DC]*$)', 'هُ', t)))
        elif HA_YA.search(t) and bool(HA_THALATH.search(t)) == (kind == 'thalath'):
            out.append((k, k, HA_YA.sub(lambda m: m.group(0)[:-1] + '\u064F', t)))
    return out


# هاء «هو» و«هي» بعد الواو والفاء واللام: وَهُوَ فَهُوَ لَهُوَ وَهِيَ فَهِيَ لَهِيَ (الشاطبية 449)
HUWA = re.compile('^([\u0648\u0641\u0644]\u064E)\u0647([\u064F\u0650])([\u0648\u064A]\u064E)([\u06D6-\u06DC]?)$')


def ha_huwa(words):
    """الموضع كلمة واحدة، والوجه المخالف بسكون الهاء: وَهُوَ ← وَهۡوَ."""
    out = []
    for k, t in words:
        m = HUWA.match(t)
        if m: out.append((k, k, m.group(1) + 'ه\u06E1' + m.group(3) + m.group(4)))
    return out


# ——— الإدغام الكبير: المثلان ———
HARAKA = set('\u064E\u064F\u0650')
# التنوين، ومعه علامة الإقلاب (ميم صغيرة فوق الحرف أو تحته) وهي تنوين في رسم المصحف
TANWIN = set('\u064B\u064C\u064D\u08F0\u08F1\u08F2\u06E2\u06ED')
SAME = {'ة': 'ت', 'ى': 'ي'}


def letters(t):
    """الحروف بحركاتها: [(الحرف، علاماته)]؛ والعلامات الصغيرة (صلة الهاء ونحوها) تتبع حرفها."""
    out = []
    for c in t:
        if '\u0621' <= c <= '\u064A' or c == '\u0671': out.append([c, set()])
        elif out: out[-1][1].add(c)
    return out


def idgham_form(t, t2):
    """صورة الوجه المدغم: الأول بلا حركته ولا صلته، والثاني مشدد الأول."""
    a = re.sub('[\u064E\u064F\u0650\u06E5\u06E6\u06D6-\u06DC]+$', '', t)
    return a + ' ' + t2[0] + '\u0651' + t2[1:]


def mithlayn(words, exclude=()):
    """المثلان في كلمتين: آخر الكلمة متحرك (لا منوّن ولا مشدد) وأول التي تليها مثله، في السورة نفسها،
    ولو كان آخر آية. يُخرج تاء الضمير (كنتُ، أنتَ) لأنها مانع متفق عليه، والهمز والألف لا يُدغمان.
    والتقاؤهما خطًّا: ما بينهما ألف مكتوبة (أنا نذير) يخرج، والصلة غير مكتوبة (إنه هو) فتدخل."""
    out = []
    for i, (k, t) in enumerate(words[:-1]):
        k2, t2 = words[i + 1]
        if k.split(':')[0] != k2.split(':')[0] or k in exclude: continue
        c, m = letters(t)[-1]
        c2 = letters(t2)[0][0]
        if SAME.get(c, c) != SAME.get(c2, c2) or c in 'ءأإؤئآا' or c2 == 'ٱ': continue
        if not (m & HARAKA) or '\u0651' in m or m & TANWIN: continue
        skel = ''.join(x for x, _ in letters(t)).replace('أ', 'ا')
        if c == 'ت' and (skel.endswith('كنت') or skel.endswith('انت')): continue    # تاء المتكلم والمخاطب
        out.append((k, k2, idgham_form(t, t2)))
    return out


def mithlayn_kalima(words, forms):
    """المثلان في كلمة: الكلمات المسماة وحدها، بصورتها المدغمة."""
    return [(k, k, forms[k]) for k, t in words if k in forms]


# ——— الإدغام الكبير: المتقاربان والمتجانسان (الشاطبية 136–153) ———
# الحرف الأول ← ما يدغم فيه
TAQARUB = {'ح': 'ع', 'ق': 'ك', 'ك': 'ق', 'ج': 'تش', 'ش': 'س', 'ض': 'ش', 'س': 'زش', 'د': 'تسذشضثزصظج',
           'ت': 'ثذزسشصضظجط', 'ث': 'تسذشض', 'ذ': 'سص', 'ر': 'ل', 'ل': 'ر', 'ن': 'رل', 'م': 'ب', 'ب': 'م'}
# ما لم يقع إلا في مواضع معدودة: الحرفان ← مواضعهما (بمعرّف الكلمة الأولى)
ONLY = {'حع': {'3:185:11'}, 'جت': {'70:3:4'}, 'جش': {'48:29:33'}, 'شس': {'17:42:12'}, 'ضش': {'24:62:27'},
        'سز': {'81:7:2'}, 'سش': {'19:4:8'}}
MADD_SMALL = set('\u06E5\u06E6\u06E7')
skel = lambda t: ''.join(x for x, _ in letters(t)).replace('أ', 'ا')


def sakin_before(L):
    """ما قبل الحرف الأخير ساكن: حرف بلا حركة (مد أو سكون)، أو حرف مد صغير مكتوب (داوۥد، إبراهـۧم)."""
    if len(L) < 2: return False
    m = L[-2][1]
    return not (m & HARAKA) or bool(m & MADD_SMALL) or ('\u0651' not in m and '\u06E1' in m)


def mutaqaribayn(words, exclude=(), add=(), forms=None):
    """المتقاربان في كلمتين للسوسي بشروط الشاطبية: الأول متحرك غير منوّن ولا مشدد ولا تاء خطاب ولا مجزوم،
    وقيود كل حرف: القاف والكاف والنون بعد متحرك (إلا «نحن» عند اللام)، والدال والراء واللام لا تدغم مفتوحة بعد ساكن
    (إلا الدال في التاء و«قال»)، والتاء المفتوحة بعد ساكن تاء خطاب (إلا ما بعد ألف فمعدود)، والباء في «يعذب من» وحدها.
    والميم عند الباء لها قاعدة مستقلة (إخفاء لا إدغام)."""
    out = []
    for i, (k, t) in enumerate(words[:-1]):
        k2, t2 = words[i + 1]
        if k.split(':')[0] != k2.split(':')[0] or k in exclude: continue
        if forms and k in forms:        # ما خالف فيه نص حفص قراءة السوسي (كاد يزيغ: تزيغ)
            out.append((k, k2, forms[k])); continue
        L = letters(t); c, m = L[-1]; c = SAME.get(c, c) if c == 'ة' else c
        c2 = letters(t2)[0][0]
        if c2 == 'ٱ' or c not in TAQARUB or c2 not in TAQARUB[c] or c == 'م': continue
        if k not in add:
            if not (m & HARAKA) or '\u0651' in m or m & TANWIN: continue
            pair, sk, fat, sak = c + c2, skel(t), '\u064E' in m, sakin_before(L)
            if pair in ONLY and k not in ONLY[pair]: continue
            if c in 'قكن' and sak and not (sk.endswith('نحن') and c2 == 'ل'): continue
            if c in 'درل' and fat and sak and not (c == 'د' and c2 == 'ت') and not (c == 'ل' and sk.endswith('قال')): continue
            if c == 'ت' and letters(t)[-1][0] == 'ت' and sak: continue      # تاء الخطاب والمتكلم
            if c == 'ت' and fat and sak: continue                            # التاء المفتوحة بعد ألف: معدودة في add
            if c == 'ب' and not (sk.endswith('عذب') and skel(t2) == 'من'): continue
        out.append((k, k2, idgham_form(t, t2)))
    return out


def mim_ba(words, exclude=()):
    """الميم المتحركة قبل الباء بعد متحرك: تسكن فتخفى عند الباء."""
    out = []
    for i, (k, t) in enumerate(words[:-1]):
        k2, t2 = words[i + 1]
        if k.split(':')[0] != k2.split(':')[0] or k in exclude: continue
        L = letters(t); c, m = L[-1]
        if c != 'م' or letters(t2)[0][0] != 'ب': continue
        if not (m & HARAKA) or '\u0651' in m or m & TANWIN or sakin_before(L): continue
        out.append((k, k2, re.sub('[\u064E\u064F\u0650]+$', '\u06E1', t) + ' ' + t2))
    return out


def qaf_kaf(words, extra=()):
    """القاف في الكاف في كلمة: بعد متحرك وبعد الكاف ميم جمع (خلقكم، يرزقكم)، ومعه ما سُمّي (طلقكن)."""
    out = []
    for k, t in words:
        x = re.search('[\u064E\u064F\u0650\u0651](ق[\u064E\u064F\u0650])(ك\u064Fم)', t)
        if x or k in extra:
            f = re.sub('ق[\u064E\u064F\u0650]ك', 'ك\u0651', t, count=1)
            out.append((k, k, f))
    return out


# ——— هاء الكناية ———
WAQF = re.compile('[\u06D6-\u06DC]+$')
SMALL = {'\u0650': '\u06E6', '\u064F': '\u06E5'}    # الكسرة توصل بياء صغيرة، والضمة بواو صغيرة


def ha_split(t):
    """كلمة آخرها هاء الكناية: (ما قبل الهاء مع الهاء، حركتها، علامة الوقف بعدها). وحركتها الكسرة إن كانت ساكنة في حفص."""
    w = WAQF.search(t)
    mark = w.group(0) if w else ''
    body = t[:len(t) - len(mark)].rstrip('\u06E5\u06E6\u0653')
    m = re.search('\u0647([\u064F\u0650\u06E1])$', body)
    if not m: return None
    return body[:-1], ('\u0650' if m.group(1) == '\u06E1' else m.group(1)), mark


def ha_form(t, mode, nxt=''):
    """صورة الهاء: sukun إسكان، qasr قصر (حركة بلا صلة)، ishba إشباع (صلة)، ومعها المد قبل الهمز في الصلة."""
    b, h, mark = ha_split(t)
    if mode == 'sukun': return b + '\u06E1' + mark
    if mode == 'qasr': return b + h + mark
    return b + h + SMALL[h] + ('\u0653' if nxt[:1] in HAMZ else '') + mark


def ha_sila(words, exclude=(), add=()):
    """هاء الكناية بعد ساكن وقبل متحرك في الآية نفسها (منه، فيه، اجتباه، عقلوه): يصلها ابن كثير.
    الساكن قبلها: حرف عليه سكون، أو حرف مد بلا حركة، أو ألف صغيرة. ما بعده همزة وصل ساكن فلا صلة،
    وآخر الآية يوقف عليه بالسكون. والهاء الأصلية (وجه) وما ليس ضميرًا مفردًا يُستثنى بـ exclude."""
    out = []
    for i, (k, t) in enumerate(words[:-1]):
        if k in exclude: continue
        k2, t2 = words[i + 1]
        if k not in add:
            sp = ha_split(t)
            if not sp or t.rstrip('\u06D6\u06D7\u06D8\u06D9\u06DA\u06DB\u06DC')[-1] not in '\u064F\u0650': continue
            L = letters(sp[0])
            if len(L) < 2: continue
            c, marks = L[-2]
            if not ('\u06E1' in marks or '\u0670' in marks or (c in 'اىيو' and not set(marks) & (HARAKA | TANWIN | {'\u0651'}))):
                continue
            if k.split(':')[:2] != k2.split(':')[:2] or t2[0] == 'ٱ': continue
        out.append((k, k, ha_form(t, 'ishba', t2)))
    return out


def ha_words(words, keys=()):
    """كلمات هاء الكناية المسماة في الباب (يؤده، يرضه...)؛ صورها لكل وجه بـ "form" في الوجه."""
    return [(k, k, t) for k, t in words if k in keys]


def hadhf(words, keys=()):
    """حذف أبي جعفر الهمزة في الكلمات المسماة: المضمومة بعد كسر ويُضم ما قبلها (مستهزُون)، والمكسورة بعد كسر (متكِين)،
    والمضمومة بعد فتح (يطَون)، والمفتوحة بعد فتح (متكًا)."""
    H = '(?:\u0621{0}|\u0640\u0654{0}|\u0640{0}\u0654)'
    out = []
    for k, t in words:
        if k not in keys: continue
        f = re.sub('\u0650' + H.format('\u064F') + '(?=و)', '\u064F', t)
        f = re.sub('\u0650' + H.format('\u0650') + '(?=ي)', '\u0650', f)
        f = re.sub('\u064E' + H.format('\u064F') + 'و', '\u064Eو\u06E1', f)
        f = re.sub('\u064E' + H.format('\u08F0') + '(?=ا)', '\u08F0', f)
        assert f != t, (k, t)
        out.append((k, k, f))
    return out


def imala(words, keys=()):
    """إمالة أول ألف في الكلمات المسماة غير ألف البدل، بعلامة الإمالة تحت الحرف قبلها: طُغۡيٰ۪نِهِمۡ، ءَاذ۪انِهِم."""
    out = []
    for k, t in words:
        if k not in keys: continue
        m = [x for x in re.finditer('\u064E(?=ا(?!\u06DF|\u0652)|\u0670)', t) if t[:x.start()] != 'ء'][0]
        a = t[m.end()]
        out.append((k, k, t[:m.start()] + ('\u0670\u06EA' if a == '\u0670' else '\u06EAا') + t[m.end() + 1:]))
    return out


# ——— المد والقصر ———
MADD_L = 'اىويٰۥۦ'
HAMZA_C = 'ءأإؤئ\u0654\u0655'
NIDA = re.compile('^(?:[وفأ]\u064E)?(?:يَٰٓ|هَٰٓ)')    # ياء النداء وهاء التنبيه الموصولتان رسمًا (يا أيها، هؤلاء): منفصل
NO_BADAL = re.compile('إِسۡرَٰٓءِيلَ|ؤَاخِذ')            # ياء إسرائيل وألف يؤاخذ: القصر للجميع
SAWAT = re.compile('سَوۡءَٰت')
NO_LIN = ('18:58:19', '81:8:2')                       # موئلا والموءودة: قصر الواو للجميع


def munf_end(w, nxt):
    """آخر الكلمة حرف مد عليه علامة المد وأول ما بعدها همز: المنفصل."""
    if not nxt or nxt[0] not in 'ءأإؤئآ': return False
    tt = re.sub('[\u06D6-\u06DC]+$', '', w).rstrip('\u06DF\u0652\u06E0')
    if tt.endswith('ا') and len(tt) > 1 and tt[-2] == '\u0653': tt = tt[:-1]    # قالوٓا
    return bool(re.search('[' + MADD_L + '][\u064E\u064F\u0650\u0670]?\u0653$', tt))


def mutt(t):
    """حرف مد عليه علامة المد بعده همز في الكلمة: المتصل (بعد ياء النداء وهاء التنبيه)."""
    m = NIDA.match(t)
    return bool(re.search('[' + MADD_L + ']\u0653ـ?[' + HAMZA_C + ']', t[m.end():] if m else t))


def badal(t):
    """حرف مد بعد همز في الكلمة (آمنوا، أوتوا، إيمان، الآخرة)، إلا بعد ساكن صحيح متصل (القرآن) وما استُثني."""
    if NO_BADAL.search(t): return False
    L = []
    for c in t:
        if '\u0621' <= c <= '\u064A' or c in 'ٱـ': L.append([c, set()])
        elif L: L[-1][1].add(c)
    for i in range(len(L) - 1):
        c, m = L[i]
        hamz = c in 'ءأإؤئ' or bool(m & {'\u0654', '\u0655'})
        if c == 'آ' or (c == 'أ' and '\u0653' in m): ok = True
        elif not hamz: continue
        else:
            n, nm = L[i + 1]
            har = m & {'\u064E', '\u064F', '\u0650'}
            ok = ('\u064E' in har and (n == 'ا' or '\u0670' in m)) or ('\u064F' in har and (n == 'و' or '\u06E5' in m)) \
                or ('\u0650' in har and (n == 'ي' or '\u06E6' in m))
            if ok and n in 'اوي' and '\u0670' not in m and '\u06E5' not in m and '\u06E6' not in m \
                    and nm & {'\u064E', '\u064F', '\u0650', '\u0651', '\u06E1', '\u0652', '\u064B', '\u064C', '\u064D'}:
                ok = False
        if not ok: continue
        if i > 0 and '\u06E1' in L[i - 1][1] and L[i - 1][0] not in 'اويى' \
                and not (L[i - 1][0] == 'ل' and i > 1 and L[i - 2][0] == 'ٱ'): continue    # بعد ساكن صحيح، لا لام التعريف (الآخرة، الإيمان)
        return True
    return False


def lin(t):
    """الياء والواو الساكنتان بعد فتح وبعدهما همز في الكلمة (شيء، سوء)."""
    return bool(re.search('\u064E[يو]\u06E1ـ?[' + HAMZA_C + ']', t))


def madd(words, kind):
    """أنواع المد: munf (منفصل بين كلمتين)، و«نوع» الكلمة الواحدة بما اجتمع فيها:
    in (منفصل حكمي)، mutt، badal، lin، وما اجتمع منها مفصولًا بـ «+» (in+mutt، mutt+badal، in+badal)، وsawat."""
    out = []
    for i, (k, t) in enumerate(words):
        if kind == 'munf':
            if i + 1 < len(words) and k.split(':')[:2] == words[i + 1][0].split(':')[:2] and munf_end(t, words[i + 1][1]):
                out.append((k, words[i + 1][0], t + ' ' + words[i + 1][1]))
            continue
        if SAWAT.search(t):
            if kind == 'sawat': out.append((k, k, t))
            continue
        f = [x for x, ok in (('in', bool(NIDA.match(t))), ('mutt', mutt(t)), ('badal', badal(t)),
                             ('lin', lin(t) and k not in NO_LIN)) if ok]
        if '+'.join(f) == kind: out.append((k, k, t))
    return out


# ——— الهمزتان من كلمتين ———
VOW = {'\u064E': 'F', '\u064F': 'D', '\u0650': 'K'}


def hamzatan2(words, kind, exclude=(), only=()):
    """همزتا قطع متلاصقتان وصلًا من كلمتين في الآية نفسها: آخر الأولى همزة متحركة (لا منونة) وأول الثانية همزة قطع.
    kind حركتاهما: FF، KK، DD (المتفقتان)، FK، FD، DF، KF، DK (المختلفتان)."""
    out = []
    for i, (k, t) in enumerate(words[:-1]):
        k2, t2 = words[i + 1]
        if k in exclude or (only and k not in only) or k.split(':')[:2] != k2.split(':')[:2]: continue
        m = re.search('[ءأؤئ]([\u064E\u064F\u0650])[\u06D6-\u06DC]*$', t)
        if not m: continue
        if t2[0] == 'آ': v2 = 'F'
        elif t2[0] in 'أإء' and len(t2) > 1 and t2[1] in VOW: v2 = VOW[t2[1]]
        else: continue
        if VOW[m.group(1)] + v2 == kind: out.append((k, k2, t + ' ' + t2))
    return out


# ——— الهمز المفرد ———
HAMZ_SAKIN = re.compile('[أؤئء]\u06E1|ـ\u0654\u06E1|ـ\u06E1\u0654')


def ibdal_sakin(t):
    """إبدال كل همز ساكن حرف مد من جنس حركة ما قبله: يُؤۡمِنُونَ ← يُومِنُونَ، يَأۡكُلُ ← يَاكُلُ، بِئۡسَ ← بِيسَ."""
    def rep(m):
        before = t[:m.start()]
        h = next((c for c in reversed(before) if c in '\u064E\u064F\u0650'), '\u064E')
        return {'\u064E': 'ا', '\u064F': 'و', '\u0650': 'ي'}[h]
    return HAMZ_SAKIN.sub(rep, t)


def hamz_sakin(words, exclude=(), forms=None):
    """كل كلمة فيها همز ساكن في نص حفص، وصورة الإبدال؛ ومن يبدل في أي كلمة يُقيَّد بـ only/except في الوجه."""
    forms = forms or {}
    return [(k, k, forms.get(k) or ibdal_sakin(t)) for k, t in words if k not in exclude and HAMZ_SAKIN.search(t)]


# ——— النقل والسكت ———
NAQL_END = re.compile('(?:\u064Eو\u06E1اْ|[^\u0627\u0648\u064A\u0649 ]\u06E1|[\u064C\u064D\u08F1\u08F2]|\u064B\u0627?|\u08F0\u0627?|\u064E[يو]\u06E1)$')
NAQL_START = re.compile('^(?:[أإآ]|ءَا)')
LAM_HAMZ = re.compile('(ٱ|لِ)لۡ(أ|إ|ـ)([\u064E\u064F\u0650]?)(\u0670?)(\u0654?)([\u064E\u064F\u0650]?)\u0653?')
SHAY = re.compile('شَيۡ(?=ء|ـ)')


def _haraka(t):
    m = re.match('^(?:ءَا|[أإآ])([\u064E\u064F\u0650]?)', t)
    h = m.group(1) or ('\u0650' if t[0] == 'إ' else '\u064E')
    return h, 'ا' + t[m.end():]


def naql(words, kind, exclude=(), only=()):
    """kalimatayn: ساكن صحيح آخر الكلمة (أو تنوين أو لين) قبل همز قطع في الآية نفسها، غير ميم الجمع (موضع كلمتين، بصورة ورش)؛
    lam: لام التعريف قبل الهمز في كلمة؛ shay: «شيء، شيئا» في غير آخر الآية. only: هذه المواضع وحدها (بالكلمة الأولى)."""
    out = []
    for i, (k, t) in enumerate(words):
        if k in exclude or (only and k not in only): continue
        last = i + 1 == len(words) or words[i + 1][0].split(':')[:2] != k.split(':')[:2]
        if kind == 'kalimatayn':
            if last: continue
            k2, t2 = words[i + 1]
            b = re.sub('[\u06D6-\u06DC]+$', '', t)
            if is_mim(b) or not NAQL_END.search(b) or not NAQL_START.match(t2): continue
            h, rest = _haraka(t2)
            if b.endswith('\u06E1'): w1 = b[:-1] + h
            elif b.endswith('وۡاْ'): w1 = b[:-3] + h + 'اْ'            # واو اللين بعدها ألف الفرق (خلوا إلى)
            else: w1, rest = b, 'ا' + h + rest[1:]    # التنوين: تُكتب الحركة على الألف
            out.append((k, k2, w1 + ' ' + rest))
        elif kind == 'lam':
            m = LAM_HAMZ.search(t)
            if not m or m.start() > 4: continue
            h = m.group(3) or m.group(6) or ('\u0650' if m.group(2) == 'إ' else '\u064E')
            out.append((k, k, t[:m.start()] + m.group(1) + 'ل' + h + 'ا' + t[m.end():]))
        elif kind == 'shay':
            if not last and SHAY.search(t): out.append((k, k, t))
    return out


def sakt_form(a, pair):
    """صورة السكت: علامة السكت بعد الساكن (آخر الكلمة الأولى، أو لام التعريف، أو ياء شيء)."""
    t = W[a]
    if pair: return re.sub('[\u06D6-\u06DC]+$', '', t) + '\u06DC ' + W[NEXT[a]]
    m = LAM_HAMZ.search(t)
    if m: return t[:m.start()] + m.group(1) + 'لۡ\u06DC' + t[m.start() + len(m.group(1)) + 2:]
    return SHAY.sub('شَيۡ\u06DC', t, count=1)


# ——— وقف حمزة وهشام على الهمز (القياسي) ———
WH_MARK = re.compile('[ً-ٰٟۖ-ࣰۭ-ࣳ]')
TANW = {'ً': 'َ', 'ࣰ': 'َ', 'ٌ': 'ُ', 'ࣱ': 'ُ', 'ٍ': 'ِ', 'ࣲ': 'ِ'}
MADDA = {'َ': 'ا', 'ُ': 'و', 'ِ': 'ي'}


def _toks(t):
    """حروف الكلمة بعلاماتها [[الحرف، العلامات]]؛ والهمزة على الكرسي (ـٔ) حرف واحد."""
    out = []
    for c in t:
        if c == 'ٔ' and out and out[-1][0] == 'ـ': out[-1][0] = 'ـٔ'
        elif WH_MARK.match(c) and out: out[-1][1] += c
        else: out.append([c, ''])
    return out


def _har(m):
    for c in m:
        if c in MADDA: return c
        if c in TANW: return TANW[c]
    return None


def hamza_waqf(k, t, final_only=False, zaid_keys=()):
    """صورة الوقف على الكلمة لحمزة (ولهشام في المتطرفة وحدها: final_only) على قياس الشاطبية، وأنواع التغيير فيها.
    لا يدخل: الهمز أول الكلمة، والمتوسط بزائد (وأنتم، بأي، يا أيها، ها أنتم، لام التعريف)، ووجوه اتباع الرسم."""
    T = _toks(re.sub('[ۖ-ۜ]+$', '', t))
    n = len(T)
    while n and T[n - 1][0] in 'اى' and '۟' in T[n - 1][1]: n -= 1     # ألف مزيدة رسمًا (يبدؤا)
    out, ops = [list(x) for x in T], []
    for i in range(1, n):
        c, m = T[i]
        if not (c in 'ءأإؤئ' or c == 'ـٔ'): continue
        pre = ''.join(x[0] for x in T[:i])
        if re.fullmatch('[وفبلك]|[وف][بلك]|.{0,2}[ٱل]ل', pre): continue     # متوسط بزائد
        if re.fullmatch('[وفأ]?[يه]', pre) and '\u0670' in T[i - 1][1]: continue     # يا أيها، ها أنتم
        talif = i == n - 2 and T[n - 1][0] == 'ا' and set(m) & {'ً', 'ࣰ'}     # دعاءً، جزءًا: متوسطة
        final = i == n - 1
        if final_only and not final: continue
        h, sak = _har(m), 'ۡ' in m
        if not h and not sak: ops.append('odd'); continue
        j = i - 1
        while j > 0 and T[j][0] == 'ا' and set(T[j][1]) & {'\u06DF', '\u0652'}: j -= 1                     # ألف مزيدة رسمًا (مائة)
        p, pm = T[j]
        ph = _har(pm)
        alif = (p == 'ا' and not ph) or 'ٰ' in pm
        if (sak or (final and ph and not alif)) and ph:
            out[i] = [MADDA[ph], '']; ops.append('ibdal')
        elif alif:
            if final: out[i] = ['', '']; ops.append('alif_final')
            else: ops.append('alif_mid')
        elif not ph and not sak:                                            # قبلها ساكن
            zaid = k in zaid_keys and p in 'وي' and 'ۡ' not in pm
            pm2 = pm.replace('ٓ', '')
            if zaid:
                out[j] = [p, 'ّ' + ('' if final else (h or '') + ('ٰ' if 'ٰ' in m else ''))]; out[i] = ['', '']; ops.append('idgham')
            else:
                out[j] = [p, pm2.replace('ۡ', '') + ('ۡ' if final else (h or '') + ('ٰ' if 'ٰ' in m else ''))]; out[i] = ['', '']; ops.append('naql')
        elif h == 'َ' and ph in 'ُِ':
            out[i] = [MADDA[ph] if ph == 'ِ' else 'و', 'َ']
            if c == 'ئ' or ph == 'ِ': out[i][0] = 'ي'
            ops.append('ya' if ph == 'ِ' else 'waw')
        else:
            ops.append('bb')
    if not ops: return None, ()
    s = ''.join(a + b for a, b in out) + ''.join(a + b for a, b in T[n:])
    return s, tuple(ops)


WH_ZAID = set()


def waqf_hamza(words, ops, hisham, zaid=()):
    """مواضع وقف حمزة التي أنواع تغييرها ops بالضبط؛ hisham: none (لا تغيير لهشام)، same (صورته صورة حمزة)، diff.
    zaid: الكلمات التي قبل همزها واو أو ياء زائدتان (قروء، بريء، خطيئة) — من ملف الصرف."""
    WH_ZAID.update(zaid)
    out = []
    for k, t in words:
        f, o = hamza_waqf(k, t, False, WH_ZAID)
        if not o or sorted(set(o)) != sorted(ops): continue
        g, _ = hamza_waqf(k, t, True, WH_ZAID)
        h = 'none' if not g else 'same' if g == f else 'diff'
        if h == hisham: out.append((k, k, f))
    return out


# ——— الإدغام الصغير: ذال إذ، دال قد، تاء التأنيث، لام هل وبل ———
SAGHIR = {'idh': '^[وف]?َ?إِذۡ$', 'qad': '^[وف]?َ?(?:لَ)?قَدۡ$', 'ta': '[^ٱ]َتۡ$', 'hal': '^[وفأ]?َ?(?:هَلۡ|بَلۡ)$', 'hal_only': '^[وفأ]?َ?هَلۡ$'}


def idgham_saghir(words, word, letters, only=(), exclude=()):
    """الكلمة (word: idh، qad، ta، hal) ساكنة الآخر، وأول الكلمة بعدها في الآية نفسها أحد الحروف letters؛
    موضع كلمتين بصورة الإدغام (الحرف الأخير يُدغم في الأول فيُشدَّد)."""
    out = []
    rx = re.compile(SAGHIR[word])
    for i, (k, t) in enumerate(words[:-1]):
        if (only and k not in only) or k in exclude: continue
        b = re.sub('[\u06D6-\u06DC]+$', '', t)
        if not rx.search(b): continue
        k2, t2 = words[i + 1]
        if k2.split(':')[:2] != k.split(':')[:2] or t2[0] not in letters: continue
        t2d = t2[0] + ('' if t2[1:2] == '\u0651' else '\u0651') + t2[1:]
        out.append((k, k2, b[:-1] + ' ' + t2d))
    return out


def fixed(words, occ):
    """مواضع معدودة بأعيانها: [[الكلمة الأولى، الأخيرة، صورة الوجه الآخر]، ...] (حروف قربت مخارجها ونحوها)."""
    return [tuple(o) for o in occ]


MATCH = {'fixed': fixed, 'mim_jam': mim_jam, 'mim_sakin': mim_sakin, 'ha_damir': ha_damir, 'ha_huwa': ha_huwa, 'mithlayn': mithlayn, 'mithlayn_kalima': mithlayn_kalima,
         'mutaqaribayn': mutaqaribayn, 'mim_ba': mim_ba, 'qaf_kaf': qaf_kaf,
         'ha_sila': ha_sila, 'ha_words': ha_words, 'hadhf': hadhf, 'imala': imala, 'madd': madd, 'hamzatan2': hamzatan2, 'hamz_sakin': hamz_sakin, 'naql': naql, 'waqf_hamza': waqf_hamza, 'idgham_saghir': idgham_saghir}

words = hafs_words()
W = dict(words)
NEXT = {k: k2 for (k, _), (k2, _) in zip(words, words[1:]) if k.split(':')[:2] == k2.split(':')[:2]}
out = [f"-- مولَّد بـ scripts/gen_usul.py من {spec_path} — لا يُحرَّر يدويًا", f"-- {spec['title']}",
       "-- كل السجلات «مسودة» حتى تُراجع.", "SET search_path = maknaz, quran, public;", ""]
for s in spec.get('sources', []):
    out.append(f"INSERT INTO sources (title, short_title, author, author_death_hijri, kind, khizana_book_id) SELECT "
               f"{q(s['title'])}, {q(s['short'])}, {q(s['author'])}, {s['death']}, {q(s['kind'])}, {q(s.get('khizana'))} "
               f"WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = {q(s['short'])});")
for b in spec.get('abwab', []):
    out.append(f"INSERT INTO abwab (name, parent_id, sort_order) VALUES ({q(b['name'])}, (SELECT id FROM abwab WHERE name = {q(b['parent'])}), {b['sort']}) "
               f"ON CONFLICT (name) DO NOTHING;")
for k, t in spec['texts'].items():
    text = (root / t['file']).read_text(encoding='utf-8').strip().split('\n')[t['line'] - 1]
    out.append(f"INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES "
               f"({src(t['source'])}, {q(t.get('volume'))}, {q(t['page'])}, {q(text)}, {q(tag + ':' + k)});")
# أبيات الشواهد: تُحمَّل ملفات المتون (9xx) بعد ملفات الأصول، فيُدرج هنا كل بيت مستشهد به لم يُذكر في "verses"
# بنصه من ملف المتن في data/mutun/src، وإلا سقط ربط الشاهد بصمت (ON CONFLICT لا يمس ما أدخله الفرش من رموز)
MATN_SRC = {'الشاطبية': 'data/mutun/src/shatibiyya_7754.txt', 'الدرة': 'data/mutun/src/durra_7749.txt', 'الطيبة': 'data/mutun/src/tayyiba_7795.txt'}
_matn = {}
def matn_verse(short, no):
    if short not in _matn:
        _matn[short] = {}
        for line in (root / MATN_SRC[short]).read_text(encoding='utf-8').split('\n'):
            line = line.strip()
            if ' - ' not in line or line.startswith(('#', '@')):
                continue
            n, body = line.split(' - ', 1)
            body = re.sub(r'\s*\(¬[٠-٩0-9]+\)', '', body)
            _matn[short][int(n.translate(str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')))] = [x.strip() for x in body.split('…')]
    return _matn[short][no]
have = {(v['source'], v['no']) for v in spec.get('verses', [])}
for ru in spec['rules']:
    for w in ru['wujuh']:
        for sh in w.get('shahid', []):
            if tuple(sh) not in have and sh[0] in MATN_SRC:
                have.add(tuple(sh))
                sadr, ajuz = matn_verse(*sh)
                spec.setdefault('verses', []).append({'source': sh[0], 'no': sh[1], 'sadr': sadr, 'ajuz': ajuz, 'rumuz': None})
for v in spec.get('verses', []):
    out.append(f"INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES "
               f"({src(v['source'])}, {v['no']}, {q(v['sadr'])}, {q(v['ajuz'])}, {'NULL' if v['rumuz'] is None else q(json.dumps(v['rumuz'], ensure_ascii=False))}) "
               f"ON CONFLICT (source_id, verse_no) DO NOTHING;")
out.append("")
# قيد النسبة بمواضع بعينها: "only" (فيها وحدها) و"except" (إلا فيها)، بمعرّف الكلمة الأولى
keys = lambda ks: 'NULL::text[]' if not ks else 'ARRAY[' + ', '.join(q(k) for k in ks) + ']::text[]'
st = lambda key: f"(SELECT id FROM source_texts WHERE notes = {q(tag + ':' + key)})"
report = []
for ru in spec['rules']:
    m = dict(ru['match'], **({'marja': MARJA} if MARJA != 'sd' else {}))
    occ = MATCH[m['fn']](words, **m.get('args', {}))
    report.append((ru['title'], len(occ), Counter(re.sub('[^ء-ي]', '', t.split(' ')[0])[-3:] for _, _, t in occ).most_common(8)))
    t0 = spec['texts'][ru['text']]
    out.append(f"-- {ru['title']}: {len(occ)} موضعًا")
    out.append(f"INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES "
               f"((SELECT id FROM abwab WHERE name = {q(ru['bab'])}), {q(ru['title'])}, {q(ru['rule'])}, "
               f"{q(json.dumps(m, ensure_ascii=False))}, {src(t0['source'])}, {st(ru['text'])});")
    rid = f"(SELECT id FROM usul_rules WHERE title = {q(ru['title'])} AND COALESCE(conditions->>'marja', 'sd') = {q(MARJA)})"
    for w in ru['wujuh']:
        if w.get('hafs'): continue
        for a in w['who']:
            riwaya = f"riwaya({q(a['qari'])}, {q(a['p'])})" if a.get('qari') else 'NULL'
            out.append(f"INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ({rid}, person({q(a['p'])}), {riwaya}, {'true' if a.get('khulf') else 'false'}) ON CONFLICT DO NOTHING;")
    out.append("DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);")
    for i in range(0, len(occ), 500):
        out.append("INSERT INTO occ (k1, k2, t) VALUES\n  " + ",\n  ".join(f"({q(a)}, {q(b)}, {q(t)})" for a, b, t in occ[i:i + 500]) + ";")
    # موضع فيه فرش على الكلمات نفسها، أو حكم من الباب نفسه، لا تُضاف إليه القاعدة؛
    # وما فيه حكم من باب آخر (البأساء: مد متصل) يُجعل للقاعدة موضعًا في طبقة أخرى (db/004_span_layers.sql)
    out.append(f"UPDATE occ SET sid = span_for_bab(k1, k2, {q(ru['bab'])}, {q(MARJA)});")
    out.append("DELETE FROM occ WHERE sid IS NULL;")
    if ru.get('skip_overlap'):    # ولا ما دخل في موضع فرش أوسع (كلمات متتالية)
        out.append("DELETE FROM occ o USING spans s1, spans s2 WHERE s1.id = o.sid AND s2.surah_no = s1.surah_no AND s2.id <> s1.id "
                   "AND s2.from_slot <= s1.to_slot AND s2.to_slot >= s1.from_slot AND EXISTS (SELECT 1 FROM wujuh w WHERE w.span_id = s2.id AND w.kind = 'farsh');")
    for w in sorted(ru['wujuh'], key=lambda w: not w.get('hafs')):    # وجه حفص أولًا ثم وجه القاعدة، بترتيب ثابت
        text = 'hafs_text(o.k1, o.k2)' if w.get('hafs') else 'o.t'
        if not w.get('hafs') and (w.get('form') or w.get('forms')):    # صورة لكل وجه: "form" اسم صورة الهاء، و"forms" نص لكل موضع
            fx = {}
            for a, _, _ in occ:
                if a in w.get('forms', {}): fx[a] = w['forms'][a]
                elif w.get('form') in ('sakt', 'sakt2'): fx[a] = sakt_form(a, w['form'] == 'sakt2')
                elif w.get('form') == 'damm': fx[a] = W[a].replace('هِمُ', 'هُمُ') + ' ' + W[NEXT[a]]
                elif w.get('form') == 'hisham': fx[a] = hamza_waqf(a, W[a], True, WH_ZAID)[0]
                elif w.get('form'): fx[a] = ha_form(W[a], w['form'], W.get(NEXT.get(a), ''))
            text = ("COALESCE((SELECT x.f FROM (VALUES " + ", ".join(f"({q(a)}, {q(f)})" for a, f in fx.items())
                    + ") x(k, f) WHERE x.k = o.k1), o.t)")
        rows = []
        for a in w['who']:
            riwaya = f"riwaya({q(a['qari'])}, {q(a['p'])})" if a.get('qari') else 'NULL::int'
            # النسبة بعبارة مصدر ("text")، أو إلى مصدر بلا عبارة ("source") كالمتن فيما سكت عنه فهو على أصله
            tt = spec['texts'][a['text']] if a.get('text') else {'source': a['source'], 'page': a.get('page')}
            rows.append(f"(person({q(a['p'])}), {riwaya}, {'true' if a.get('khulf') else 'false'}, {src(tt['source'])}, "
                        f"{st(a['text']) if a.get('text') else 'NULL::bigint'}, "
                        f"{q(tt.get('volume'))}::text, {q(tt.get('page'))}::text, {q(a.get('note'))}::text, "
                        f"{keys(a.get('only'))}, {keys(a.get('except'))})")
        sh = w.get('shahid', [])
        out.append(
            f"WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, {text}, 'usul', "
            f"(SELECT id FROM abwab WHERE name = {q(ru['bab'])}), {'true' if w.get('hafs') else 'false'}, {q(w['desc'])} FROM occ o ORDER BY o.sid RETURNING id, span_id),\n"
            f"     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)\n"
            f"       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES\n         "
            + ",\n         ".join(rows) + "\n       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)\n"
            f"       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))\n"
            + (f"INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON "
               + " OR ".join(f"(mv.source_id = {src(s)} AND mv.verse_no = {n})" for s, n in sh) + ";" if sh else "SELECT 1 FROM i;"))
    out.append(f"INSERT INTO rule_occurrences (rule_id, span_id) SELECT {rid}, sid FROM occ;")
    out.append("")
out.append(f"UPDATE source_texts SET notes = NULL WHERE notes LIKE {q(tag + ':%')};")
(root / spec['out']).write_text('\n'.join(out) + '\n', encoding='utf-8')
for t, n, c in report: print(f"{t}: {n} موضعًا — {c}")
print(spec['out'])
