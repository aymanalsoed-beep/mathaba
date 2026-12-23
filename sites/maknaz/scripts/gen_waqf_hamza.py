#!/usr/bin/env python3
"""يصنّف كلمات المصحف بأوجه وقف حمزة وهشام على الهمز، ويكتب ملفي القواعد اللذين يولّد منهما scripts/gen_usul.py ملفات seed:
  data/usul/699_waqf_hamza.json        (الشاطبية: من «الوافي» ص١١٠–١٢٧، و«غيث النفع»)
  data/usul/810_nashr_waqf_hamza.json  (الطيبة: من «النشر» ج١ ص٤٢٨–٤٨٧)
الاستعمال:  scripts/gen_waqf_hamza.py <قاعدة البيانات>          ومعه --dump N لعرض N أمثلة من كل قاعدة

لكل كلمة أوجه الهمز الذي فيها (وإن تعدد فحاصل ضربها)، وصورة نطق كل وجه. والكلمات المتفقة في الأوجه قاعدة واحدة.
المتوسط بزائد (وأنتم، بأمره، الأرض) لا يُدخل إلا حيث يقع الوقف: على رأس آية أو علامة وقف جائز."""
import csv, difflib, io, itertools, json, pathlib, re, subprocess, sys
from collections import OrderedDict

root = pathlib.Path(__file__).resolve().parent.parent
MORPH = root.parent / 'fasr/data/source/quran-morphology.txt'
MARK = re.compile('[ۖ-ۜ]+$')
MADDA = {'َ': 'ا', 'ُ': 'و', 'ِ': 'ي'}
TANW = {'ً': 'َ', 'ٌ': 'ُ', 'ٍ': 'ِ', 'ࣰ': 'َ', 'ࣱ': 'ُ', 'ࣲ': 'ِ'}
SIGN = re.compile('[\u064B-\u0655\u0670\u06D6-\u06ED\u08F0-\u08F2]')

# قبل همزها واو أو ياء زائدتان (قروء، بريء، خطيئة) — من ملف الصرف
ZAIDA = set('2:81:7 2:228:5 4:4:13 4:4:14 4:112:3 4:112:9 6:19:35 6:78:15 7:161:18 8:48:24 9:3:12 9:37:2 10:41:9 10:41:13 '
            '11:35:10 11:54:14 26:82:6 26:216:5 52:19:3 59:16:11 24:35:16 69:24:3 71:25:2 77:43:3'.split())
# يقرؤها حمزة بلا همز (يضاهون، ياجوج وماجوج، حامية، كبير، لنثوينهم) فلا حكم للوقف فيها
NO_HAMZ = set('9:30:14 18:86:10 18:94:5 18:94:6 21:96:4 21:96:5 29:58:5 42:37:3 53:32:3'.split())
# ما يقرؤه حمزة أو هشام بغير لفظ حفص، وللهمز فيه حكم
HAMZA_TEXT = {
    '2:36:1': 'فَأَزَٰلَهُمَا', '2:279:4': 'فَـَٔاذِنُواْ', '2:97:5': 'لِّجَبۡرَئِيلَ', '2:98:7': 'وَجَبۡرَئِيلَ', '66:4:15': 'وَجَبۡرَئِيلُ', '2:98:8': 'وَمِيكَٰٓئِيلَ',
    '7:143:29': 'دَكَّآءَ', '12:47:5': 'دَأۡبࣰا', '17:7:12': 'لِيَسُوٓءَ', '18:96:16': 'ٱئۡتُونِيٓ', '22:23:19': 'وَلُؤۡلُؤࣲ', '35:33:10': 'وَلُؤۡلُؤࣲ',
    '22:25:13': 'سَوَآءٌ', '24:35:16': 'دُرِّيٓءࣱ', '34:52:6': 'ٱلتَّنَآؤُشُ', '35:43:5': 'ٱلسَّيِّئۡ', '55:24:3': 'ٱلۡمُنشِـَٔاتُ', '112:4:4': 'كُفۡؤًا',
    **{k: 'هُزۡؤًا' for k in '2:67:13 2:231:25 5:57:9 5:58:6 18:56:18 18:106:9 21:36:8 25:41:6 31:6:14 45:9:7 45:35:6'.split()},
    **{k: 'لَرَءُفࣱ' for k in '2:143:44 16:7:13 16:47:7 22:65:26 57:9:16'.split()},
    **{k: 'رَءُفࣱ' for k in '2:207:10 3:30:25 9:117:26 9:128:13 24:20:8 59:10:22'.split()},
}
HISHAM_TEXT = {
    '17:7:12': 'لِيَسُوٓءَ', '18:88:7': 'جَزَآءُ', '22:23:19': 'وَلُؤۡلُؤࣲ', '35:33:10': 'وَلُؤۡلُؤࣲ', '22:25:13': 'سَوَآءٌ', '45:21:12': 'سَوَآءٌ',
    '33:51:1': 'تُرۡجِئُ', '43:18:2': 'يَنشَؤُاْ', '3:37:9': 'زَكَرِيَّآءُ', '3:37:13': 'زَكَرِيَّآءُ', '3:38:3': 'زَكَرِيَّآءُ',
    '6:85:1': 'وَزَكَرِيَّآءَ', '19:2:5': 'زَكَرِيَّآءَ', '19:7:1': 'يَٰزَكَرِيَّآءُ', '21:89:1': 'وَزَكَرِيَّآءَ',
}
# ما لا همز فيه في لفظ حفص
LAFZ = {'24:35:16', '34:52:6', '2:97:5', '2:98:7', '2:98:8', '66:4:15', '7:143:29', '33:51:1', '3:37:9', '3:37:13', '3:38:3', '6:85:1', '19:2:5', '19:7:1', '21:89:1'}
HUZU = {k for k, t in HAMZA_TEXT.items() if t in ('هُزۡؤًا', 'كُفۡؤًا')}
LAFZ |= HUZU

