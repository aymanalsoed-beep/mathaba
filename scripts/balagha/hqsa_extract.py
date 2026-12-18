#!/usr/bin/env python3
"""موسوعة التفسير البلاغي (مجمع القرآن الكريم بالشارقة) → data/balagha/hqsa/<سورة>.json

المصدر: ملفات الموقع الرقمي للموسوعة (hqsa-quran-tafseer.web.app)، وهي في حاوية
storage.googleapis.com/test-scratch-1.firebasestorage.app/quran_data/tafseer_content/
وفهرسها index.json. نزّلها أولًا (ملف لكل مقطع):

    python3 -I scripts/balagha/hqsa_extract.py fetch <مجلد_التنزيل> [السور...]
    python3 -I scripts/balagha/hqsa_extract.py build <مجلد_التنزيل> [السور...]

بلا سور = القرآن كله. الناتج ملف لكل سورة: مقاطعها، ولكل مقطع أبوابه كما في الموسوعة
(المناسبة، شرح المفردات، المعنى الإجمالي، الإيضاح اللغوي والبلاغي، الفروق المعجمية،
التعريف العام بالسورة)، ولكل نكتة عنوانها وسطر خلاصتها ونصها، والحواشي مرقّمة لكل مقطع.
في النص: ﴿…﴾ نص قرآني، و[[n]] موضع الحاشية n.
"""
import html
import json
import os
import re
import subprocess
import sys

BASE = 'https://storage.googleapis.com/test-scratch-1.firebasestorage.app/'
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
OUT = os.path.join(ROOT, 'data', 'balagha', 'hqsa')

KINDS = [  # (المفتاح، كلمة في عنوان الباب)
    ('munasaba', 'مناسب'), ('mufradat', 'مفردات'), ('ijmali', 'إجمال'),
    ('idah', 'إيضاح'), ('furuq', 'فروق'), ('tarif', 'تعريف'),
]
STRIP = re.compile('[\u064B-\u0652\u0670\u0640]')


def kind_of(title):
    t = STRIP.sub('', title).replace('ة', 'ه')
    for k, w in KINDS:
        if STRIP.sub('', w).replace('ة', 'ه') in t:
            return k
    # «آياتِ لِما قبلَها:» عنوان مبتور لباب المناسبة
    return 'munasaba' if 'لما قبل' in t else None


def clean(s, fmap):
    """نص بلا وسوم، وحواشيه [[n]] بترقيم المقطع."""
    s = re.sub(r'\u200b?<span class="fid">(\d+)</span>',
               lambda m: f'[[{fmap.setdefault(int(m.group(1)), len(fmap) + 1)}]]', s)
    s = re.sub(r'<[^>]+>', '', s)
    s = html.unescape(s).replace('\u200b', '')
    s = re.sub(r'[ \t]+', ' ', s)
    s = re.sub(r' *\n *', '\n', s)
    return s.strip()


def load_index(dl):
    p = os.path.join(dl, 'index.json')
    if not os.path.exists(p):
        subprocess.run(['curl', '-sf', '-m', '120', '-o', p, BASE + 'quran_data/tafseer_content/index.json'], check=True)
    return json.load(open(p, encoding='utf-8'))['files']


def wanted(args):
    return {int(a) for a in args} if args else set(range(1, 115))


def fetch(dl, suras):
    blobs = sorted({f['blob'] for f in load_index(dl) if f['surah'] in suras})
    raw = os.path.join(dl, 'raw')
    os.makedirs(raw, exist_ok=True)
    for b in blobs:
        p = os.path.join(raw, os.path.basename(b))
        if os.path.exists(p) and os.path.getsize(p) > 0:
            continue
        subprocess.run(['curl', '-sf', '-m', '120', '--retry', '3', '-o', p, BASE + b], check=False)
    print(len(blobs), 'مقطعًا')


def norm_name(n):
    return STRIP.sub('', n).replace('إ', 'ا').replace('أ', 'ا').replace('ة', 'ه').replace(' ', '')


def surah_names(raw):
    names = {}
    q = os.path.join(ROOT, 'sites', 'fasr', 'src', 'data', 'quran.json')
    if os.path.exists(q):
        for x in json.load(open(q, encoding='utf-8'))['surahs']:
            names[norm_name(x['name'])] = x['n']
    for f in os.listdir(raw):  # بإملاء الموقع
        d = json.load(open(os.path.join(raw, f), encoding='utf-8'))
        names[norm_name(d.get('surah_name') or '')] = d['surah_num']
    return names


