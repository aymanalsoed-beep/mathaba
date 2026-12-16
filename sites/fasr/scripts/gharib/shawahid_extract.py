"""يستخرج الشواهد الشعرية من نصوص كتب الغريب كاملةً ويُلحقها بنقل الكتاب في content/gharib/*.json.

الكتب: أبو عبيدة (AU)، ابن قتيبة (IQ)، السجستاني (SJ)، الراغب (RG)، السمين (SM)، ابن الهائم (IH)،
من نسخ OpenITI في /home/claude/src/<رمز>.txt (انظر README). واليزيدي (yazidi.tsv) لا شواهد في متنه المنسوخ.

الطريقة: يُحدَّد موضع كل نقل في نص الكتاب (بمطابقة أول حروفه، وتُرجَّح الصفحة المذكورة في loc)،
ثم يُعدّ «مقطعه» من موضعه إلى موضع النقل التالي من الكتاب نفسه أو رأس المادة أو الآية المستشهد بها التالية،
بحد أقصى. وكل بيت تام (شطران بينهما « ... ») في المقطع يُعدّ شاهدًا لذلك النقل، مع قائله إن سُمّي قبله.
لا يُحذف شاهد موجود؛ يُضاف الجديد بعد إزالة المكرر. التشغيل من مجلد فسر: python3 scripts/gharib/shawahid_extract.py
"""
import bisect, glob, json, os, re, sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from common import Book, PAGE, clean, norm

SRC = '/home/claude/src'
BOOKS = {  # رمز: (معرّف الكتاب، متعدد الأجزاء، أقصى طول للمقطع، حدود إضافية تنهي المقطع)
    'AU': ('abu_ubayda_majaz', True, 1500, None),
    'IQ': ('ibn_qutayba_gharib', False, 1200, None),
    'IH': ('ibn_haim_tibyan', False, 900, None),
    'SJ': ('sijistani_nuzha', False, 600, None),
    'RG': ('raghib_mufradat', False, 700, r'\[[^\]/\[]{2,20}/\s*\d'),
    'SM': ('samin_umda', True, 900, r'\{[^}]{2,200}\}\s*\['),
}
# في الكتب المرتبة على الحروف والمواد (السجستاني، الراغب، السمين) يتسع المقطع لألفاظ أخرى،
# فلا يُقبل البيت إلا إن كان فيه لفظ من جذر الكلمة.
ROOTCHECK = {'SJ', 'RG', 'SM'}
WEAK = set('اويء')

def has_root(v, root):
    if not root: return True
    rl = [letters(x) for x in root.split('-')]
    rl = [x for x in rl if x and x not in WEAK]
    if not rl: return True
    for w in v.split():
        w = letters(w); i = 0
        for ch in w:
            if i < len(rl) and ch == rl[i]: i += 1
        if i == len(rl): return True
    return False
MAXSH = 8
HEAD = re.compile(r'(?m)^###')
VERSE = re.compile(r'([^\n.:؛]{8,100}?\s\.\.\.\s[^\n]{4,100})')
POET = re.compile(r'(?:قال|وقال|وأنشد|أنشد|قول|كقول|وقول|ومنه قول)\s+([^:\n،.\[\]]{2,40}?)\s*(?:\[[^\]]*\])?\s*:?\s*$')
GENERIC = re.compile(r'^(?:الشاعر|الآخر|آخر|الراجز|القائل|الأول|فيه|فيها|فيهم|له|لها|تعالى|الله)')

def letters(s):
    return re.sub(r'[^ا-ي]', '', norm(s))

class Text:
    def __init__(self, key, multi):
        self.b = Book(os.path.join(SRC, key + '.txt'), multi)
        t = PAGE.sub(lambda m: re.sub(r'[^\n]', ' ', m.group()), self.b.t)  # تبقى الأسطر والمواضع
        self.t = t
        L, O = [], []
        for i, ch in enumerate(t):
            c = letters(ch)
            if c: L.append(c); O.append(i)
        self.L, self.O = ''.join(L), O
        self.heads = [m.start() for m in HEAD.finditer(t)]

    def find(self, text, loc):
        want = pageof(loc)
        for n in (30, 18):
            k = letters(text)[:n]
            if len(k) < 10: return None
            hits = [m.start() for m in re.finditer(re.escape(k), self.L)]
            if hits: break
        else:
            return None
        def dist(i):
            v, p = self.b.page(self.O[i])
            if want is None: return 0
            return abs((want[0] or v) - v) * 10000 + abs(want[1] - p)
        i = min(hits, key=dist)
        return self.O[i] if dist(i) <= 2 else None

def pageof(loc):
    if not loc: return None
    m = re.match(r'(?:ج(\d+)/)?ص(\d+)', loc)
    return (int(m.group(1)) if m.group(1) else None, int(m.group(2))) if m else None