# الرمز: (العبارة، عنوانها المختصر، نص الشاطبية وأبياتها، نص النشر وأبيات الطيبة)
C = {
    'tahqiq':     ('بتحقيق الهمز', 'التحقيق', 'zaid', [248, 249], 'zaid', [246, 247]),
    'sakt':       ('بالتحقيق مع السكت على لام التعريف', 'السكت على لام التعريف', 'lam', [248, 249], 'lam', [246, 247]),
    'naql_lam':   ('نقل حركة الهمزة إلى لام التعريف وحذفها', 'النقل إلى لام التعريف', 'lam', [237, 248, 249], 'lam', [241, 246, 247]),
    'ibdal':      ('إبدال الهمز الساكن حرف مد', 'إبدال الساكنة حرف مد', 'x3', [236], 'ibdal', [241]),
    'ibdal_wasl': ('إبدال الهمز الساكن حرف مد', 'إبدال الساكنة حرف مد', 'itna', [236, 248, 249], 'itna', [241]),
    'alif_final': ('إبدال المتطرفة بعد الألف ألفًا (مع القصر والتوسط والمد)', 'إبدال المتطرفة بعد الألف ألفًا', 'x6', [239], 'alif_final', [242]),
    'rawm_alif':  ('تسهيل المتطرفة بعد الألف بين بين مع الروم (مع المد والقصر)', 'تسهيلها مع الروم', 'rawm', [252], 'rawm', [252]),
    'rawm':       ('تسهيل المتطرفة بين بين مع الروم', 'تسهيلها مع الروم', 'rawm', [252], 'rawm', [252]),
    'alif_mid':   ('تسهيل المتوسطة بعد الألف بين بين (مع المد والقصر)', 'تسهيل المتوسطة بعد الألف', 'x5', [238], 'alif_mid', [242]),
    'bb':         ('تسهيلها بين بين', 'تسهيلها بين بين', 'x11', [242], 'bb', [245]),
    'naql':       ('نقل حركتها إلى الساكن قبلها وحذفها', 'نقل حركتها إلى الساكن قبلها', 'x4', [237], 'naql', [241]),
    'idgham_asl': ('إبدالها وإدغام الواو أو الياء الأصلية قبلها فيها', 'إدغام الأصلية قبلها فيها', 'idgham_asl', [251], 'idgham_asl', [243]),
    'idgham':     ('إبدالها وإدغام الياء أو الواو الزائدة قبلها فيها', 'إدغام الزائدة قبلها فيها', 'x8', [240], 'idgham', [243]),
    'ya':         ('إبدال المفتوحة بعد كسر ياء', 'إبدال المفتوحة بعد كسر ياء', 'x9', [241], 'yawaw', [244]),
    'waw':        ('إبدال المفتوحة بعد ضم واوًا', 'إبدال المفتوحة بعد ضم واوًا', 'x10', [241], 'yawaw', [244]),
    'hadhf_damm': ('حذفها مع ضم ما قبلها', 'حذفها مع ضم ما قبلها', 'hadhf_damm', [244, 245, 247], 'hadhf_damm', [248]),
    'hadhf_ya':   ('حذفها على الرسم', 'حذفها قبل الياء', 'hadhf_ya', [244, 245], 'hadhf_ya', [248]),
    'hadhf_ras':  ('حذفها على الرسم', 'حذفها بعد الضم', None, [], 'hadhf_ras', [248]),
    'hadhf_yata': ('حذفها على الرسم', 'حذفها بعد الفتح', None, [], 'hadhf_yata', [248]),
    'ya_akh':     ('إبدالها ياء خالصة', 'إبدالها ياء', 'akh_ya', [245, 246], 'ya_akh', [245]),
    'waw_akh':    ('إبدالها واوًا خالصة', 'إبدالها واوًا', 'akh_waw', [246], 'waw_akh', [245]),
    'rasm_waw':   ('إبدالها واوًا على الرسم', 'إبدالها واوًا على الرسم', 'rasm', [244, 245], 'rasm', [249]),
    'rasm_ya':    ('إبدالها ياء على الرسم', 'إبدالها ياء على الرسم', 'rasm', [244, 245], 'rasm', [250]),
    'waw_huzu':   ('إبدالها واوًا مع إسكان ما قبلها', 'إبدالها واوًا مع إسكان ما قبلها', 'huzu', [244, 245], 'huzu', [249]),
    'izhar':      ('إبدال الهمز الساكن حرف مد مع الإظهار', 'الإبدال مع الإظهار', 'riya', [236, 243], 'riya', [241, 250]),
    'idgham_riya': ('إبدال الهمز الساكن حرف مد مع الإدغام', 'الإبدال مع الإدغام', 'riya', [236, 243], 'riya', [241, 250]),
    'izhar_ru':   ('إبدال الهمز الساكن حرف مد مع الإظهار', 'الإبدال مع الإظهار في «الرؤيا»', 'ruya', [236, 243], 'ruya', [241, 250]),
    'idgham_ru':  ('إبدال الهمز الساكن حرف مد مع الإدغام', 'الإبدال مع الإدغام', 'ruya', [236, 243], 'ruya', [241, 250]),
    'ha_damm':    ('إبدال الهمز الساكن حرف مد مع ضم الهاء', 'الإبدال مع ضم الهاء', 'anbi', [236, 243, 244], 'anbi', [241, 251]),
    'ha_kasr':    ('إبدال الهمز الساكن حرف مد مع كسر الهاء', 'الإبدال مع كسر الهاء', 'anbi', [236, 243, 244], 'anbi', [241, 251]),
}
FINAL = ('alif_final', 'ibdal', 'rasm_waw', 'rasm_ya')      # يوقف عليها بحرف المد، فتسقط الألف المزيدة رسمًا بعدها
NOTE = {
    'final': 'ويوافقه هشام في المتطرف.',
    'rawm': 'والتسهيل بالروم لا يكون إلا في المرفوع والمجرور.',
    'ishmam': 'ويجوز مع النقل والإدغام في المتطرف الروم في المرفوع والمجرور، والإشمام في المرفوع.',
    'zaid': 'والمتوسط بحرف زائد يدخل على الكلمة فيه التحقيق والتخفيف، ولا يذكر هنا إلا حيث يقع الوقف.',
    'lam': 'ولام التعريف فيها لحمزة وقفًا النقل، أو التحقيق مع السكت؛ ولا يجيء له التحقيق بلا سكت.',
    'hadhf': 'ومن التخفيف ما يتبع فيه رسم المصحف، ولا يكون إلا فيما ثبتت به الرواية.',
    'lafz': 'وصورته هنا على قراءته هو في الكلمة، لا على لفظ حفص.',
}


