"""نصوص منسوخة من نسخة «موسوعة التفسير البلاغي» في خزانة المعارف (الكتاب 1100001)
للمقاطع التي ليست في ملفات الموقع، بالشكل نفسه الذي يخرجه hqsa_extract.

صيغة الملف scripts/balagha/khizana/<سورة>_<من>-<إلى>.txt:
    @page <الجزء>/<الصفحة>
    نص الصفحة، سطرًا سطرًا كما في الخزانة، وفيه أرقام الحواشي (1) (2)…
    @fn
    (1) نص الحاشية
    @page …
السطر الذي يبدأ بـ «+» يكمل الفقرة التي قبله (الفقرة المقطوعة بين صفحتين).
السطر «@sec <نوع>» يفتح بابًا من ذلك النوع لنص لا عنوان باب له في المطبوع
(كالكلام على الحروف المقطعة قبل «الإيضاح»)، والبابان المتتاليان من نوع واحد يُدمجان.
"""
import os
import re

KN = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'khizana')
SEC = [('munasaba', 'مناسب'), ('mufradat', 'مفردات'), ('ijmali', 'إجمال'),
       ('idah', 'إيضاح'), ('furuq', 'فروق'), ('tarif', 'تعريف')]
STRIP = re.compile('[\u064B-\u0652\u0670\u0640]')


def sec_kind(line):
    if not line.endswith(':') or len(line) > 70:
        return None
    t = STRIP.sub('', line)
    for k, w in SEC:
        if w in t and (k != 'munasaba' or ('لما قبل' in t and ('الآية' in t or 'الآيات' in t or 'الآيتين' in t or 'السورة' in t))) and (k != 'tarif' or 'بالسور' in t):
            return k
    return None


def parse(path):
    s, rng = os.path.basename(path)[:-4].split('_')
    a, b = map(int, rng.split('-'))
    pages, cur = [], None
    for raw in open(path, encoding='utf-8').read().split('\n'):
        line = raw.strip()
        if line.startswith('@page'):
            vol, pg = line.split()[1].split('/')
            cur = {'loc': (int(vol), int(pg)), 'lines': [], 'fn': {}, 'infn': False}
            pages.append(cur)
        elif line == '@fn':
            cur['infn'] = True
        elif line and cur:
            if cur['infn']:
                m = re.match(r'\((\d+)\)\s*(.*)', line)
                if m:
                    cur['fn'][int(m.group(1))] = m.group(2)
            else:
                cur['lines'].append(line)
    notes, lines = [], []
    for p in pages:
        local = {}
        for n, t in sorted(p['fn'].items()):
            notes.append(t)
            local[n] = len(notes)
        for line in p['lines']:
            line = re.sub(r'\((\d+)\)', lambda m: f'[[{local[int(m.group(1))]}]]' if int(m.group(1)) in local else m.group(0), line)
            if line.startswith('+') and lines:
                lines[-1] += ' ' + line[1:].strip()
            else:
                lines.append(line)
    sections, items, it = [], None, None
    for line in lines:
        if line.startswith('﴿') and re.search(r'\]\s*$', line) and not sections:
            continue  # رأس المقطع
        forced = line[5:].strip() if line.startswith('@sec ') else None
        k = forced or sec_kind(line)
        if k:
            if sections and sections[-1]['k'] == k:
                items = sections[-1]['items']
                if forced is None:
                    sections[-1]['t'] = line.rstrip(':').strip()
            else:
                items = []
                sections.append({'k': k, 't': '' if forced else line.rstrip(':').strip(), 'items': items})
            it = None
            continue
        if items is None:
            continue
        if line.startswith('@sum '):  # خلاصة ثانية داخل النكتة نفسها، كما في نص الموقع
            it = {'sum': line[5:].strip(), 'p': []}
            items.append(it)
        elif line.endswith(':') and len(line) < 200:
            it = {'h': line.rstrip(':').strip(), 'p': []}
            items.append(it)
        elif it is not None and 'h' in it and 'sum' not in it and not it['p'] and len(line) < 200 and '[[' not in line:
            it['sum'] = line
        elif it is None and len(line) < 200 and '[[' not in line and not line.startswith(('1)', '١)')):
            it = {'sum': line, 'p': []}
            items.append(it)
        else:
            if it is None:
                it = {'p': []}
                items.append(it)
            it['p'].append(line)
    locs = [p['loc'] for p in pages]
    return int(s), {'from': a, 'to': b, 'sections': sections, 'notes': notes,
                    'print': [locs[0][0], locs[0][1], locs[-1][1]] if locs else None, 'src': 'khizana'}


def all_groups():
    out = {}
    if os.path.isdir(KN):
        for f in sorted(os.listdir(KN)):
            if f.endswith('.txt'):
                s, g = parse(os.path.join(KN, f))
                out.setdefault(s, []).append(g)
    return out
