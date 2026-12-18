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


def build_group(d):
    fmap, cites = {}, {}
    for c in d.get('citations') or []:
        cites[c['idx']] = c['content']
    sections = []
    for sec in d['sections']:
        title = clean(sec['title'], {}).rstrip(':： ').strip()
        k = kind_of(title)
        if not k:
            continue  # مثل «مجلس إدارة المشروع»
        items, cur = [], None
        for c in sec['content']:
            t = (c.get('type') or [1])[0]
            for x in c.get('citations') or []:
                cites[x['idx']] = x['content']
            txt = clean(c['content'], fmap)
            if not txt:
                continue
            if re.fullmatch(r'سورة \S+( \S+)?', txt):
                continue  # رأس السورة التالية في آخر الملف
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
        sections.append({'k': k, 't': title, 'items': items})
    notes = [None] * len(fmap)
    for idx, n in fmap.items():
        notes[n - 1] = cites.get(idx, '')
    return {'from': d['ayah_start'], 'to': d['ayah_end'], 'sections': sections, 'notes': notes}


def build(dl, suras):
    raw = os.path.join(dl, 'raw')
    idx = load_index(dl)
    os.makedirs(OUT, exist_ok=True)
    for s in sorted(suras):
        blobs = sorted({f['blob'] for f in idx if f['surah'] == s})
        groups = []
        for b in blobs:
            p = os.path.join(raw, os.path.basename(b))
            if not os.path.exists(p):
                print('ناقص', b, file=sys.stderr)
                continue
            g = build_group(json.load(open(p, encoding='utf-8')))
            if g['sections']:
                groups.append(g)
        if not groups:
            continue
        groups.sort(key=lambda g: g['from'])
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