def words_of(db):
    sql = ("SELECT wk.key, wt.text FROM maknaz.word_keys wk JOIN quran.words w ON w.surah_no = wk.surah_no AND w.slot = wk.slot "
           "JOIN quran.word_text wt ON wt.word_id = w.id JOIN quran.editions e ON e.id = wt.edition_id AND e.kind = 'digital' "
           "JOIN quran.readers r ON r.id = e.rawi_id AND r.name = 'حفص' ORDER BY wk.surah_no, wk.slot")
    out = subprocess.run(['psql', db, '-X', '-q', '-c', f"COPY ({sql}) TO STDOUT WITH CSV"], check=True, capture_output=True, text=True).stdout
    return [(k, t) for k, t in csv.reader(io.StringIO(out))]


def prefixes(words):
    """عدد حروف الزوائد أول الكلمة (و، ف، ب، ل، ك، س، أ، يا، ها، ال) من ملف الصرف. وتقسيم الكلمات فيه يخالف
    تقسيمنا في بضع آيات، فتُواءم كلمات الآية بحروفها."""
    M, W = {}, {}
    bare = lambda t: re.sub('[ٱأإآاٰىيءئؤۥۦ ـٔٓ]', '', SIGN.sub('', t))
    for line in MORPH.read_text(encoding='utf-8').split('\n'):
        if line.startswith('#') or line.count('\t') < 3: continue
        ref, form, _, tags = line.split('\t')
        s, a, w, _ = ref.split(':')
        x = M.setdefault((s, a), OrderedDict()).setdefault(w, ['', 0])
        x[0] += form
        if 'PREF' in tags.split('|'): x[1] += len(re.sub('ـ', '', SIGN.sub('', form)))
    for k, t in words: W.setdefault(tuple(k.split(':')[:2]), []).append((k, bare(t)))
    P = {}
    for ay, L in W.items():
        R = list(M.get(ay, {}).values())
        for op, a, b, c, d in difflib.SequenceMatcher(None, [t for _, t in L], [bare(f) for f, _ in R], False).get_opcodes():
            if op == 'equal' or (op == 'replace' and b - a == d - c):
                for (k, _), (_, n) in zip(L[a:b], R[c:d]): P[k] = n
    return P


