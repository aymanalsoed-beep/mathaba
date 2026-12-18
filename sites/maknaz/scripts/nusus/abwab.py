"""نص أول كل باب من أبواب الأصول في «التيسير» و«تحبير التيسير»، مربوطًا بأبواب مكنز.

    python3 scripts/nusus/abwab.py <صفحات التيسير> <صفحات التحبير>   → data/nusus/abwab.json
يُنقل من عنوان الباب إلى آخر فقرته الأولى (أو نحو ٧٠٠ حرف تنتهي بكلمة تامة)، كما في الكتاب بلا حواشي.
"""
import html, json, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from extract import FOOT, TAG, plain, ROOT  # noqa: E402

# باب مكنز ← عبارة من عنوان الباب في الكتابين (بلا شكل)
MAP = {
    'الإدغام الكبير': ['الادغام الكبير'],
    'هاء الكناية': ['هاء الكنايه'],
    'المد والقصر': ['المد والقصر'],
    'الهمزتان من كلمة': ['الهمزتين المتلاصقتين'],
    'الهمزتان من كلمتين': ['الهمزتين من كلمتين'],
    'الهمز المفرد': ['الهمزه المفرده', 'مذهب ابي عمرو في ترك الهمزه', 'مذهب ابي جعفر في ترك الهمزه'],
    'نقل حركة الهمزة إلى الساكن قبلها': ['نقل حركه الهمزه'],
    'وقف حمزة وهشام على الهمز': ['الوقف علي الهمزه'],
    'ذال إذ': ['الاظهار والادغام للحروف السواكن'],
    'دال قد': ['الاظهار والادغام للحروف السواكن'],
    'تاء التأنيث': ['الاظهار والادغام للحروف السواكن'],
    'لام هل وبل': ['الاظهار والادغام للحروف السواكن'],
    'حروف قربت مخارجها': ['الاظهار والادغام للحروف السواكن'],
    'أحكام النون الساكنة والتنوين': ['الاظهار والادغام للحروف السواكن'],
    'الفتح والإمالة وبين اللفظين': ['الفتح والاماله'],
    'إمالة هاء التأنيث وما قبلها في الوقف': ['الوقف علي هاء التانيث'],
    'الراءات': ['الراءات', 'الرات'],
    'اللامات': ['ذكر اللامات'],
    'الوقف على مرسوم الخط': ['مرسوم الخط'],
}
BOOK = {'taysir': 'التيسير', 'tahbir': 'التحبير'}
HEAD = re.compile(r'باب(?:(?!باب)[^\n]){0,90}')


def pages(d):
    out = []
    for f in sorted(os.listdir(d), key=lambda x: int(x.split('.')[0])):
        j = json.load(open(os.path.join(d, f), encoding='utf-8'))
        meta = json.loads(j['meta']) if isinstance(j['meta'], str) else j['meta']
        out.append((meta.get('page'), html.unescape(TAG.sub('', FOOT.sub('', j['text'] or '')))))
    return out


def find(pgs, phrase, upto):
    for i, (p, t) in enumerate(pgs[:upto]):
        for m in HEAD.finditer(plain(t)):
            if plain(phrase) in re.sub(r'[\[\]]', '', m.group(0)):
                # الموضع في النص الأصلي: أول سطر بعد العنوان، ويُكمل من الصفحة التالية إن قصر
                rest = t[len(t) - len(t) + 0:]
                pt = plain(t)
                k = pt.find(m.group(0))
                # يقابل موضع k في الأصل بالعد على الحروف المجردة
                j = n = 0
                while j < len(t) and n < k:
                    n += len(plain(t[j]))
                    j += 1
                j0 = j
                while j < len(t) and n < k + len(m.group(0)):
                    n += len(plain(t[j]))
                    j += 1
                head = re.sub(r'[\s\-ﷺَ()]+$', '', t[j0:j]).strip(' -()')
                body = (t[j:] + '\n' + (pgs[i + 1][1] if i + 1 < len(pgs) else '')).lstrip(' -ﷺَ\n)')
                para = body.split('\n')[0].strip()
                if len(para) > 700:
                    para = para[:700].rsplit(' ', 1)[0] + ' …'
                return {'p': p, 'h': head, 'k': re.sub(r'[\[\]]', '', m.group(0)), 't': para}
    return None


def main():
    books = {'taysir': pages(sys.argv[1]), 'tahbir': pages(sys.argv[2])}
    upto = {'taysir': 71, 'tahbir': 194}  # الأصول قبل فرش البقرة
    out = {}
    for bab, phrases in MAP.items():
        for key, pgs in books.items():
            for ph in phrases:
                r = find(pgs, ph, upto[key])
                if r:
                    out.setdefault(bab, []).append({'src': key, **r})
    json.dump({'status': 'draft', 'sources': BOOK, 'abwab': out}, open(os.path.join(ROOT, 'data', 'nusus', 'abwab.json'), 'w', encoding='utf-8'),
              ensure_ascii=False, indent=1)
    for bab in MAP:
        print(bab, [(x['src'], x['p']) for x in out.get(bab, [])])


if __name__ == '__main__':
    main()
