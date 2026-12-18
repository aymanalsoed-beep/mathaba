"""يكمل مسائل «البرهان في توجيه متشابه القرآن» للكرماني التي لم تدخل content/mutashabih بعد.

يقرأ نص الكتاب من content/library/karmani/1.json (منزّلًا بـ scripts/fetch_books.py)، ويقسمه على مسائله
المرقمة («١٣٦ - قوله ...»)، ويضيف كل مسألة ناقصة (معتمدة بطلب صاحب المستودع): مواضعها من الآيات المقتبسة بين ﴿﴾
(في السورة المسماة قبلها، أو في سورة المسألة)، ونقلها من الكرماني بلفظه، وخلاصة من summaries_karmani.json
إن وُجدت. المسائل التي يحيل فيها الكرماني على ما سبق تُعلَّم بذلك.

الاستعمال (من جذر مثابة): python3 -I sites/afnan/scripts/mutashabih/fill_karmani.py
"""
import glob, json, re, sys, importlib.util
from pathlib import Path

AF = Path(__file__).resolve().parents[2]
ROOT = AF.parents[1]
spec = importlib.util.spec_from_file_location('kul', ROOT / 'scripts/mutashabih/kulliyyat.py')
kul = importlib.util.module_from_spec(spec); spec.loader.exec_module(kul)
skel, surah_no = kul.skel, kul.surah_no
DIG = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
HARAKAT = re.compile(r'[\u064b-\u0652\u0670]')
plain = lambda x: HARAKAT.sub('', x).strip()


def karmani_items():
    """{رقم المسألة: {p الصفحة، s السورة، t النص}} بترتيب الكتاب."""
    P = json.loads((AF / 'content/library/karmani/1.json').read_text(encoding='utf-8'))
    items, cur, sur = {}, 0, 0
    for pg in P:
        for line in pg['t'].split('\n'):
            h = re.match(r'^##\s*(.*)', line)
            if h:
                sur = surah_no(plain(h.group(1)).replace('سورة', '').strip()) or sur
                continue
            m = re.match(r'^\s*([٠-٩]{1,3})\s*-\s*(.*)', line)
            if m:
                n = int(m.group(1).translate(DIG))
                if n > cur and n - cur < 5:
                    cur = n
                    items[n] = {'n': n, 'p': pg['p'], 's': sur, 't': m.group(2).strip()}
                    continue
            if cur and line.strip():
                items[cur]['t'] += '\n' + line.strip()
    return items


def anchors_of(it, mt):
    out, prev = [], None
    for q in re.finditer(r'﴿([^﴾]+)﴾', it['t']):
        before = it['t'][max(0, q.start() - 45):q.start()]
        hint = None
        names = re.findall(r'فِي\s+(?:سُورَة\s+)?(\S+(?:\s\S+)?)\s*$', before)
        if 'هَذِه السُّورَة' in before[-25:]:
            hint = it['s']
        elif names:
            hint = surah_no(plain(names[0])) or surah_no(plain(names[0]).split()[0])
        k = skel(q.group(1))
        if len(k) < 4:
            continue
        cands = [key for key, a in mt.flat.items() if k in a]
        pick = [c for c in cands if c[0] == (hint or it['s'])] or (cands if len(cands) == 1 else [])
        if hint and not [c for c in cands if c[0] == hint]:
            pick = []
        if len(pick) > 3:  # لفظ قصير متكرر في السورة: لا نجزم بموضعه
            continue
        for s, a in pick:
            if not any((x['s'], x['a']) == (s, a) for x in out):
                out.append({'s': s, 'a': a, 'role': 'member', 'note': plain(q.group(1))})
    return out


def cut(t, n=260):
    t = plain(re.sub(r'\n?##.*', '', t)).replace('\n', ' ')
    if len(t) <= n:
        return t
    return t[:n].rsplit(' ', 1)[0] + ' …'


def main():
    mt = kul.Matcher(kul.load_quran())
    items = karmani_items()
    files = sorted(glob.glob(str(AF / 'content/mutashabih/*.json')))
    data = {f: json.loads(Path(f).read_text(encoding='utf-8')) for f in files}
    have = {e['source_no'] for d in data.values() for e in d}
    sums_p = AF / 'scripts/mutashabih/summaries_karmani.json'
    sums = json.loads(sums_p.read_text(encoding='utf-8')) if sums_p.exists() else {}
    manual = json.loads((AF / 'scripts/mutashabih/anchors_karmani.json').read_text(encoding='utf-8'))
    added, skipped = [], []
    for n, it in sorted(items.items()):
        if n in have:
            continue
        an = anchors_of(it, mt) or [{'s': s, 'a': a, 'role': 'member', 'note': q} for s, a, q in manual.get(str(n), [])]
        if not an:
            skipped.append(n)
            continue
        quotes = []
        for x in an:
            if x['note'] not in quotes:
                quotes.append(x['note'])
        sab = bool(re.search(r'سبق|ذكر فِي مَوْضِعه|تقدم', it['t'][:300]))
        e = {
            'id': f'mut-{n}', 'kind': 'mutashabih',
            'title': ' و'.join(f'﴿{q}﴾' for q in quotes[:3]),
            'status': 'reviewed', 'diff_kind': [],
            'summary': sums.get(str(n)) or ('أحال الكرماني فيه على ما سبق من نظائره.' if sab else ''),
            'anchors': an,
            'evidence': [{'book': 'karmani', 'loc': f"ص{it['p']}", 'text': cut(it['t']), 'verified': True}],
            'source_no': n,
        }
        # الملف الذي يقع رقم المسألة في مداه
        f = next((f for f in files if data[f] and data[f][0]['source_no'] <= n <= data[f][-1]['source_no']), None)
        if not f:
            f = min(files, key=lambda f: min(abs(n - data[f][0]['source_no']), abs(n - data[f][-1]['source_no'])))
        data[f].append(e)
        added.append(n)
    for f, d in data.items():
        d.sort(key=lambda e: e['source_no'])
        Path(f).write_text(json.dumps(d, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
    print(f'أُضيفت {len(added)} مسألة، ولم تُحدَّد مواضع {len(skipped)}: {skipped}')


if __name__ == '__main__':
    main()
