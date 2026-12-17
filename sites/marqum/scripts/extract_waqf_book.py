#!/usr/bin/env python3
"""يستخرج أحكام الوقف من كتب الوقف والابتداء ذات الصيغة النثرية ويربطها بكلمات المصحف،
على طريقة extract_dani.py وextract_sajawandi.py، لكتب: الأشموني، وابن الأنباري، والنحاس.

المدخل: نص الكتاب (data/waqf/sources/<key>.json، يجلبه scripts/fetch_waqf_source.py) وصفحات المصحف.
المخرج: أسطر الكتاب في data/waqf/entries.tsv، تُستبدل المستخرجة آليًّا (draft) ويبقى ما أُدخل يدويًّا
ومُطابَقًا (إلا ما أخذ المستخرج موضعه نفسه) وما سواه من الكتب.

الطريقة:
- السورة: من عناوين فهرس الكتاب («سورة …») وصفحاتها (names.surah_of)، ويُحتمل في صفحة العنوان ما قبله.
- الموضع: كل لفظ بين ﴿﴾ (أو بين قوسين بعد «الوقف على» عند ابن الأنباري) يليه حكم. إن ذُكر رقم الآية [٩٥]
  طوبق اللفظ بهيكل حروفه داخل الآية، وإلا فأقرب موضع بعد الموضع السابق في السورة.
- «ومثله: «…»» و«وكذا: «…»» بعد الحكم: مواضع أخرى بالحكم نفسه (الأشموني).
- الحكم المحكي عن غيره (عند أبي حاتم، على قول نافع…) يُنبَّه عليه في الملاحظة.
النقل بلفظه من الكتاب، وكل سطر draft حتى يُراجع.

الاستعمال: scripts/extract_waqf_book.py <ashmuni|anbari|nahhas|ansari|ikhshid> [--report] [--dry]
"""
import collections, json, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'scripts'))
from extract_dani import DIAC, skel, squeeze, surah_words, find, TSV  # noqa: E402
from extract_sajawandi import in_ayah as _in_ayah  # noqa: E402


def in_ayah(words, frag, ayah, nth=None):
    """كـin_ayah في extract_sajawandi، إلا أن الكلمة التالية للّفظ قد تطابقه أيضًا لأن الهيكل يحذف حروف المد
    ويدمج المكرر («أضغاث أحلام» و«أحلام وما»)، فإذا طابقت كلمتان متجاورتان أُخذت الأولى."""
    j = _in_ayah(words, frag, ayah, nth)
    if j is None or nth:
        return j
    while j > 0 and words[j - 1][0] == ayah and _in_ayah(words[:j], frag, ayah) == j - 1:
        j -= 1
    return j

DIG = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
ORD = {'الأول': 1, 'الأولى': 1, 'الثاني': 2, 'الثانية': 2, 'الثالث': 3, 'الثالثة': 3, 'الرابع': 4, 'الرابعة': 4}
ORD_RE = r'(?:(?P<o>' + '|'.join(sorted(ORD, key=len, reverse=True)) + r')\s*:?\s*)?'
NUM = r'\s*(?:\[\s*(?P<n>[٠-٩0-9]{1,3})\s*\])?\s*'

