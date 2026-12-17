"""أسماء السور في عناوين كتب الوقف ← رقم السورة (الأسماء القديمة والبديلة في ALIAS)."""
import json, os, re, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'scripts'))
from extract_dani import DIAC
def skel(t):
    t = DIAC.sub('', t).replace('ة', 'ه').replace('ى', 'ي')
    t = re.sub('[أإآٱ]', 'ا', t).replace('ؤ', 'و').replace('ئ', 'ي')
    t = re.sub(r'[^ء-ي ]', '', t)
    t = re.sub(r'^ال', '', t.strip())
    return re.sub(r'\s+', ' ', t)
meta = json.load(open(os.path.join(ROOT, 'web', 'data', 'meta.json'), encoding='utf-8'))
ALIAS = {'ام القران': 1, 'الحمد': 1, 'فاتحه الكتاب': 1, 'براءه': 9, 'بني اسرائيل': 17, 'سبحان': 17, 'الملائكه': 35, 'المومن': 40, 'غافر': 40,
         'حم السجده': 41, 'السجده حم': 41, 'حم عسق': 42, 'القتال': 47, 'محمد': 47, 'الرحيق': 83, 'المطففين': 83, 'تبت': 111, 'المسد': 111, 'ابي لهب': 111,
         'بنو اسرائيل': 17, 'المومنين': 23, 'عم يستاءلون': 78, 'عم يتساءلون': 78, 'انفطرت': 82, 'الانباء': 21, 'الكافرين': 109, 'الم تنزيل': 32, 'تنزيل': 32, 'الدهر': 76, 'هل اتي': 76, 'عم': 78, 'عم يتساءلون': 78, 'الم نشرح': 94, 'الانشراح': 94, 'الشرح': 94, 'اقرا': 96,
         'لم يكن': 98, 'الاخلاص': 112, 'الصمد': 112, 'قل يا ايها الكافرون': 109, 'المنافقين': 63, 'الملك': 67, 'تبارك': 67, 'ن': 68, 'سال': 70, 'سال سائل': 70, 'صاد': 38, 'اذا الشمس كورت': 81, 'اذا السماء انفطرت': 82, 'اذا السماء انشقت': 84, 'اذا زلزلت': 99, 'ارايت': 107, 'الدين': 107, 'الطول': 40, 'الشريعه': 45, 'لايلاف': 106, 'ن والقلم': 68, 'نون': 68, 'التكوير': 81, 'كورت': 81}
def key(t):
    t = re.sub(r'[\[\]()]', ' ', t)
    t = re.sub(r'^.*?(?:سورة|السورة التي (?:تذكر|يذكر) فيها)\s*', '', t).strip()
    t = re.sub(r'\s+(مكية|مدنية|وهي|هي|وآياتها).*$', '', t)
    t = re.sub(r'^و(?=ال)', '', t)
    return skel(t)
NAMES = {}
for i, s in enumerate(meta['surahs'], 1):
    NAMES.setdefault(skel(s['name']), i)
    
for a, n in ALIAS.items(): NAMES.setdefault(skel(a), n)
def surah_of(title):
    k = key(title)
    if k in NAMES: return NAMES[k]
    for nm, n in sorted(NAMES.items(), key=lambda x: -len(x[0])):
        if len(nm) >= 3 and (k == nm or k.startswith(nm + ' ')): return n
    return None
