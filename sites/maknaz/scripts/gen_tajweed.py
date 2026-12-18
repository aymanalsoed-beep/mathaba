#!/usr/bin/env python3
"""يولّد ملف seed لأحكام التجويد في رواية حفص من ملف JSON في data/tajweed/ ونص حفص الموسوم بالتجويد في مرقوم.
  scripts/gen_tajweed.py <قاعدة البيانات> <مجلد مرقوم> data/tajweed/060_hafs.json

كل حكم قاعدة في usul_rules تحت باب «التجويد» وفروعه، ونصها في "rule"، ومصدر مواضعها مجموعة البيانات (QUL)،
وتُنسب إلى رواية حفص (usul_rule_persons). ومواضعها كلمات (span من كلمة واحدة) في rule_occurrences:
كل كلمة فيها حرف موسوم بوسم الحكم <rule class=...> في نص حفص الموسوم. والكلمة قد تجمع أحكامًا.
لا أوجه للتجويد هنا (ليس خلافًا بين القراء)، فلا يُدخل في wujuh شيء. وكل السجلات «مسودة» حتى تُراجع."""
import csv, io, json, re, subprocess, sys, pathlib
from collections import defaultdict

root = pathlib.Path(__file__).resolve().parent.parent
db, marqum, spec_path = sys.argv[1:4]
spec = json.loads(pathlib.Path(spec_path).read_text(encoding='utf-8'))
q = lambda s: 'NULL' if s is None else "'" + str(s).replace("'", "''") + "'"
TAGGED = pathlib.Path(marqum) / 'data/mushaf-data/qul/text-word/qpc-hafs-tajweed-wbw.json'
PLAIN = pathlib.Path(marqum) / 'data/mushaf-data/qul/text-word/qpc-hafs-wbw.json'

# ——— أحكام لم توسم في نص QUL، تُولَّد من نص حفص (qpc-hafs) ———
# في ترميز المجمع: التنوين المظهر ً ٌ ٍ (064B-064D)، وتنوين الإخفاء والإدغام بصور أخرى (065E، 0657، 0656)
SUKUN, SHADDA = '\u06E1', '\u0651'
HALQ = set('ءأإؤئآهعحغخ')
MARKS = re.compile('[\u064B-\u065F\u0670\u06D6-\u06ED]')
TAIL = re.compile(r'[\u06D6-\u06ED\s]+$')            # علامات الوقف ونحوها في آخر الكلمة
base = lambda t: MARKS.sub('', t)


def following(words, i, j):
    """أول حرف بعد الموضع j من الكلمة i: في الكلمة نفسها أو في أول التالية من الآية نفسها، وإلا None."""
    k, t = words[i]
    rest = base(t[j + 1:])
    if rest: return rest[0]
    if i + 1 < len(words) and words[i + 1][0].split(':')[:2] == k.split(':')[:2]: return base(words[i + 1][1])[0]
    return None


def izhar_halqi(words):
    out = []
    for i, (k, t) in enumerate(words):
        t2 = TAIL.sub('', t)
        hit = any(t[j] == 'ن' and t[j + 1:j + 2] == SUKUN and following(words, i, j) in HALQ for j in range(len(t) - 1))
        if not hit and t2 and t2[-1] in '\u064B\u064C\u064D' and following(words, i, len(t) - 1) in HALQ: hit = True
        if not hit and len(t2) > 1 and t2[-1] == 'ا' and t2[-2] == '\u064B' and following(words, i, len(t) - 1) in HALQ: hit = True  # رَجُلًا
        if hit: out.append(k)
    return out


def izhar_shafawi(words):
    out = []
    for i, (k, t) in enumerate(words):
        for j in range(len(t) - 1):
            if t[j] == 'م' and t[j + 1] == SUKUN:
                f = following(words, i, j + 1)
                if f and f not in 'مبٱ': out.append(k); break
    return out


QAMAR = re.compile('^(?:[وفبكل][\u064E\u0650])?(?:ٱلۡ|لِلۡ)')
def laam_qamariyah(words):
    return [k for k, t in words if QAMAR.match(t)]