BOOKS = {
    'ashmuni': {
        'grades': ['ليس بوقف', 'ليسا بوقف', 'أكفى', 'أتم', 'أحسن', 'تام', 'كاف', 'كافٍ', 'حسن', 'جائز', 'صالح', 'مفهوم'],
        'mark': r'﴿(?P<f>[^﴾]{1,160})﴾',
        'lead': None,
    },
    'anbari': {
        'grades': ['ليس بتام', 'ليس بحسن', 'أتم', 'أحسن', 'تام', 'حسن', 'قبيح', 'كاف', 'صالح', 'جائز'],
        'mark': r'﴿(?P<f>[^﴾]{1,160})﴾|\((?P<g>[^()]{1,80})\)',
        # الموضع عند ابن الأنباري مسبوق بـ«الوقف على» أو «على قوله:»
        'reach': 25,
        'lead': r'(?:الوقف\s+على|على\s+قوله\s*:?|وعلى|^\s*و?|[.،؛]\s*و?)\s*(?:قوله\s*:?\s*)?$',
        'gap': r'(?:\s*(?:وقف|فهو|وهو)\s*)?',
    },
    'nahhas': {
        'grades': ['ليس بتمام', 'ليس بكاف', 'ليس بقطع كاف', 'قطع تام', 'تم الكلام', 'قطع كاف', 'قطع حسن', 'قطع صالح', 'تمام', 'التمام', 'كاف', 'حسن', 'صالح', 'جيد', 'قبيح'],
        'mark': r'﴿(?P<f>[^﴾]{1,160})﴾',
        'lead': None,
        'reach': 25,
        # عند النحاس قد يفصل بين اللفظ وحكمه: «فإنه»، «وهو»، «القطع عليه»…
        'gap': r'(?:\s*(?:فإنه|وهو|هو|القطع(?:\s+عليه)?|فالقطع(?:\s+عليه)?|والقطع(?:\s+عليه)?|الوقف|وقف)\s*)?',
    },
    # ابن الأخشيذ: «[٧٥]- ﴿يأكلان الطعام﴾ حسن وكافيتان، ﴿أنى يؤفكون﴾ سنة»: رقم الآية أول السطر،
    # و«سنة» رأس الآية، و«وقف فلان» وقف منسوب إلى إمامه
    'ikhshid': {
        'grades': ['تمام', 'حسن كاف', 'حسن وكاف', 'وقف كاف', 'وقف حسن', 'كاف', 'حسن', 'صالح', 'قبيح', 'سنتان', 'سنة', 'كافيتان', 'حسنتان', 'تامتان'],
        # «وقف أبي حاتم»، «وقف أبي الفضل الرازي»، «وقف ابن مجاهد»، «وقف الرازي»، ومعها «وكافيان/وتمام» إن جاءت؛
        # ولا يدخل في الحكم ما بعده من عطف وكلام («وأبي حاتم»، «على ألف ولام»، «ثم يبتدئ»)
        'grade_re': r'وقف\s+(?:(?:أبوي|أبوى|أبوا|أبي|أبو)\s+(?:عبد\s+الله|[ء-يً-ْ]+(?:\s+(?:بن|ابن)\s+[ء-يً-ْ]+)?)(?:\s+ال[ء-يً-ْ]+)?'
                    r'|ابن\s+[ء-يً-ْ]+|ال[ء-يً-ْ]+|نافع|يعقوب|نصير|ورش|أحمد|عيسى)(?:\s+و(?:كافي[ء-ي]*|كاف|تمام|تم))?(?![ء-يً-ْ])|يجوز الوقف',
        'normg': [(r'[ً-ْ]', ''), (r'وقف أبو(?=ا? )', 'وقف أبي'), (r'أبو[ىا] بكر', 'أبوي بكر'), (r'وقف أبيا بكر', 'وقف أبوي بكر')],
        'mark': r'\[?﴿(?P<f>[^﴾]{1,160})﴾\]?',
        'line_ayah': r'^\s*\[([٠-٩0-9]{1,3})\]\s*-',
        'clean': r'\s*\(\^[٠-٩0-9]+\)',
    },
    # الأنصاري: الألفاظ بلا علامة، يتلو كلٌّ حكمَه («نجيا صالح موثقا من الله صالح»)
    'ansari': {
        'grades': ['ليس بتام', 'ليس بكاف', 'ليس بحسن', 'أكفى منه', 'أحسن منه', 'أتم منه', 'أصلح منه', 'أكفى', 'أحسن', 'أتم', 'أصلح',
                   'تام', 'كاف', 'حسن', 'صالح', 'جائز', 'مفهوم', 'وقف بيان'],
        'plain': True, 'min1': 3,
    },
}
NORMG = {'كافٍ': 'كاف', 'ليسا بوقف': 'ليس بوقف', 'التمام': 'تمام', 'والتمام': 'تمام', 'الكافي': 'كاف', 'والكافي': 'كاف',
         'والوقف الكافي': 'كاف', 'الوقف الكافي': 'كاف', 'والحسن': 'حسن'}