def toks(t):
    """حروف الكلمة بعلاماتها [[الحرف، العلامات]]؛ والهمزة على الكرسي (ـٔ) حرف واحد"""
    out = []
    for c in t:
        if c == 'ٔ' and out and out[-1][0] == 'ـ': out[-1][0] = 'ـٔ'
        elif (SIGN.match(c) or c in 'ۥۦ۟') and out: out[-1][1] += c
        else: out.append([c, ''])
    return out


def har(m):
    for c in m:
        if c in MADDA: return c
        if c in TANW: return TANW[c]
    return None


is_hamz = lambda c: c in 'ءأإؤئ' or c == 'ـٔ'

def options(k, T, i, n, raw, zaid, tay, prev):
    """أوجه الهمزة التي في الموضع i: [(الرمز، تغيير على حروف الكلمة)]"""
    c, m = T[i]
    final = i == n - 1
    h, sak = har(m), 'ۡ' in m
    j = i - 1
    while j > 0 and T[j][0] == 'ا' and set(T[j][1]) & {'\u06DF', '\u0652'}: j -= 1      # ألف مزيدة رسمًا (مائة)
    p, pm = T[j]
    ph = har(pm)
    alif = (p == 'ا' and not ph) or 'ٰ' in pm or p == 'آ'
    dagger = 'ٰ' if 'ٰ' in m else ''
    vow = '' if final else (h or '') + dagger
    nx = T[i + 1] if i + 1 < n else ['', '']
    keep = lambda O: None

    def put(ch, sg):
        def f(O): O[i] = [ch, sg]
        return f

    def merge(O):                                                       # تدغم المبدلة في الحرف بعدها (ريّا)
        O[i] = ['', '']; O[i + 1] = [nx[0], 'ّ' + nx[1]]

    def onto(shadda):                                                   # حركة الهمزة إلى ما قبلها، وتحذف
        def f(O):
            O[j] = [p, 'ّ' + vow if shadda else pm.replace('ٓ', '').replace('ۡ', '') + (vow or ('' if p in 'وي' and 'ۡ' not in pm else 'ۡ'))]
            O[i] = ['', '']
        return f

    if p == 'ٱ' and sak:                                                 # «الهدى ائتنا»: تُبدل بحركة ما قبلها من الكلمة السابقة
        v = next((MADDA[x] if x in MADDA else {'ى': 'ا', 'ا': 'ا', 'ي': 'ي', 'و': 'و'}[x] for x in reversed(re.sub('[^َُِاىيو]|(?<=و)ا$', '', prev.replace('اْ', '')))), 'ي')
        o = [('ibdal_wasl', put(v, ''))]
        return o if tay else [('tahqiq', keep)] + o
    if sak and nx[0] == MADDA.get(ph): return [('izhar', put(MADDA[ph], '')), ('idgham_riya', merge)]     # رءيا، تؤوي، تؤويه
    if sak and ph == 'ُ' and nx[0] == 'ي': return [('izhar_ru', put('و', '')), ('idgham_ru', merge)]        # الرؤيا
    if sak and ph == 'ِ' and nx == ['ه', 'ُ']:                                                          # أنبئهم، ونبئهم
        def kasr(O): O[i] = ['ي', '']; O[i + 1] = ['ه', 'ِ']
        return [('ha_damm', put('ي', '')), ('ha_kasr', kasr)]
    if sak and ph:
        o = [('ibdal', put(MADDA[ph], ''))]
        return [('tahqiq', keep)] + o if zaid and not tay else o
    if final and ph and not alif:
        o = [('ibdal', put(MADDA[ph], ''))]
        if h in ('ُ', 'ِ'):
            o.append(('rawm', keep))
            if h == 'ُ' and ph == 'َ' and RASM_WAW.search(raw): o.append(('rasm_waw', put('و', '')))
            if 'إ' in raw[-4:] and raw.endswith('يْ'): o.append(('rasm_ya', put('ي', '')))
        return o
    if alif and final and not set(m) & {'ً', 'ࣰ'}:                          # «ماءً» متوسطة بألف التنوين
        o = [('alif_final', put('', ''))]
        if h in ('ُ', 'ِ'):
            o.append(('rawm_alif', keep))
            if RASM_WAW.search(raw): o.append(('rasm_waw', put('و', '')))
            if 'ٕ' in raw: o.append(('rasm_ya', put('ي', '')))
        return o
    if alif: return [('tahqiq', keep), ('alif_mid', keep)] if zaid else [('alif_mid', keep)]
    if p == 'ل' and zaid and re.fullmatch('[وفبك]?ٱل|و?لل|ءال', ''.join(x[0] for x in T[:i])):
        def sakt(O): O[j] = [p, pm + 'ۜ']
        def naql(O): O[j] = [p, pm.replace('ۡ', '') + (h or '') + dagger]; O[i] = ['ا' if 'ٓ' in m else '', '']
        return [('sakt', sakt), ('naql_lam', naql)]
    if k in HUZU: return [('naql', onto(False)), ('waw_huzu', put('و', m))]
    if not ph:                                                             # قبلها ساكن
        if k in ZAIDA and p in 'وي' and 'ۡ' not in pm: return [('idgham', onto(True))]
        o = [('naql', onto(False))]
        if p in 'وي': o.append(('idgham_asl', onto(True)))
        return o
    if h == 'َ' and ph in 'ُِ':
        o = [('ya', put('ي', m)) if ph == 'ِ' else ('waw', put('و', m))]
    else:
        o = [('bb', keep)]
        waw = nx[0] == 'و' and not har(nx[1]) and 'ۡ' not in nx[1]
        if not zaid and h == 'ُ' and ph == 'ِ':
            if waw:                                                          # مستهزءون
                def damm(O): O[j] = [p, pm.replace('ِ', 'ُ')]; O[i] = ['', '']
                o.append(('hadhf_damm', damm))
            o.append(('ya_akh', put('ي', m)))
        if not zaid and h == 'ِ' and ph == 'ُ': o.append(('waw_akh', put('و', m)))
        if not zaid and h == 'ِ' and ph == 'ِ' and nx == ['ي', ''] and c != 'ئ': o.append(('hadhf_ya', put('', '')))     # خاسئين
        if tay and h == 'ُ' and ph == 'ُ' and waw: o.append(('hadhf_ras', put('', '')))                                   # رءوسكم
        if tay and h == 'ُ' and ph == 'َ' and waw and (p == 'ط' or k == '2:255:46'):                                     # يطئون، يئوده
            def yata(O): O[i] = ['', '']; O[i + 1] = ['و', 'ۡ']
            o.append(('hadhf_yata', yata))
    return [('tahqiq', keep)] + o if zaid else o


