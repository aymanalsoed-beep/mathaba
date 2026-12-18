"""يربط مسائل المتشابه في content/mutashabih بأجوبة كتب التوجيه: «ملاك التأويل» لابن الزبير (malak)،
و«درة التنزيل» للإسكافي (durra).

يقسم الكتاب (content/library/malak/) على مسائله («## الآية ...»)، ويجمع الآيات المحال عليها في سؤال
كل مسألة («(الأنبياء: ٩٢ - ٩٣)»). وكل مسألة من مسائل أفنان ليس فيها نقل من الملاك، تشترك في آيتين
من مواضعها (أو في آيتها الوحيدة) مع سؤال مسألة منه، يضاف إليها نقل قصير بلفظه من أول جوابه.

الاستعمال (من جذر مثابة): python3 -I sites/afnan/scripts/mutashabih/link_malak.py [malak|durra]
"""
import glob, json, re, importlib.util
from pathlib import Path

AF = Path(__file__).resolve().parents[2]
ROOT = AF.parents[1]
spec = importlib.util.spec_from_file_location('kul', ROOT / 'scripts/mutashabih/kulliyyat.py')
kul = importlib.util.module_from_spec(spec); spec.loader.exec_module(kul)
DIG = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
REF = re.compile(r'\(\s*([^():]{2,20}?)\s*:\s*([٠-٩]+)(?:\s*[-–]\s*([٠-٩]+))?\s*\)')
ANSWER = re.compile(r'(?:والجواب|فالجواب|الجواب)(?:\s+عن\s+\S+(?:\s+\S+)?)?\s*[:،]?\s*(?:والله أعلم\s*)?[:،]?\s*((?:أن|إن|أنه|إنه)\s[^.؟]{25,400})')


QUOTE = re.compile(r'[(﴿"«]([^()﴿﴾"«»]{8,200})[)﴾"»]')
START = {'malak': re.compile(r'^(?:##\s*)?(?:الآية\s|قوله\s)'),
         'durra': re.compile(r'^\[[٠-٩]+\]')}  # الدرة: مسائل مرقمة «[١] [الآية الأولى]»


def sections(mt, book='malak'):
    """مسائل الكتاب: تبدأ كل مسألة بـ«الآية ...» أو «قوله ...» (عنوانًا أو سطرًا)، وسورتها من «## سورة ...»."""
    out, cur, sur = [], None, 0
    for vol in sorted((AF / 'content/library' / book).glob('[0-9]*.json'), key=lambda p: int(p.stem)):
        for pg in json.loads(vol.read_text(encoding='utf-8')):
            for line in pg['t'].split('\n'):
                h = re.match(r'^##\s*سورة\s+(.*)', line)
                if h:
                    sur = kul.surah_no(h.group(1).strip(' :')) or {'أم القرآن': 1, 'المؤمن': 40}.get(h.group(1).strip(' :'), sur)
                    cur = None
                    continue
                if sur and START[book].match(line):
                    cur = {'v': int(vol.stem), 'p': pg['p'], 's': sur, 'parts': []}
                    out.append(cur)
                if cur:
                    cur['parts'].append((pg['p'], line))
    for s in out:
        text = '\n'.join(l for _, l in s['parts'])
        q_end = min([i for i in (text.find('للسائل'), text.find('فأقول'), text.find('والجواب'), text.find('فالجواب')) if i > 0] or [600])
        head = text[:q_end + 200]
        ayat = set()
        for m in REF.finditer(head):
            sn = kul.surah_no(m.group(1))
            if sn:
                a, b = int(m.group(2).translate(DIG)), int((m.group(3) or m.group(2)).translate(DIG))
                ayat.update((sn, x) for x in range(a, min(b, a + 6) + 1))
        for m in QUOTE.finditer(head):
            k = kul.skel(m.group(1))
            if len(k) < 12:
                continue
            c = [key for key, a in mt.flat.items() if k in a]
            if 0 < len(c) <= 4:
                ayat.update(c)
        s['ayat'], s['text'] = ayat, text
    return [s for s in out if s['ayat']]


def quote(s):
    m = ANSWER.search(s['text'])
    if m:
        raw = m.group(1)
    else:  # بلا «الجواب»: أول فقرة فيها تعليل، وإلا أول فقرة بعد السؤال
        paras = [l for l in s['text'].split('\n')[1:] if len(l) > 40]
        if not paras:
            return None
        why = [l for l in paras if re.search(r'لأن|والأصل|والمعنى|والفرق|فالفائدة', l) and not l.lstrip().startswith(('(', 'وقال', 'فأول'))]
        raw = why[0] if why else paras[0]
    t = re.sub(r'\s+', ' ', raw).strip()
    t = re.split(r'(?<=[^\d])[.؟]', t)[0]
    if len(t) > 240:
        t = t[:240].rsplit(' ', 1)[0] + ' …'
    # الصفحة التي يقع فيها الجواب
    pos, page = s['text'].find(raw[:30]), s['p']
    acc = 0
    for p, l in s['parts']:
        if acc > pos:
            break
        page, acc = p, acc + len(l) + 1
    return {'book': BOOK, 'loc': f"ج{s['v']}/ص{page}", 'text': t, 'verified': True}