# الحكم قبل اللفظ: «والتمام ﴿…﴾»، «والكافي عند أبي حاتم ﴿…﴾»، «والتمام: ﴿دساها﴾»
PRE = re.compile(r'(?P<grade>(?:وال|ال)(?:تمام|كافي)|(?:وال|ال)وقف الكافي)\s*(?P<cite>عند\s+\S+(?:\s+\S+)?)?\s*:?\s*$')
CITED = re.compile(r'^\s*[،,]?\s*(?:عند|على\s+قول|في\s+قول|على\s+مذهب|في\s+قياس|على\s+ما\s+رو|عن)(?:\s|$)')
SIMILAR = re.compile(r'(?:ومثله|ومثلها|ومثلهما|وكذا|وكذلك|ونحوه)\s*:?\s*(?:«(?P<f>[^»]{1,80})»|﴿(?P<q>[^﴾]{1,80})﴾)')


class Pre:
    """حكم مذكور قبل اللفظ، بواجهة مطابقة GRADE نفسها."""
    def __init__(self, pg, line, m):
        self.g = {'grade': pg.group('grade'), 'n': None, 'o': None}
        self.cite = bool(pg.group('cite'))
        nm = re.match(r'\s*\[\s*([٠-٩0-9]{1,3})\s*\]', line[m.end():])
        if nm:
            self.g['n'] = nm.group(1)
        self._end = m.end() + (nm.end() if nm else 0)

    def group(self, k):
        return self.g[k]

    def end(self):
        return self._end


class Plain:
    """لفظ بلا علامة قبل حكمه، بواجهة مطابقة MARK وGRADE."""
    def __init__(self, f, a, b, grade, ge):
        self.f, self.a, self.b, self.grade, self.ge = f, a, b, grade, ge

    def group(self, k):
        return {'f': self.f, 'g': None, 'grade': self.grade, 'n': None, 'o': None}[k]

    def start(self):
        return self.a

    def end(self):
        return self.ge if self is not None else self.b


STOP = {'وكذا', 'وكذلك', 'ومثله', 'و', 'على', 'الوقف', 'والوقف', 'قوله', 'عمرو', 'أبو', 'وقال', 'حاتم', 'وقيل', 'منه', 'فيهما', 'فيه', 'هنا', 'إن', 'جعل'}


def plain_marks(line, grades):
    """[(لفظ، حكم)]: كل حكم يسبقه لفظ من كلمتين إلى أربع بعد الحكم السابق، وما بعد «وقال فلان» محكي فيُترك."""
    G = re.compile(r'(?<![ء-ي])(' + '|'.join(map(re.escape, grades)) + r')(?![ء-ي])')
    out, prev = [], 0
    for g in G.finditer(line):
        seg = line[prev:g.start()]
        prev = g.end()
        if re.search(r'(?:قال|وقال)\s+\S+(?:\s+\S+)?\s*(?:فيه|فيهما|هو)?\s*$', seg):
            continue
        ws = [w for w in re.sub(r'[^ء-ي\s]', ' ', seg).split()]
        while ws and ws[0] in STOP:
            ws = ws[1:]
        ws = ws[-4:]
        while ws and ws[0] in STOP:
            ws = ws[1:]
        if not ws or (len(ws) == 1 and len(ws[0]) < 4):
            continue
        frag = ' '.join(ws)
        a = line.rfind(ws[0], 0, g.start())
        m = Plain(frag, a, g.start(), g.group(1), g.end())
        out.append((m, m))
    return out


def surah_pages(book):
    """[(page_id، السورة)] من عناوين الفهرس، مرتبة ومتصاعدة."""
    sys.path.insert(0, os.path.join(ROOT, 'scripts'))
    from waqf_names import surah_of
    heads = [(t['page_id'], surah_of(t['title'])) for t in book['toc'] if 'سورة' in t['title'] and t.get('page_id')]
    out, last = [], 0
    for j, (pid, n) in enumerate(heads):
        if n is None:   # عنوان لم يُعرف اسمه: التالي للسابق إن اتسق
            nxt = next((m for _, m in heads[j + 1:] if m), None)
            n = last + 1 if nxt is None or nxt > last + 1 else None
        if n and n > last:
            out.append((pid, n))
            last = n
    return out


