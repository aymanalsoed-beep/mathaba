#!/usr/bin/env python3
"""يجلب فهرس المصاحف المرتلة من واجهة mp3quran (الإصدار الثالث) ويكتبه في <out>/data/recitations.json،
ويجلب توقيت الآيات لما له توقيت منها إلى <out>/data/timings/<read>/<sss>.json.

المصاحف لا تُستضاف: الملفات الصوتية تبقى على خوادم mp3quran ويُشغّلها المتصفح منها، كما في «لقط».
كل مصحف يُنسب إلى رواية من روايات مكنز بـ(القارئ، الراوي)، ومصاحف الجمع تُعلَّم بـjam.
صيغة التوقيت: [[بداية، نهاية] لكل آية بالمللي ثانية]، والعنصر 0 لما قبل الآية الأولى (الاستعاذة والبسملة).
اسم المصحف في قوائم الاختيار (label): القارئ · الرواية · ما يميّزه، من بيانات mp3quran وحدها (انظر label_items).
رقم الآية فيه على عدّ القارئ، والواجهة تطابقه بعدد آي السورة في كل عدّ.

الفشل لا يوقف بناء الموقع: إن تعذّر الجلب كُتب فهرس فارغ، والتوقيت الناقص تطلبه الواجهة من الواجهة البرمجية مباشرة.
التوقيت يُحفظ في TIMING_CACHE إن عُيّن (ذاكرة Actions) فلا يُعاد جلبه.

الاستعمال: python3 scripts/fetch_recitations.py <مجلد الإخراج>
"""
import json, os, re, shutil, sys, time, urllib.request
from concurrent.futures import ThreadPoolExecutor

API = 'https://www.mp3quran.net/api/v3'
# رواية mp3quran -> (القارئ، الراوي) كما في أعلام مكنز. الجمع بين راويين يُعلَّم بـjam.
REWAYA = {
    1: ('عاصم', 'حفص'), 15: ('عاصم', 'شعبة'),
    2: ('نافع', 'ورش'), 18: ('نافع', 'ورش'), 10: ('نافع', 'ورش'), 5: ('نافع', 'قالون'), 8: ('نافع', 'قالون'),
    4: ('ابن كثير', 'البزي'), 6: ('ابن كثير', 'قنبل'), 11: ('ابن كثير', None),
    13: ('أبو عمرو', 'الدوري'), 7: ('أبو عمرو', 'السوسي'),
    19: ('ابن عامر', 'هشام'), 16: ('ابن عامر', 'ابن ذكوان'),
    3: ('حمزة', 'خلف'), 12: ('الكسائي', 'الدوري'),
    20: ('أبو جعفر', 'ابن جماز'), 9: ('يعقوب', None),
}
# الطريق إن نصّت عليه الرواية في mp3quran
TARIQ = {18: 'من طريق الأزرق', 10: 'من طريق الأصبهاني', 8: 'من طريق أبي نشيط'}
# «المصحف المعلم» و«المصحف المجود» روايتهما في اسم المصحف: «قالون عن نافع - ...»
RAWI_NAMES = {'حفص': 'حفص', 'شعبة': 'شعبة', 'ورش': 'ورش', 'قالون': 'قالون', 'البزي': 'البزي', 'قنبل': 'قنبل',
              'الدوري': 'الدوري', 'السوسي': 'السوسي', 'هشام': 'هشام', 'ابن ذكوان': 'ابن ذكوان', 'خلف': 'خلف'}
QARI_NAMES = {'عاصم': 'عاصم', 'نافع': 'نافع', 'ابن كثير': 'ابن كثير', 'أبي عمرو': 'أبو عمرو', 'ابي عمرو': 'أبو عمرو',
              'ابن عامر': 'ابن عامر', 'حمزة': 'حمزة', 'الكسائي': 'الكسائي'}

AR = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')


