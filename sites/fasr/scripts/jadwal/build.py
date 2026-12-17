"""يستخرج من «الجدول في إعراب القرآن وصرفه وبيانه» لمحمود صافي أبواب الصرف والبلاغة والفوائد، آيةً آيةً.

المصدر: نسخة «تراث» الكاملة للكتاب (https://app.turath.io/book/22916)، وتُنزَّل هكذا:
  curl -o jadwal.json https://files.turath.io/books-v3/22916.json
  curl -o jadwal-meta.json 'https://api.turath.io/book?id=22916&include=indexes&ver=3'
الاستعمال (من جذر المستودع):
  python3 -I sites/fasr/scripts/jadwal/build.py jadwal.json jadwal-meta.json
الناتج: sites/fasr/content/jadwal/<سورة>.json، ملف لكل سورة:
  {book, status, g: [{a: [من، إلى], p: [[ج، ص]...], sarf: [[اللفظ، النص، [مفاتيح الكلمات]]...], bayan, fawaid}]}
يُربط كل بند صرفي بكلمات الآيات التي يقع عليها لفظه (مقابلة آلية بالرسم الإملائي والأصل)، وما لم يُربط يبقى في صرف الآية.
حواشي الصفحات تُحذف هنا، وإعراب الكتاب لا يُستخرج (الإعراب في فسر من «التفصيل»).
"""
import html
import json
import os
import re
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..', '..'))
FASR = os.path.join(ROOT, 'sites', 'fasr')
OUT = os.path.join(FASR, 'content', 'jadwal')
DIG = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
TITLE = re.compile(r'<span[^>]*data-type="title"[^>]*data-level="(\d)"[^>]*>(.*?)</span>', re.S)
HEAD2 = re.compile(r'\((\d+)\)\s*:\s*(?:آية|الآية|الآيات|الايات|آيه)\s*(\d+)(?:\s*(?:الي|إلى|الى|إلي|-)\s*(\d+))?')
KIND = {'الصرف': 'sarf', 'البلاغة': 'bayan', 'لبلاغة': 'bayan', 'الفوائد': 'fawaid', 'فوائد': 'fawaid'}
HARAKAT = re.compile(r'[\u064B-\u0652\u0670\u06D6-\u06ED\u0640]')


def norm(t):
    t = HARAKAT.sub('', t)
    t = re.sub('[أإآٱ]', 'ا', t)
    return t.replace('ى', 'ي').replace('ة', 'ه').replace('ؤ', 'و').replace('ئ', 'ي').replace('ء', '').strip()


def strip_pre(t):
    """صور الكلمة بعد نزع السوابق الشائعة."""
    out = {t}
    for p in ('وال', 'فال', 'بال', 'كال', 'لل', 'ال', 'و', 'ف', 'ب', 'ل', 'ك', 'س'):
        for x in list(out):
            if x.startswith(p) and len(x) - len(p) >= 2:
                out.add(x[len(p):])
    return out


def clean(t):
    t = re.sub(r'<[^>]+>', '', t)
    t = html.unescape(t)
    t = re.sub(r'\s*\(\^[٠-٩0-9]+\)', '', t)
    t = re.sub(r'[ \t]+', ' ', t)
    t = re.sub(r' *\n *', '\n', t)
    return re.sub(r'\n{2,}', '\n', t).strip()


IRAB_START = re.compile(r'^\s*(?:وجملة|والجملة|والمصدر المؤوّل|والمصدر المؤول|جملة\s*:|\((?:الواو|الفاء|الهمزة|اللام|ثمّ|ثم|إنّ|إن|لا|ما|قد|كلّا)\)\s+(?:عاطفة|استئنافيّة|استئنافية|رابطة|للاستفهام|حرف|زائدة|نافية|للعطف|واقعة|حرف))')
IRAB_WORDS = ('متعلّق', 'متعلق', 'منصوب', 'مجرور', 'مرفوع', 'في محلّ', 'في محل', 'مبنيّ', 'مبني', 'معطوف', 'مفعول به', 'فاعل')
SARF_CUE = re.compile(r'وزن|مصدر|جمع|مفرد|اسم فاعل|اسم مفعول|صفة مشبّهة|صفة مشبهة|مبالغة|إعلال|إبدال|أصله|الثلاثيّ|الثلاثي|الرباعيّ|المزيد|باب |جامد|مشتقّ|مشتق|تصغير|مؤنّث|مؤنث')


def drop_irab(text):
    """في مقاطع الآيات المتعددة يتخلل إعرابُ الآيات التالية بابَ الصرف بلا عنوان؛ تُحذف أسطره."""
    out = []
    for line in text.split('\n'):
        hits = sum(line.count(w) for w in IRAB_WORDS)
        if (IRAB_START.match(line) or hits >= 3) and not SARF_CUE.search(line[:120]):
            continue
        out.append(line)
    return '\n'.join(out)


def sarf_items(text):
    """«(اسم) فيه إبدال…» بنودًا: [اللفظ، النص]. ما قبل أول بند يبقى بندًا بلا لفظ."""
    text = re.sub(r'\s*(\([٠-٩0-9]{1,3}\)\s*[^\s:()]{1,20}(?: [^\s:()]{1,15})?\s*:)', r'\n\1', text)
    parts = re.split(r'(?:^|\n|(?<=[.:]) )\s*[-–]?\s*\(([^()\n]{1,40})\)\s*', text)
    items = []
    if parts[0].strip():
        items.append([None, parts[0].strip()])
    for i in range(1, len(parts), 2):
        word, body = parts[i].strip(), parts[i + 1].strip().lstrip('،,:.: ').strip()
        m = re.match(r'^[٠-٩0-9]+$', word) and re.match(r'^([^:\n]{1,30}):\s*(.*)$', body, re.S)
        if m:  # «(٥٠) مستنفرة: …»: الرقم رقم الآية، واللفظ بعده
            word, body = m.group(1).strip(), m.group(2).strip()
        items.append([word, body])
    return items