def main():
    key = sys.argv[1]
    cfg = BOOKS[key]
    book = json.load(open(os.path.join(ROOT, 'data', 'waqf', 'sources', f'{key}.json'), encoding='utf-8'))
    grades = sorted(cfg['grades'], key=len, reverse=True)
    galt = '|'.join(map(re.escape, grades)) + ('|' + cfg['grade_re'] if cfg.get('grade_re') else '')
    GRADE = re.compile(NUM + ORD_RE + cfg.get('gap', '') + r'(?P<grade>' + galt + r')(?![ء-ي])')
    LAYAH = re.compile(cfg['line_ayah']) if cfg.get('line_ayah') else None
    MARK = re.compile(cfg.get('mark', '$^'))
    LEAD = re.compile(cfg['lead']) if cfg.get('lead') else None
    heads = surah_pages(book)
    sw = surah_words()
    rows, miss, seen = [], [], set()
    cursor = collections.defaultdict(int)
    cur = heads[0][1] if heads else 1

    def locate(n_list, frag, ayah, nth):
        """أول سورة من المرشحات يوجد فيها اللفظ (في الآية المذكورة، أو قرب الموضع السابق)."""
        for s in n_list:
            words = sw.get(s)
            if not words:
                continue
            if ayah:
                j = in_ayah(words, frag, ayah, nth)
                if j is not None:
                    return s, j
        for s in n_list:
            words = sw.get(s)
            if not words:
                continue
            hit = find(words, frag, cursor[s])
            if hit and (not ayah or abs(words[hit[0]][0] - ayah) <= 2):
                prev = words[cursor[s] - 1][0] if cursor[s] else 0
                if ayah or not cursor[s] or words[hit[0]][0] <= prev + cfg.get('reach', 6) or not hit[1]:
                    return s, hit[0]
        return None

    for p in sorted(book['pages'], key=lambda p: p['page_id']):
        pid, loc, text = p['page_id'], p['location'], p['text'].replace('\r', '\n')
        here = [n for hp, n in heads if hp == pid]
        before = [n for hp, n in heads if hp < pid]
        if not before and not here:
            continue   # المقدمة وما قبل أول سورة
        base = before[-1] if before else here[0]
        cands = sorted({base, *here, cur}, key=lambda s: (s != cur, s))
        for line in text.split('\n'):
            if cfg.get('clean'):
                line = re.sub(cfg['clean'], '', line)
            la = LAYAH.match(line) if LAYAH else None
            ents = []
            if cfg.get('plain'):
                ents = plain_marks(line, grades)
            for m in ([] if cfg.get('plain') else MARK.finditer(line)):
                g = GRADE.match(line, m.end())
                if not g:
                    pg = PRE.search(line[max(0, m.start() - 34):m.start()])
                    if pg:
                        ents.append((m, Pre(pg, line, m)))
                    continue
                if LEAD and not LEAD.search(line[max(0, m.start() - 22):m.start()]):
                    continue
                pre = line[max(0, m.start() - 16):m.start()]
                if re.search(r'الابتداء|يبتدأ|ابتدأ|يبتدئ|يبتدي', pre):
                    continue
                ents.append((m, g))
            for x, (m, g) in enumerate(ents):
                frag = m.group('f') or m.group('g') or ''
                frag = re.sub(r'\([٠-٩0-9]{1,3}\)|[\[\]…]|\.\.\.|\bالآية\b', ' ', frag)
                frag = ' '.join(frag.split()[-5:])
                grade = NORMG.get(g.group('grade'), g.group('grade'))
                for a_, b_ in cfg.get('normg', []):
                    grade = re.sub(a_, b_, grade)
                ayah = int(g.group('n').translate(DIG)) if g.group('n') else (int(la.group(1).translate(DIG)) if la else None)
                nth = ORD.get(g.group('o'))
                qe = ents[x + 1][0].start() if x + 1 < len(ents) else len(line)
                quote = ' '.join(line[m.start():qe].split()).rstrip('،, ')
                if len(quote) > 400:
                    cut = quote.rfind('.', 0, 400)
                    quote = quote[:cut + 1] if cut > g.end() - m.start() else quote[:400].rsplit(' ', 1)[0] + ' …'
                note = 'الحكم محكيّ عن غيره: انظر النقل.' if (getattr(g, 'cite', False) or CITED.match(line[g.end():g.end() + 16])) else ''
                if isinstance(g, Pre):   # النقل يبدأ بالحكم
                    st = line.rfind(g.group('grade'), max(0, m.start() - 34), m.start())
                    quote = ' '.join(line[st if st >= 0 else m.start():qe].split()).rstrip('،, ')[:400]
                hit = locate(cands, frag, ayah, nth)
                if not hit and cfg.get('plain'):   # اللفظ مع شيء من كلام المؤلف قبله: يُجرَّب آخره فآخره
                    ws = frag.split()
                    for n_ in range(len(ws) - 1, 0, -1):
                        f_ = ' '.join(ws[-n_:])
                        if n_ == 1 and (len(skel(f_)) < cfg.get('min1', 4) or f_ in ORD):
                            continue
                        if len(skel(f_)) >= 3 and (hit := locate(cands, f_, None, None)):
                            break
                if not hit:
                    miss.append((cur, ayah, frag, grade, loc))
                    continue
                s, j = hit
                if s != cur and s in here + [base] and s > cur:
                    cur = s
                    cands = sorted({base, *here, cur}, key=lambda t: (t != cur, t))
                cursor[s] = j + 1
                ku, k, _ = sw[s][j]
                if (s, ku, k, grade) not in seen:
                    seen.add((s, ku, k, grade))
                    rows.append((s, ku, k, grade, quote, loc, pid, note))
                # ومثله: «…» بعد الحكم وقبل الموضع التالي
                for sm in SIMILAR.finditer(line, g.end(), qe):
                    f2 = ' '.join(re.sub(r'[\[\]…]|\([٠-٩0-9]{1,3}\)', ' ', sm.group('f') or sm.group('q')).split()[-5:])
                    h2 = find(sw[s], f2, cursor[s])
                    if not h2 or sw[s][h2[0]][0] > sw[s][j][0] + 15 or sw[s][h2[0]][0] < sw[s][j][0]:
                        miss.append((s, None, f2, grade, loc))
                        continue
                    cursor[s] = h2[0] + 1
                    ku2, k2, _ = sw[s][h2[0]]
                    if (s, ku2, k2, grade) not in seen:
                        seen.add((s, ku2, k2, grade))
                        rows.append((s, ku2, k2, grade, quote, loc, pid, note))
    rows.sort(key=lambda r: (r[0], r[1], r[2]))
    url = book['source']['url'] + '/{}'
    lines = open(TSV, encoding='utf-8').readlines()
    got = {(str(r[0]), str(r[1]), str(r[2])) for r in rows}
    manual = [l for l in lines if l.startswith(key + '\t') and '\tdraft\t' not in l and tuple(l.split('\t')[1:4]) not in got]
    keep = [l for l in lines if not l.startswith(key + '\t')]
    while keep and not keep[-1].strip():
        keep.pop()
    if '--dry' not in sys.argv:
        with open(TSV, 'w', encoding='utf-8') as fh:
            fh.writelines(keep)
            fh.write('\n')
            fh.writelines(manual)
            for s, ku, k, grade, quote, loc, pid, note in rows:
                fh.write('\t'.join([key, str(s), str(ku), str(k), grade, quote.replace('\t', ' '), loc, str(pid), note,
                                    'draft', url.format(pid)]) + '\n')
    c = collections.Counter(r[3] for r in rows)
    print(f'{key}: {len(rows)} حكمًا في {len({r[0] for r in rows})} سورة {dict(c.most_common())}؛ لم يُربط {len(miss)}؛ يدوي باقٍ {len(manual)}')
    if '--report' in sys.argv:
        for x in miss:
            print('لم يُربط', *x)


if __name__ == '__main__':
    main()