def get(url):
    err = None
    for i in range(3):
        try:
            req = urllib.request.Request(url, headers={'User-Agent': 'maknaz-build'})
            with urllib.request.urlopen(req, timeout=40) as r:
                return json.loads(r.read().decode('utf-8'))
        except Exception as e:  # noqa: BLE001
            err = e
            time.sleep(2 * (i + 1))
    raise err


def riwaya_of(m):
    rid = m.get('rewaya_id')
    name = m.get('name', '')
    if rid in (21, 22) or rid not in REWAYA:   # المعلم والمجود: من الاسم
        x = re.match(r'\s*(\S+(?:\s\S+)?)\s+عن\s+(\S+(?:\s\S+)?)\s*-', name)
        if not x: return None
        rawi, qari = RAWI_NAMES.get(x.group(1)), QARI_NAMES.get(x.group(2))
        return (qari, rawi, None) if qari and rawi else None
    qari, rawi = REWAYA[rid]
    return qari, rawi, TARIQ.get(rid)


def label_items(items):
    """يضيف لكل مصحف note (ما يميّزه: الطريق والنوع والوجه وسنة التسجيل) وlabel (الاسم الكامل في القوائم).

    «مرتل» لا تُذكر إلا إن كان للقارئ في الرواية نفسها مصحف آخر. وإن تطابق مصحفان في كل ذلك مُيّزا بمدة
    سورة البقرة من توقيت الآيات، وإلا فبترتيبهما.
    """
    def riwaya(x):
        if x['rawi']:
            q = {'أبو عمرو': 'أبي عمرو', 'أبو جعفر': 'أبي جعفر'}.get(x['qari'], x['qari'])
            return f"{x['rawi']} عن {q}"
        return ' '.join(x['name'].split(' - ')[0].split())
    same = {}
    for x in items:
        same.setdefault((x['reciter'], riwaya(x)), []).append(x)
    for (reciter, rw), xs in same.items():
        for x in xs:
            head, *rest = x['name'].replace(' هـ - ', ' هـ / ').split(' - ')  # تاريخ التسجيل بالهجري والميلادي معًا
            # الوجه قد يأتي بين شرطتين ملصقتين بالرواية: «قالون عن نافع -بالقصر مع السكون- - مرتل»
            parts = re.findall(r'-\s*([^-]+?)\s*-', head) + [p.strip(' -') for p in rest]
            parts = [p for p in parts if p and p != 'مرتل']
            if len(xs) > 1 and not any('المصحف' in p for p in parts) and 'مرتل' in x['style']:
                parts.insert(0, 'مرتل')
            parts.sort(key=lambda p: 'المصحف' not in p and p != 'مرتل')  # النوع ثم الوجه
            x['note'] = '، '.join(([x['tariq']] if x.get('tariq') else []) + parts).translate(AR)
        for x in xs:
            twins = sorted((y for y in xs if y['note'] == x['note']), key=lambda y: y['id'])
            if len(twins) > 1:
                x['_twin'] = twins.index(x) + 1
        twins = [x for x in xs if '_twin' in x]
        extra = {}
        try:
            for x in twins:
                if not x['timing']: raise ValueError('بلا توقيت')
                m = max(r['end_time'] for r in get(f"{API}/ayat_timing?surah=2&read={x['id']}")) // 60000
                extra[x['id']] = f'مدة البقرة {m // 60}:{m % 60:02d}'.translate(AR)
        except Exception:  # noqa: BLE001
            extra = {}
        if len(set(extra.values())) < len(twins):
            extra = {x['id']: 'التسجيل ' + str(x['_twin']).translate(AR) for x in twins}
        for x in twins:
            del x['_twin']
            x['note'] = '، '.join(p for p in (x['note'], extra[x['id']]) if p)
        for x in xs:
            x['label'] = ' · '.join(p for p in (reciter, rw, x['note']) if p)