RASM_WAW = re.compile('ؤ[^ء-ي]*ا[ْ۟]')
join = lambda T: ''.join(a + b for a, b in T)


def shape(T, n, combo, final):
    """صورة الكلمة بأوجه همزاتها؛ وما بعد n من ألف مزيدة رسمًا يسقط إذا وُقف على المتطرفة بحرف المد"""
    O = [list(x) for x in T]
    for _, f in combo: f(O)
    return join(O[:n] if final and combo[-1][0] in FINAL else O)


def tokens(k, t):
    t = MARK.sub('', t)
    t = re.sub('يٕ?ِٕ?$', lambda x: 'ئِ' if 'ٕ' in x.group() else x.group(), t)          # تلقآيِٕ
    T = toks(t); n = len(T)
    while n and T[n - 1][0] in 'اىي' and set(T[n - 1][1]) & {'۟', 'ْ'}: n -= 1             # ألف أو ياء مزيدة رسمًا (يبدؤا، نبإي)
    return T, n


def analyse(words, tay=False):
    """{(أوجه حمزة، أوجه هشام في المتطرفة، ما يتفقان في لفظه، بلفظ يخالف حفصًا): [(الكلمة، صور حمزة، صور هشام)]}"""
    P, out = prefixes(words), OrderedDict()
    for q, (k, t0) in enumerate(words):
        stop = q + 1 == len(words) or words[q + 1][0].split(':')[:2] != k.split(':')[:2] or bool(re.search('[ۖۗۚۛۘ]$', t0))
        prev = words[q - 1][1] if q else ''
        A, sig, forms = [], (), []
        if k not in NO_HAMZ:
            t = HAMZA_TEXT.get(k, t0)
            T, n = tokens(k, t)
            z = P.get(k, 0)
            if re.match('[وف]?َ?(?:وَيۡ)?كَأَن', t): z = SIGN.sub('', t).index('أ')
            for i in range(1, n):
                if not is_hamz(T[i][0]) or not (har(T[i][1]) or 'ۡ' in T[i][1]): continue
                if i == z and not stop and 'ۡ' not in T[i][1]: continue
                A.append(options(k, T, i, n, t, i == z, tay, prev))
            combos = list(itertools.product(*A)) if A else []
            sig, forms = tuple(tuple(c for c, _ in x) for x in combos), [shape(T, n, x, is_hamz(T[n - 1][0])) for x in combos]
        his, hf = (), []
        T, n = tokens(k, HISHAM_TEXT.get(k, t0))
        if n > 1 and is_hamz(T[n - 1][0]) and not set(T[n - 1][1]) & {'ً', 'ࣰ'} and k not in HUZU:
            o = options(k, T, n - 1, n, HISHAM_TEXT.get(k, t0), False, tay, prev)
            his, hf = tuple(c for c, _ in o), [shape(T, n, [x], True) for x in o]
        if not sig and not his: continue
        both = tuple(c for c, f in zip(his, hf) if (c,) in sig and forms[sig.index((c,))] == f)
        out.setdefault((sig, his, both, k in LAFZ), []).append((k, forms, hf))
    return out