def link_by_window(mt, book, d):
    """للدرة (مسائلها بلا علامة ثابتة): تُطلب في النص كله أقرب موضع تُقتبس فيه آيات المسألة متقاربةً
    (في نحو ٣٠٠٠ حرف)، ويُنقل أول تعليل بعده."""
    if not hasattr(link_by_window, 'idx'):
        paras, hits = [], {}
        for vol in sorted((AF / 'content/library' / book).glob('[0-9]*.json'), key=lambda p: int(p.stem)):
            started = False
            for pg in json.loads(vol.read_text(encoding='utf-8')):
                for line in pg['t'].split('\n'):
                    if line.startswith('## سورة'):
                        started = True
                    if not started or not line.strip():
                        continue
                    i = len(paras)
                    paras.append((int(vol.stem), pg['p'], line))
                    for m in QUOTE.finditer(line):
                        k = kul.skel(m.group(1))
                        if len(k) < 10:
                            continue
                        c = [key for key, a in mt.flat.items() if k in a]
                        if 0 < len(c) <= 3:
                            for key in c:
                                hits.setdefault(key, []).append(i)
        link_by_window.idx = (paras, hits)
    paras, hits = link_by_window.idx
    n = 0
    for e in d:
        if any(v['book'] == book for v in e['evidence']):
            continue
        A = [(x['s'], x['a']) for x in e['anchors']]
        need = min(2, len(set(A)))
        best = None
        for key in A:
            for i in hits.get(key, []):
                near = {k for k in set(A) if any(abs(j - i) <= 12 for j in hits.get(k, []))}
                if len(near) >= need and (best is None or i < best):
                    best = i
                    break
        if best is None:
            continue
        for k, (v, p, line) in enumerate(paras[best + 1:best + 25], best + 1):
            inq = sum(len(x) for x in re.findall(r'\([^()]*\)', line))
            if len(line) > 40 and inq < 0.4 * len(line) and re.search(r'لأن|والأصل|والجواب|فالجواب|والفرق|والمعنى', line) \
                    and not line.lstrip().startswith(('(', 'وقال', 'والثاني', 'والأول', 'والثالث')):
                # السطر قد ينقطع بانقطاع الصفحة: يوصل بما بعده قبل القطع على آخر الجملة
                t = re.sub(r'\s+', ' ', ' '.join(x[2] for x in paras[k:k + 3])).strip()
                m = re.search(r'(?:والجواب|فالجواب)[^:،]{0,12}[:،]?\s*(.*)', t)
                t = (m.group(1) if m and len(m.group(1)) > 30 else t)
                t = re.split(r'(?<=[^\d])[.؟]', t)[0]
                if len(t) < 50:
                    continue
                if len(t) > 240:
                    t = t[:240].rsplit(' ', 1)[0] + ' …'
                e['evidence'].append({'book': book, 'loc': f'ج{v}/ص{p}', 'text': t, 'verified': True})
                n += 1
                break
    return n


def main():
    mt = kul.Matcher(kul.load_quran())
    S = sections(mt, BOOK) if BOOK != 'durra' else []
    n_add = 0
    for f in sorted(glob.glob(str(AF / 'content/mutashabih/*.json'))):
        d = json.loads(Path(f).read_text(encoding='utf-8'))
        if BOOK == 'durra':
            n_add += link_by_window(mt, BOOK, d)
            Path(f).write_text(json.dumps(d, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
            continue
        for e in d:
            if any(v['book'] == BOOK for v in e['evidence']):
                continue
            A = {(x['s'], x['a']) for x in e['anchors']}
            need = min(2, len(A))
            best = max(S, key=lambda s: len(A & s['ayat']))
            if len(A & best['ayat']) < need:
                continue
            q = quote(best)
            if q:
                e['evidence'].append(q)
                n_add += 1
        Path(f).write_text(json.dumps(d, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
    print(f'مسائل {BOOK}: {len(S)}؛ أضيف نقله إلى {n_add} مسألة')


if __name__ == '__main__':
    import sys
    BOOK = sys.argv[1] if len(sys.argv) > 1 else 'malak'
    main()