def main():
    out = sys.argv[1] if len(sys.argv) > 1 else '_site'
    os.makedirs(os.path.join(out, 'data'), exist_ok=True)
    items = []
    try:
        reciters = get(f'{API}/reciters?language=ar')['reciters']
        reads = {int(x['id']) for x in get(f'{API}/ayat_timing/reads')}
    except Exception as e:  # noqa: BLE001
        print(f'تعذّر جلب فهرس المصاحف المرتلة: {e}', file=sys.stderr)
        reciters, reads = [], set()
    for rc in reciters:
        for m in rc.get('moshaf', []):
            rw = riwaya_of(m)
            if not rw: continue
            qari, rawi, tariq = rw
            parts = [p.strip() for p in m['name'].split(' - ')]
            style = ' - '.join(parts[1:]) if len(parts) > 1 else ''
            surahs = [int(s) for s in str(m.get('surah_list', '')).split(',') if s.strip()]
            items.append({
                'id': int(m['id']), 'reciter': rc['name'].strip(), 'name': m['name'].strip(), 'style': style,
                'qari': qari, 'rawi': rawi, **({'tariq': tariq} if tariq else {}),
                'jam': rawi is None or 'بالجمع' in m['name'],
                'server': m['server'], 'surahs': None if len(surahs) == 114 else surahs,
                'timing': int(m['id']) in reads,
            })
    items.sort(key=lambda x: (not x['timing'], x['surahs'] is not None, x['reciter']))
    label_items(items)
    doc = {'source': {'name': 'mp3quran', 'url': 'https://mp3quran.net/'},
           'fetched': time.strftime('%Y-%m-%d'), 'items': items}
    with open(os.path.join(out, 'data', 'recitations.json'), 'w', encoding='utf-8') as f:
        json.dump(doc, f, ensure_ascii=False, separators=(',', ':'))
    print(f'المصاحف المرتلة: {len(items)} مصحفًا، منها {sum(x["timing"] for x in items)} بتوقيت الآيات، '
          f'و{sum(x["rawi"] != "حفص" for x in items)} بغير رواية حفص.')

    # التوقيت: يُجلب مسبقًا لغير حفص كله، ولحفص يكفي أن تجلبه الواجهة عند الحاجة
    cache = os.environ.get('TIMING_CACHE') or os.path.join(out, 'data', 'timings')
    jobs = [(x['id'], s) for x in items if x['timing'] and x['rawi'] != 'حفص'
            for s in (x['surahs'] or range(1, 115))]

    def one(job):
        read, s = job
        f = os.path.join(cache, str(read), f'{s:03d}.json')
        if os.path.exists(f): return 0
        try:
            rows = get(f'{API}/ayat_timing?surah={s}&read={read}')
            n = max(x['ayah'] for x in rows)
            arr = [None] * (n + 1)
            for x in rows: arr[x['ayah']] = [x['start_time'], x['end_time']]
            os.makedirs(os.path.dirname(f), exist_ok=True)
            with open(f, 'w', encoding='utf-8') as fh: json.dump(arr, fh, separators=(',', ':'))
            return 0
        except Exception:  # noqa: BLE001
            return 1
    with ThreadPoolExecutor(6) as ex:
        failed = sum(ex.map(one, jobs))
    dst = os.path.join(out, 'data', 'timings')
    if os.path.abspath(cache) != os.path.abspath(dst) and os.path.isdir(cache):
        shutil.copytree(cache, dst, dirs_exist_ok=True)
    print(f'توقيت الآيات: {len(jobs)} سورة مطلوبة، تعذّر منها {failed}.')
    # توقيت الكلمات (تجربة بالمحاذاة الآلية، scripts/align_words.py) يُنسخ كما هو
    wt = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'word_timings')
    if os.path.isdir(wt):
        shutil.copytree(wt, os.path.join(out, 'data', 'word_timings'), dirs_exist_ok=True)


if __name__ == '__main__':
    main()