WAFI, WAFI2, GHAYTH = 'data/usul/wafi_p110-117.txt', 'data/usul/wafi_p117-126.txt', 'data/usul/ghayth_waqf_hamz.txt'
TEXTS = {
    'x2': ('الوافي', '110', WAFI, 2), 'x3': ('الوافي', '110', WAFI, 3), 'x4': ('الوافي', '112', WAFI, 4), 'x5': ('الوافي', '114', WAFI, 5),
    'x6': ('الوافي', '114', WAFI, 6), 'x8': ('الوافي', '115', WAFI, 8), 'x9': ('الوافي', '115', WAFI, 9), 'x10': ('الوافي', '115', WAFI, 10),
    'x11': ('الوافي', '116', WAFI, 11), 'x12': ('الوافي', '117', WAFI, 12),
    'riya': ('الوافي', '117', WAFI2, 1), 'ruya': ('الوافي', '117', WAFI2, 2), 'anbi': ('الوافي', '118', WAFI2, 3), 'rasm': ('الوافي', '119', WAFI2, 4),
    'akh_ya': ('الوافي', '120', WAFI2, 5), 'akh_waw': ('الوافي', '120', WAFI2, 6), 'hadhf_damm': ('الوافي', '121', WAFI2, 7),
    'zaid': ('الوافي', '123', WAFI2, 8), 'itna': ('الوافي', '123', WAFI2, 9), 'idgham_asl': ('الوافي', '125', WAFI2, 10), 'rawm': ('الوافي', '126', WAFI2, 11),
    'hadhf_ya': ('غيث النفع', '78', GHAYTH, 1), 'lam': ('غيث النفع', '86', GHAYTH, 2), 'huzu_naql': ('غيث النفع', '78', GHAYTH, 3),
    'huzu': ('غيث النفع', '114', GHAYTH, 4), 'kufu': ('غيث النفع', '661', GHAYTH, 5),
    'y3': ('البهجة المرضية', '30', 'data/usul/bahja_p29-30.txt', 3), 'bahja_asl': ('البهجة المرضية', '10-11', 'data/usul/bahja_p10-15.txt', 2),
}
NASHR = 'data/usul/nashr/810_nashr_waqf_hamza.txt'
TEXTS_TAY = {k: ('النشر', p, NASHR, i) for i, (k, p) in enumerate([
    ('hamza', '430'), ('hisham', '430'), ('ibdal', '431'), ('alif_final', '432'), ('rawm', '464'), ('alif_mid', '433'), ('bb', '438'), ('naql', '432'),
    ('idgham_asl', '440'), ('idgham', '432'), ('yawaw', '438'), ('zaid', '434'), ('lam', '486'), ('hadhf_damm', '485'), ('ya_akh', '484-485'),
    ('waw_akh', '486'), ('hadhf_ya', '485'), ('rasm', '460-461'), ('riya', '471'), ('ruya', '472'), ('anbi', '431'), ('huzu', '482'),
    ('hadhf_ras', '484'), ('hadhf_yata', '484'), ('itna', '472')], 1)}