# لفظ الجلالة: لام مشددة مفتوحة ثم هاء بحركة في آخر الكلمة (أو «اللهمّ»)، وقبلها لام؛ فيخرج «اللهو» و«اللهب»
JALALA = re.compile('ل\u0651\u064E?ه(?:[\u064E\u064F\u0650]|\u064Fمَّ)$')
VOWEL = re.compile('[\u064E\u064F\u0650\u064B\u064C\u064D\u065E\u0657\u0656]')
KASR = set('\u0650\u064B\u064C\u064D\u065E\u0657\u0656')   # الكسر، والتنوين قبله يُكسر لالتقاء الساكنين
def jalala(words, tafkhim):
    """الحركة قبل لام الجلالة: في كلمتها (لِلَّهِ، بِٱللَّهِ، وَٱللَّهُ)، أو آخر حركة في الكلمة قبلها من الآية نفسها،
    وفي الابتداء بها فتح همزة الوصل."""
    out = []
    for i, (k, t) in enumerate(words):
        t2 = TAIL.sub('', t)
        m = JALALA.search(t2)
        if not m or not base(t2[:m.start()]).endswith('ل'): continue
        before = VOWEL.findall(t2[:m.start()])
        if before: v = before[-1]
        elif i > 0 and words[i - 1][0].split(':')[:2] == k.split(':')[:2]:
            pv = VOWEL.findall(TAIL.sub('', words[i - 1][1]))
            v = pv[-1] if pv else '\u064E'
        else: v = '\u064E'
        if (v not in KASR) == tafkhim: out.append(k)
    return out


# الراء: تُحكم في الوصل بحركتها، والساكنة بما قبلها؛ والراء في آخر الآية بالوقف عليها بالسكون.
FATH = set('\u064E\u064F\u064B\u064C\u065E\u0657')         # فتح وضم، وتنوينهما بصوره
KASRA = set('\u0650\u064D\u0656')
ISTILA = set('خصضغطقظ')
def letters(t):
    """[(الحرف، علاماته)...] بلا علامات الوقف."""
    out = []
    for ch in TAIL.sub('', t):
        if MARKS.match(ch) or ch == '\u0640':
            if out: out[-1][1] += ch
        elif not ch.isspace() and ch != '۞': out.append([ch, ''])
    return out


def raa(words):
    """لكل كلمة فيها راء: مجموعة أحكامها {'tafkhim', 'tarqiq', 'jawaz'}."""
    out = defaultdict(set)
    for i, (k, t) in enumerate(words):
        if 'ر' not in t: continue
        L = letters(t)
        last_in_ayah = i + 1 >= len(words) or words[i + 1][0].split(':')[:2] != k.split(':')[:2]
        for j, (ch, m) in enumerate(L):
            if ch != 'ر': continue
            if '\u06EA' in m or '\u06EA' in (L[j + 1][1] if j + 1 < len(L) else ''): out[k].add('tarqiq'); continue  # مجريها: إمالة
            final = j == len(L) - 1
            p = L[j - 1] if j else None
            if final and last_in_ayah:                                   # الوقف بالسكون
                if set(m) & KASRA and base(t).lstrip('وف') in ('يسر', 'نذر'):  # ياء محذوفة بعدها: الوجهان والترقيق أولى
                    out[k].add('jawaz'); continue
                pp = L[j - 2] if j > 1 else None
                if p and (set(p[1]) & KASRA or (p[0] == 'ي' and not set(p[1]) & FATH and not set(p[1]) & KASRA)): out[k].add('tarqiq')
                elif p and pp and SUKUN in p[1] and set(pp[1]) & KASRA:
                    out[k].add('jawaz' if p[0] in ISTILA else 'tarqiq')
                else: out[k].add('tafkhim')
                continue
            if set(m) & KASRA: out[k].add('tarqiq'); continue
            if set(m) & FATH: out[k].add('tafkhim'); continue
            # ساكنة
            if not p or p[0] == 'ٱ': out[k].add('tafkhim'); continue        # بعد همزة وصل: كسرها عارض
            if set(p[1]) & KASRA:
                n = L[j + 1] if j + 1 < len(L) else None
                if n and n[0] in ISTILA: out[k].add('jawaz' if set(n[1]) & KASRA else 'tafkhim')
                else: out[k].add('tarqiq')
            else: out[k].add('tafkhim')
    return out


GEN = {'izhar_halqi': izhar_halqi, 'izhar_shafawi': izhar_shafawi, 'laam_qamariyah': laam_qamariyah,
       'jalala_tafkhim': lambda w: jalala(w, True), 'jalala_tarqiq': lambda w: jalala(w, False),
       'raa_tafkhim': lambda w: [k for k, v in raa(w).items() if 'tafkhim' in v],
       'raa_tarqiq': lambda w: [k for k, v in raa(w).items() if 'tarqiq' in v],
       'raa_jawaz': lambda w: [k for k, v in raa(w).items() if 'jawaz' in v]}

out = subprocess.run(['psql', db, '-X', '-q', '-c', "COPY (SELECT key FROM maknaz.word_keys) TO STDOUT WITH CSV"],
                     check=True, capture_output=True, text=True).stdout