def verses(seg):
    out = []
    flat = seg  # البيت سطر واحد في نسخ OpenITI؛ لا تُوصل الأسطر فيلتحق النثر بعجز البيت
    for m in VERSE.finditer(flat):
        v = clean(re.sub(r'«\s*\d+\s*».*$', '', m.group(1))).strip(' .#')
        mb = re.match(r'^\[?من ([^\]]{3,20})\]\s*', v)
        if mb: v = v[mb.end():]
        v = re.sub(r'^[/\s]*\d+\s*-\s*', '', v)
        v = re.sub(r'\s*«[^»]*»\s*$', '', v)
        v = re.sub(r'^[(\[]|[)\]]$', '', v).strip()
        if '...' not in v or len(letters(v)) < 14: continue
        parts = [x.strip() for x in v.split('...', 1)]
        if len(parts[1]) > len(parts[0]) * 1.6 + 15: continue  # التحق بالعجز نثر في السطر نفسه
        if any(len(x.split()) < 2 or re.search(r'(الآية|إلخ|إلى آخره)\W*$', x) for x in parts): continue
        before = clean(flat[max(0, m.start() - 90):m.start()].replace('\n~~', ' ').replace('#', ' '))
        pm = POET.search(before)
        n = pm.group(1).strip() if pm else ''
        if n.startswith('لل'): n = 'ال' + n[2:]          # «للأعشى» ← الأعشى
        elif n.startswith(('لأ', 'لام', 'لع')): n = n[1:]  # «لأبي ذؤيب»، «لامرئ القيس»، «لعنترة»
        if not n or GENERIC.match(n) or len(n.split()) > 6: n = 'غير منسوب'
        bahr = re.search(r'\[من (ال[ء-ي]+|مجزوء ال[ء-ي]+|مشطور ال[ء-ي]+)\]', before)
        sh = {'v': v, 'n': n}
        if bahr: sh['bahr'] = bahr.group(1)
        elif mb and re.match(r'(ال|مجزوء|مشطور)', mb.group(1)): sh['bahr'] = mb.group(1).strip()
        out.append(sh)
    return out

def main():
    files = {p: json.load(open(p, encoding='utf-8')) for p in sorted(glob.glob(os.path.join(HERE, '../../content/gharib/*.json'))) if not p.endswith('books.json')}
    by_book = defaultdict(list)
    for p, L in files.items():
        if not isinstance(L, list): continue
        for e in L:
            for q in e.get('nuqul', []):
                by_book[q['book']].append((q, e.get('root')))
    stats = {}
    for key, (bid, multi, cap, stop) in BOOKS.items():
        T = Text(key, multi)
        located = []
        miss = 0
        for q, root in by_book[bid]:
            off = T.find(q.get('text', ''), q.get('loc'))
            if off is None: miss += 1; continue
            located.append((off, id(q), q, root))
        located.sort(key=lambda x: x[0])
        starts = sorted({x[0] for x in located})
        added = 0; withsh = 0; fixed = 0
        lines = {}
        for sh in verses(T.t):
            lines.setdefault(letters(sh['v'].split('...')[0])[:30], sh['v'])
        for q, _ in by_book[bid]:
            for o in q.get('shahid', []):  # بيت قديم التحق بعجزه نثرٌ: يُستبدل بسطره في الكتاب
                lv = lines.get(letters(o['v'].split('...')[0])[:30])
                if lv and len(lv) < len(o['v']) and o['v'].startswith(lv.split('...')[0][:10]):
                    o['v'] = lv; fixed += 1
        for off, _, q, root in located:
            j = bisect.bisect_right(starts, off)
            end = min(starts[j] if j < len(starts) else len(T.t), off + cap)
            h = bisect.bisect_right(T.heads, off)
            if h < len(T.heads): end = min(end, T.heads[h])
            if stop:
                m = re.compile(stop).search(T.t, off + 20, end)
                if m: end = m.start()
            new = verses(T.t[off:end])
            if key in ROOTCHECK: new = [x for x in new if has_root(x['v'], root)]
            old = q.get('shahid', [])
            seen = {letters(s['v'])[:40] for s in old}
            res = list(old)
            for s in new:
                k = letters(s['v'])[:40]
                if k in seen:
                    for o in res:  # أكمل اسم القائل أو البحر للموجود
                        if letters(o['v'])[:40] == k:
                            if o.get('n') in (None, '', 'غير منسوب') and s['n'] != 'غير منسوب': o['n'] = s['n']
                            if s.get('bahr') and not o.get('bahr'): o['bahr'] = s['bahr']
                    continue
                seen.add(k); res.append(s); added += 1
            res = res[:MAXSH]
            if res:
                q['shahid'] = res; withsh += 1
        stats[bid] = dict(nuqul=len(by_book[bid]), located=len(located), missed=miss, added=added, fixed=fixed, nuqul_with_shahid=withsh)
    for p, L in files.items():
        open(p, 'w', encoding='utf-8').write(json.dumps(L, ensure_ascii=False, indent=1) + '\n')
    for k, v in stats.items(): print(k, v)

if __name__ == '__main__':
    main()