GHAYTH_SRC = {'title': 'غيث النفع في القراءات السبع', 'short': 'غيث النفع', 'author': 'علي النوري الصفاقسي', 'death': 1118, 'kind': 'sharh', 'khizana': '27083'}
BAB = 'وقف حمزة وهشام على الهمز'


def rules(G, tay):
    mat = 'الطيبة' if tay else 'الشاطبية'
    out, titles = [], set()
    for (sig, his, both, lafz), L in sorted(G.items(), key=lambda x: (len(x[0][0][0]) if x[0][0] else 9, -len(x[1]))):
        codes = [c for combo in sig for c in combo] + list(his)
        text = lambda c: C[c][4 if tay else 2]
        verses = lambda cs, h=False: [[mat, v] for v in sorted({240 if tay else 235} | {v for c in cs for v in C[c][5 if tay else 3]} | ({253 if tay else 242} if h else set()))]
        kh = {'khulf': True}
        hz = lambda c, multi: {'p': 'حمزة', **(kh if multi else {}), 'text': 'huzu_naql' if lafz and c == 'naql' and not tay else text(c)}
        hs = lambda c, multi: {'p': 'هشام', 'qari': 'ابن عامر', **(kh if multi or tay else {}), 'text': 'hisham' if tay else 'x12'}
        # وجه الجماعة: التحقيق
        who = [{'p': 'قالون', 'qari': 'نافع', 'text': 'x2', 'note': 'من لم يذكره الناظم فعلى التحقيق وقفًا ووصلًا'}, {'p': 'ورش', 'qari': 'نافع', 'text': 'x2'},
               {'p': 'ابن كثير', 'text': 'x2'}, {'p': 'أبو عمرو', 'text': 'x2'}, {'p': 'هشام', 'qari': 'ابن عامر', 'text': 'x2'},
               {'p': 'ابن ذكوان', 'qari': 'ابن عامر', 'text': 'x2'}, {'p': 'عاصم', 'text': 'x2'}, {'p': 'الكسائي', 'text': 'x2'},
               {'p': 'أبو جعفر', 'text': 'bahja_asl'}, {'p': 'يعقوب', 'text': 'bahja_asl'}, {'p': 'خلف', 'text': 'y3'}]
        if tay: who = [{k: v for k, v in dict(w, text='hamza').items() if k != 'note'} for w in who]
        if his: who = [w for w in who if w['p'] != 'هشام'] + ([hs(None, True)] if tay else [])
        if not sig: who.append({'p': 'حمزة', 'text': 'hamza' if tay else 'x2'})
        flat = lambda x: all(c == 'tahqiq' for c in x)
        if any(flat(x) for x in sig): who.append(hz('tahqiq', True))
        W = [{'hafs': True, 'desc': 'على قراءته في الوصل' if lafz else 'بتحقيق الهمز', 'shahid': verses(codes, bool(his)), 'who': who}]
        for a, x in enumerate(sig):
            if flat(x): continue
            main = next((c for c in reversed(x) if c != 'tahqiq'), x[-1])
            desc = C[x[0]][0] if len(x) == 1 else 'في الأولى ' + C[x[0]][1] + '، وفي الثانية ' + C[x[1]][1]
            w = {'desc': 'وقفًا: ' + desc, 'forms': {k: f[a] for k, f, _ in L}, 'shahid': verses(x, len(x) == 1 and x[0] in both), 'who': [hz(main, len(sig) > 1)]}
            if len(x) == 1 and x[0] in both: w['who'].append(hs(x[0], len(his) > 1))
            if '112:4:4' in w['forms'] and not tay:                # «كفوا» لها نصها في الغيث
                w['who'] = [{**w['who'][0], 'except': ['112:4:4']}, {**w['who'][0], 'text': 'kufu', 'only': ['112:4:4']}]
            W.append(w)
        for a, c in enumerate(his):
            if c in both: continue
            W.append({'desc': 'وقفًا: ' + C[c][0] + (' لهشام' if (c,) in sig else ''), 'forms': {k: f[a] for k, _, f in L}, 'shahid': verses([c], True), 'who': [hs(c, len(his) > 1)]})
        names = list(OrderedDict.fromkeys(C[c][1] for i in range(max(map(len, sig), default=0)) for x in sig for c in [x[i]])) if sig else [C[c][1] for c in his]
        if 'ibdal_wasl' in codes: names = [n.replace('الساكنة', 'همز «ائتنا» ونحوه بعد كلمة') for n in names]
        title = ('وقف حمزة: ' if sig else 'وقف هشام: ') + '، و'.join(names) + (' (ولهشام)' if sig and his else '') + (' فيما يخالف لفظُه حفصًا' if lafz else '')
        if title in titles: title += ' — ' + re.sub('[ۖ-ۜ]', '', hafs[L[0][0]])
        assert title not in titles, title
        titles.add(title)
        note = ['يغير حمزة الهمز المتوسط والمتطرف عند الوقف.']
        if his: note.append(NOTE['final'].replace('هشام', 'هشام بخلف عنه') if tay else NOTE['final'])
        if {'rawm', 'rawm_alif'} & set(codes): note.append(NOTE['rawm'])
        if {'naql', 'idgham', 'idgham_asl'} & set(his): note.append(NOTE['ishmam'])
        if 'tahqiq' in codes: note.append(NOTE['zaid'])
        if 'sakt' in codes: note.append(NOTE['lam'])
        if any(c.startswith(('hadhf', 'rasm')) for c in codes): note.append(NOTE['hadhf'])
        if lafz: note.append(NOTE['lafz'])
        first = next((c for c in codes if c != 'tahqiq'))
        out.append({'title': title, 'bab': BAB, 'text': text(first), 'rule': ' '.join(note),
                    'match': {'fn': 'fixed', 'args': {'occ': [[k, k, (f or g)[0]] for k, f, g in L]}}, 'wujuh': W})
    return out