known = {r[0] for r in csv.reader(io.StringIO(out))}
tagged = json.loads(TAGGED.read_text(encoding='utf-8'))
occ = defaultdict(list)
for k, x in tagged.items():
    if k not in known: continue                      # أرقام الآي في نص QUL كلمات، وليست في word_keys
    # الوسم في نص QUL يأتي بلا تنصيص وبتنصيص مفرد أو مزدوج (class=x وclass='x')
    for c in sorted(set(re.findall(r'''class=['"]?([a-z_]+)''', x['text']))): occ[c].append(k)
plain = json.loads(PLAIN.read_text(encoding='utf-8'))
words = sorted(((k, x['text']) for k, x in plain.items() if k in known), key=lambda kt: tuple(map(int, kt[0].split(':'))))
for r in spec['rules']:
    if r.get('gen'): occ[r['gen']] = GEN[r['gen']](words)
classes = {r.get('cls') or r['gen'] for r in spec['rules']}
missing = set(occ) - classes
if missing: sys.exit(f'وسوم بلا قاعدة في {spec_path}: {missing}')
skey = lambda k: tuple(map(int, k.split(':')))

d = spec['dataset']
L = [f"-- مولَّد بـ scripts/gen_tajweed.py من {spec_path} — لا يُحرَّر يدويًا", f"-- {spec['title']}",
     "-- كل السجلات «مسودة» حتى تُراجع.", "SET search_path = maknaz, quran, public;", "",
     f"INSERT INTO sources (title, short_title, author, kind, url, notes) SELECT {q(d['title'])}, {q(d['short'])}, {q(d['author'])}, "
     f"{q(d['kind'])}, {q(d['url'])}, {q(d['notes'])} WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = {q(d['short'])});"]
for b in spec['abwab']:
    parent = f"(SELECT id FROM abwab WHERE name = {q(b['parent'])})" if b.get('parent') else 'NULL'
    L.append(f"INSERT INTO abwab (name, parent_id, sort_order) VALUES ({q(b['name'])}, {parent}, {b['sort']}) ON CONFLICT (name) DO NOTHING;")
L.append("")
g = spec['generator']
L.append(f"INSERT INTO sources (title, short_title, author, kind, url, notes) SELECT {q(g['title'])}, {q(g['short'])}, {q(g['author'])}, "
         f"{q(g['kind'])}, {q(g['url'])}, {q(g['notes'])} WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = {q(g['short'])});")
src = f"(SELECT id FROM sources WHERE short_title = {q(d['short'])})"
gsrc = f"(SELECT id FROM sources WHERE short_title = {q(g['short'])})"
qari, rawi = spec['riwaya']
total = 0
for r in spec['rules']:
    c = r.get('cls') or r['gen']
    keys = sorted(occ.get(c, []), key=skey)
    total += len(keys)
    cond = {'tajweed': c, 'color': r['color'], **({'gen': 'maknaz'} if r.get('gen') else {})}
    rid = f"(SELECT id FROM usul_rules WHERE title = {q(r['title'])})"
    L.append(f"-- {r['title']}: {len(keys)} كلمة")
    L.append(f"INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id) VALUES ((SELECT id FROM abwab WHERE name = {q(r['bab'])}), "
             f"{q(r['title'])}, {q(r['rule'])}, {q(json.dumps(cond, ensure_ascii=False))}, {gsrc if r.get('gen') else src});")
    L.append(f"INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id) VALUES ({rid}, person({q(rawi)}), riwaya({q(qari)}, {q(rawi)}));")
    L.append(f"WITH k AS (SELECT wk.surah_no, wk.slot FROM unnest({q('{' + ','.join(keys) + '}')}::text[]) u(key) JOIN word_keys wk USING (key)),\n"
             f"     s AS (INSERT INTO spans (surah_no, from_slot, to_slot) SELECT surah_no, slot, slot FROM k ON CONFLICT DO NOTHING)\n"
             f"SELECT 1;")
    L.append(f"INSERT INTO rule_occurrences (rule_id, span_id) SELECT {rid}, sp.id FROM unnest({q('{' + ','.join(keys) + '}')}::text[]) u(key) "
             f"JOIN word_keys wk USING (key) JOIN spans sp ON sp.surah_no = wk.surah_no AND sp.from_slot = wk.slot AND sp.to_slot = wk.slot;")
    L.append("")
(root / spec['out']).write_text('\n'.join(L) + '\n', encoding='utf-8')
for r in spec['rules']: print(f"{r['title']}: {len(occ.get(r.get('cls') or r['gen'], []))}")
print(f"{total} موضعًا → {spec['out']}")