def build_groups(d, names):
    """مقاطع الملف. بعض ملفات الموقع تجمع مقاطع متتالية في ملف واحد، ورأس المقطع التالي
    (نص آياته و[السورة: من - إلى]) ملتصق بآخر فقرة قبله، فيُقسم الملف عنده."""
    cites = {}
    for c in d.get('citations') or []:
        cites[c['idx']] = c['content']
    # رأس المقطع: نص الآيات بأرقامها ثم [السورة: من - إلى]، ولا تُحمل عليه آية مستشهد بها (لا رقم فيها)
    head = re.compile(r'﴿[^﴾]*[٠-٩]+\s*﴾\s*\[\s*([^\]:]+?)\s*:\s*(\d+)(?:\s*[-–]?\s*(\d+))?\s*\]\s*$')
    groups = []

    def new_group(a, b, sura=None):
        g = {'s': sura or d['surah_num'], 'from': a, 'to': b, 'sections': [], 'fmap': {}}
        groups.append(g)
        return g

    g = new_group(d['ayah_start'], d['ayah_end'])
    for sec in d['sections']:
        title = clean(sec['title'], {}).rstrip(':： ').strip()
        k = kind_of(title)
        if not k:
            continue  # مثل «مجلس إدارة المشروع»
        items, cur = [], None
        g['sections'].append({'k': k, 't': title, 'items': items})
        for c in sec['content']:
            t = (c.get('type') or [1])[0]
            for x in c.get('citations') or []:
                cites[x['idx']] = x['content']
            txt = clean(c['content'], g['fmap'])
            nxt = None
            m = head.search(txt)
            if m:
                ns, a = names.get(norm_name(m.group(1))), int(m.group(2))
                # المقطع التالي في السورة نفسها، أو أول السورة التالية
                b = int(m.group(3) or a)
                if (ns == g['s'] and a > g['from'] and b > g['to']) or (ns == g['s'] + 1 and a == 1):
                    nxt = (a, b, ns)
                    txt = txt[:m.start()].strip()
            if txt and not re.fullmatch(r'سورة \S+( \S+)?', txt):  # رأس السورة التالية في آخر الملف
                # أنماط الملفات تختلف بين الدفعات، فالعنوان: سطر من النوع 2 أو 3 ينتهي بنقطتين
                if t in (2, 3) and txt.endswith(':') and len(txt) < 200:
                    cur = {'h': txt.rstrip(':').strip(), 'p': []}
                    items.append(cur)
                elif t in (2, 3) and cur is not None and 'h' in cur and 'sum' not in cur and not cur['p']:
                    cur['sum'] = txt  # سطر الخلاصة تحت العنوان
                elif t in (2, 3) and cur is None and len(txt) < 200:
                    cur = {'sum': txt, 'p': []}  # خلاصة الباب (المناسبة، المعنى الإجمالي)
                    items.append(cur)
                else:
                    if cur is None:
                        cur = {'p': []}
                        items.append(cur)
                    cur['p'].extend(x.strip() for x in re.split(r'\n\s*\n', txt) if x.strip())
            if nxt:
                g = new_group(*nxt)
                items, cur = [], None  # بقية الباب (إن بقي منه شيء) لا تُنسب إلى المقطع الجديد
    out = []
    for g in groups:
        notes = [''] * len(g['fmap'])
        for idx, n in g.pop('fmap').items():
            notes[n - 1] = cites.get(idx, '')
        g['notes'] = notes
        g['sections'] = [x for x in g['sections'] if x['items']]
        if g['sections']:
            out.append(g)
    return out


# مقاطع رقّمها الموقع خطأً، صُحّحت على المطبوع (خزانة المعارف)
RANGE_FIX = {
    (55, 40, 44): (41, 45),  # ج59/ص49: [الرحمن: 41 - 45]
}


def build(dl, suras):
    raw = os.path.join(dl, 'raw')
    names = surah_names(raw)
    q = json.load(open(os.path.join(ROOT, 'sites', 'fasr', 'src', 'data', 'quran.json'), encoding='utf-8'))
    counts = {x['n']: x['ayat'] for x in q['surahs']}
    blob_sura = {os.path.basename(x['blob']): x['surah'] for x in load_index(dl)}
    by = {}
    for f in sorted(os.listdir(raw)):
        d = json.load(open(os.path.join(raw, f), encoding='utf-8'))
        d['surah_num'] = blob_sura.get(f, d['surah_num'])  # الفهرس أصح من الملف (s011_a117 مثلًا)
        for g in build_groups(d, names):
            s = g.pop('s')
            if g['to'] > counts.get(s, 999) and g['to'] <= counts.get(s + 1, 0):
                s += 1  # s010_a117 في الموقع هو هود 117
            by.setdefault(s, []).append(g)
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    from khizana_parse import all_groups
    khizana = all_groups()
    os.makedirs(OUT, exist_ok=True)
    for s in sorted(suras):
        # مقطع مكرر (في ملفه وفي ملف آخر جمعه مع غيره): يبقى الأول
        seen, groups = set(), []
        for g in by.get(s, []):
            if (s, g['from'], g['to']) in RANGE_FIX:
                g['from'], g['to'] = RANGE_FIX[(s, g['from'], g['to'])]
        for g in sorted(by.get(s, []), key=lambda g: (g['from'], g['to'])):
            if (g['from'], g['to']) not in seen:
                seen.add((g['from'], g['to']))
                groups.append(g)
        # ما ليس في ملفات الموقع: من نسخة خزانة المعارف (scripts/balagha/khizana/)
        have = {a for g in groups for a in range(g['from'], g['to'] + 1)}
        for g in khizana.get(s, []):
            if any(a not in have for a in range(g['from'], g['to'] + 1)):
                groups.append(g)
        groups.sort(key=lambda g: (g['from'], g['to']))
        if not groups:
            continue
        out = {
            'source': {
                'book': 'موسوعة التفسير البلاغي', 'by': 'مجمع القرآن الكريم بالشارقة',
                'link': 'https://hqsa-quran-tafseer.web.app/', 'khizana': 1100001,
            },
            'status': 'draft', 'surah': s, 'groups': groups,
        }
        with open(os.path.join(OUT, f'{s}.json'), 'w', encoding='utf-8') as f:
            json.dump(out, f, ensure_ascii=False, separators=(',', ':'))
        print(s, len(groups), 'مقطعًا')


if __name__ == '__main__':
    cmd, dl, *rest = sys.argv[1:]
    {'fetch': fetch, 'build': build}[cmd](dl, wanted(rest))