def write(path, spec, tay):
    T = TEXTS_TAY if tay else TEXTS
    used = {a['text'] for r in spec['rules'] for w in r['wujuh'] for a in w['who']} | {r['text'] for r in spec['rules']}
    assert used <= set(T), used - set(T)
    spec['texts'] = {k: {'source': s, **({'volume': '1'} if tay else {}), 'page': p, 'file': f, 'line': n} for k, (s, p, f, n) in T.items() if k in used}
    # صور الأوجه والمواضع في سطر واحد لكل وجه
    keep = []
    def line(x): keep.append(json.dumps(x, ensure_ascii=False)); return f'@@{len(keep) - 1}@@'
    for r in spec['rules']:
        r['match']['args']['occ'] = line(r['match']['args']['occ'])
        for w in r['wujuh']:
            w['shahid'], w['who'] = line(w['shahid']), [line(a) for a in w['who']]
            if 'forms' in w: w['forms'] = line(w['forms'])
    order = ('title', 'marja', 'out', 'sources', 'texts', 'rules')
    out = re.sub('"@@([0-9]+)@@"', lambda m: keep[int(m[1])], json.dumps({k: spec[k] for k in order if k in spec}, ensure_ascii=False, indent=1))
    (root / path).write_text(out + '\n', encoding='utf-8')
    print(path, len(spec['rules']), 'قاعدة')


if __name__ == '__main__':
    words = words_of(sys.argv[1]); hafs = dict(words)
    for tay in (False, True):
        G = analyse(words, tay)
        if '--dump' in sys.argv:
            print('=====', 'الطيبة' if tay else 'الشاطبية')
            for (s, h, both, lafz), L in sorted(G.items(), key=lambda x: -len(x[1])):
                print(len(L), [' '.join(x) for x in s], '| هشام:', h, both, 'لفظه' if lafz else '')
                seen = OrderedDict((tuple(f) + tuple(g if h != both else ()), k) for k, f, g in L)
                for f, k in list(seen.items())[:int(sys.argv[3])]: print('      ', k, ' ، '.join(f))
            continue
        if tay: write('data/usul/810_nashr_waqf_hamza.json', {'title': 'أصول النشر (١٢): وقف حمزة وهشام على الهمز، على الطيبة والنشر', 'marja': 'tayyiba',
                      'out': 'db/seed/810_nusul_waqf_hamza.sql', 'rules': rules(G, True)}, True)
        else: write('data/usul/699_waqf_hamza.json', {'title': 'وقف حمزة وهشام على الهمز على الشاطبية والدرة', 'out': 'db/seed/699_usul_waqf_hamza.sql',
                    'sources': [GHAYTH_SRC], 'rules': rules(G, False)}, False)