def index_groups(book_meta_idx):
    """مقاطع الكتاب من فهرسه: [(سورة، من، إلى)] بترتيبها."""
    out = []
    for h in book_meta_idx.get('headings', []):
        if h.get('level') != 2:
            continue
        m = HEAD2.search(h['title'].translate(DIG))
        if m:
            out.append((int(m.group(1)), int(m.group(2)), int(m.group(3) or m.group(2)), h['page']))
    return out


def main(src, meta_src):
    book = json.load(open(src, encoding='utf-8'))
    idx = json.load(open(meta_src, encoding='utf-8'))['indexes']
    ranges = index_groups(idx)
    quran = json.load(open(os.path.join(FASR, 'src', 'data', 'quran.json'), encoding='utf-8'))
    words, ayat = quran['words'], quran['ayat']
    blocks, cur, kind, hi = [], None, None, 0
    seen = []  # عناوين الفهرس التي بلغتها الصفحات
    for pno, pg in enumerate(book['pages'], 1):
        while hi < len(ranges) and ranges[hi][3] <= pno:
            seen.append(ranges[hi])
            hi += 1
        body = (pg.get('text') or '').split('_________')[0]
        vp = [int(str(pg.get('vol', 0)).translate(DIG) or 0), pg.get('page')]
        toks = re.split(r'(<span id="aya-\d+">\s*</span>\s*﴿.*?﴾|<span[^>]*data-type="title"[^>]*>.*?</span>)', body, flags=re.S)
        for t in toks:
            if not t:
                continue
            if t.startswith('<span id="aya-'):
                nums = [int(x) for x in re.findall(r'\(([0-9]+)\)', t.translate(DIG))]
                if not nums:
                    continue
                # السورة من أقرب عنوان في الفهرس يقع رقم الآية في مقطعه
                hit = next((r for r in reversed(seen[-6:]) if r[1] <= nums[0] <= r[2]), seen[-1] if seen else None)
                if not hit:
                    continue
                cur = {'s': hit[0], 'a': [nums[0], nums[-1]], 'p': [], 'sarf': [], 'bayan': [], 'fawaid': []}
                blocks.append(cur)
                kind = None
                continue
            m = TITLE.match(t)
            if m:
                lv, v = int(m.group(1)), clean(m.group(2))
                kind = KIND.get(v.rstrip(':.: ').strip()) if lv == 3 else None
                continue
            if cur and kind and t.strip():
                cur[kind].append(t)
                if vp not in cur['p']:
                    cur['p'].append(vp)
    # دمج كتل الآيات في مقاطع الفهرس (الصرف والبلاغة يأتيان بعد آخر آية في المقطع)
    rng = {}
    for s, a1, a2, _p in ranges:
        for a in range(a1, a2 + 1):
            rng.setdefault((s, a), (a1, a2))
    merged = {}
    for b in blocks:
        r = rng.get((b['s'], b['a'][0]), tuple(b['a']))
        g = merged.setdefault((b['s'], r), {'s': b['s'], 'a': list(r), 'p': [], 'sarf': [], 'bayan': [], 'fawaid': []})
        g['a'] = [min(g['a'][0], b['a'][0]), max(g['a'][1], b['a'][1])]
        for f in ('sarf', 'bayan', 'fawaid'):
            g[f] += b[f]
        g['p'] += [x for x in b['p'] if x not in g['p']]
    groups = list(merged.values())
    by_s = {}
    unmatched = total = 0
    for g in groups:
        s, (a1, a2) = g['s'], g['a']
        keys = [k for a in range(a1, a2 + 1) for k in ayat.get(f'{s}:{a}', {}).get('words', [])]
        forms = {k: strip_pre(norm(words[k].get('plain', ''))) | {norm(words[k].get('lemma', ''))} for k in keys}
        sarf = []
        for word, txt in sarf_items(drop_irab(clean('\n'.join(g['sarf'])))):
            hit = []
            if word:
                total += 1
                wn = {norm(x) for x in re.split(r'[،,]| و', word) if x.strip()}
                hit = [k for k in keys if wn & forms[k]] or [k for k in keys if any(len(x) >= 3 and x in norm(words[k].get('plain', '')) for x in wn)]
                unmatched += not hit
            sarf.append([word, txt, hit])
        e = {'a': g['a'], 'p': g['p']}
        if sarf:
            e['sarf'] = sarf
        for f in ('bayan', 'fawaid'):
            t = clean('\n'.join(g[f]))
            if t:
                e[f] = t
        if len(e) > 2:
            by_s.setdefault(s, []).append(e)
    os.makedirs(OUT, exist_ok=True)
    meta = {'title': 'الجدول في إعراب القرآن وصرفه وبيانه', 'author': 'محمود بن عبد الرحيم صافي', 'death': 1376,
            'source': 'https://app.turath.io/book/22916', 'edition': 'دار الرشيد، دمشق؛ مؤسسة الإيمان، بيروت، ط٤، ١٤١٨هـ'}
    for s, g in sorted(by_s.items()):
        with open(os.path.join(OUT, f'{s}.json'), 'w', encoding='utf-8') as f:
            json.dump({'book': meta, 'status': 'draft', 'g': g}, f, ensure_ascii=False, separators=(',', ':'))
    print(f'{len(groups)} مقطعًا، {len(by_s)} سورة؛ بنود الصرف {total}، لم يُربط منها {unmatched}', file=sys.stderr)


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
