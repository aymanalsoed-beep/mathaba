#!/usr/bin/env python3
"""يولّد ملف seed لمتن وشروحه من ملف JSON في data/mutun/.
  scripts/gen_mutun.py data/mutun/900_tuhfa.json   →  db/seed/900_mutun_tuhfa.sql

الملف: "matn" (المصدر)، و"shuruh" (شروحه وحواشيه، ولكل واحد key)، و"sections" (أبواب المتن ومداها)،
و"verses" (الأبيات صفحةً صفحة: "الصدر ... العجز" بحروفها)، و"segments" (كلام الشارح بحروفه على أبيات
from..to، و"parent" رقم مقطع في هذا الملف إن كان حاشية على مقطع، و"lafz" اللفظ المشروح)،
و"shawahid" (البيت شاهد لقاعدة في usul_rules بعنوانها؛ إن لم توجد القاعدة بعدُ لم يُدرج شيء).
البيت يُدرج بـ ON CONFLICT DO UPDATE لا يمس ما أدخله الفرش (النص والرموز)، ويضيف الباب والصفحة.
لذلك تُرقَّم ملفات المتون 9xx لتأتي بعد ملفات الفرش والأصول."""
import json, sys, pathlib
p = pathlib.Path(sys.argv[1]).resolve()
spec = json.loads(p.read_text(encoding='utf-8'))
root = p.resolve().parent.parent.parent
q = lambda s: 'NULL' if s is None else "'" + str(s).replace("'", "''") + "'"
m = spec['matn']
M = f"(SELECT id FROM sources WHERE short_title = {q(m['short_title'])})"
tag = p.stem

out = [f"-- مولَّد بـ scripts/gen_mutun.py من {p.relative_to(root)} — لا يُحرَّر يدويًا", f"-- {spec['title']}",
       "-- كل السجلات «مسودة» حتى تُراجع.", "SET search_path = maknaz, quran, public;", ""]

def source(s, kind, parent=None):
    out.append(
        "INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, parent_source_id, is_jami, khizana_book_id, notes) "
        f"SELECT {q(s['title'])}, {q(s['short_title'])}, {q(s.get('author'))}, {s.get('author_death_hijri') or 'NULL'}, {q(kind)}, "
        f"{q(s.get('science', m.get('science')))}, {parent or 'NULL'}, {'true' if s.get('is_jami') else 'false'}, "
        f"{q(s.get('khizana_book_id'))}, {q(s.get('notes'))} "
        f"WHERE NOT EXISTS (SELECT 1 FROM sources WHERE short_title = {q(s['short_title'])});")
    out.append(f"UPDATE sources SET science = {q(s.get('science', m.get('science')))}"
               + (f", parent_source_id = {parent}" if parent else "")
               + f" WHERE short_title = {q(s['short_title'])} AND science IS NULL;")

source(m, 'matn')
S = {}
for s in spec.get('shuruh', []):
    parent = S[s['parent']] if s.get('parent') else M
    source(s, s.get('kind', 'sharh'), parent)
    S[s['key']] = f"(SELECT id FROM sources WHERE short_title = {q(s['short_title'])})"
out.append("")

# عبارة كل صفحة بحروفها: أبيات المتن ثم كلام الشارح
pages = {}
for blk in spec['verses']:
    pages.setdefault((M, blk['page']), []).extend(blk['lines'])
for seg in spec.get('segments', []):
    pages.setdefault((S[seg['sharh']], seg['page']), []).append(seg['text'])
for (src, pg), lines in pages.items():
    out.append(f"INSERT INTO source_texts (source_id, page, text, notes) VALUES ({src}, {q(pg)}, {q(chr(10).join(lines))}, {q(f'{tag}:{pg}')});")
st = lambda src, pg: f"(SELECT id FROM source_texts WHERE source_id = {src} AND notes = {q(f'{tag}:{pg}')})"
out.append("")

for i, s in enumerate(spec['sections'], 1):
    out.append(f"INSERT INTO matn_sections (source_id, sort_order, title, verse_from, verse_to, bab_id) VALUES "
               f"({M}, {i}, {q(s['title'])}, {s['from']}, {s['to']}, "
               + (f"(SELECT id FROM abwab WHERE name = {q(s['bab'])})" if s.get('bab') else 'NULL') + ");")
out.append("")

sec = lambda n: next(i for i, s in enumerate(spec['sections'], 1) if s['from'] <= n <= s['to'])
n = 0
for blk in spec['verses']:
    for line in blk['lines']:
        n += 1
        sadr, ajuz = [x.strip() for x in line.split('...')]
        out.append(
            f"INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, section_id, source_text_id) VALUES "
            f"({M}, {n}, {q(sadr)}, {q(ajuz)}, (SELECT id FROM matn_sections WHERE source_id = {M} AND sort_order = {sec(n)}), "
            f"{st(M, blk['page'])}) ON CONFLICT (source_id, verse_no) DO UPDATE SET "
            "section_id = EXCLUDED.section_id, source_text_id = COALESCE(matn_verses.source_text_id, EXCLUDED.source_text_id);")
out.append("")

for i, seg in enumerate(spec.get('segments', []), 1):
    parent = (f"(SELECT id FROM sharh_segments WHERE notes = {q(f'{tag}#{seg['parent']}')})" if seg.get('parent') else 'NULL')
    out.append(
        "INSERT INTO sharh_segments (source_id, matn_source_id, verse_from, verse_to, lafz, parent_segment_id, sort_order, text, source_text_id, page, notes) VALUES "
        f"({S[seg['sharh']]}, {M}, {seg['from']}, {seg['to']}, {q(seg.get('lafz'))}, {parent}, {i}, {q(seg['text'])}, "
        f"{st(S[seg['sharh']], seg['page'])}, {q(seg['page'])}, {q(f'{tag}#{i}')});")
out.append("")

for sh in spec.get('shawahid', []):
    out.append(
        f"INSERT INTO shawahid (matn_verse_id, usul_rule_id) SELECT mv.id, r.id FROM matn_verses mv "
        f"JOIN usul_rules r ON r.title = {q(sh['rule'])} WHERE mv.source_id = {M} AND mv.verse_no IN ({', '.join(map(str, sh['verses']))});")

dest = root / 'db' / 'seed' / f"{tag.split('_')[0]}_mutun_{'_'.join(tag.split('_')[1:])}.sql"
dest.write_text('\n'.join(out) + '\n', encoding='utf-8')
print(dest.relative_to(root), n, 'بيتًا')
