#!/usr/bin/env python3
"""يولّد ملف seed لأثر القراءات في الوقف والابتداء من ملف JSON في data/waqf/.
  scripts/gen_waqf.py data/waqf/700_baqarah.json
عبارات المصدر تُقرأ بحروفها من ملفات data/ (السطر المذكور، والعدّ من 1)، وتُقابل قبل ذلك بأداة التحقق في خزانة المعارف.

"sources": مصادر جديدة تُضاف إن لم تكن (بالعنوان المختصر).
"points": لكل موضع "at" = معرّف الكلمة الموقوف عليها (س:آ:ك)، و"j" أحكامه:
  "grade" الدرجة (kamil tam kafi hasan salih jaiz mafhum waqf naqis qabih la_waqf lazim mamnu wasl_awla waqf_awla muanaqa)
  و"alt" درجة أخرى يذكرها المصدر معها («ك أو ت»)، و"text" مفتاح عبارة المصدر في "texts"،
  و"cond" شرط الحكم مختصرًا، و"note"، و"wujuh" الأوجه التي يتوقف عليها:
    {"key": "س:آ:ك"} وجه حفص في الموضع، أو {"key": ..., "text": "نص الوجه"} وجه آخر، و"to" لموضع يمتد.
  الأوجه يجب أن تكون مُدخلة في الفرش أو الأصول (الحكم لا يُنشئ وجهًا)."""
import json, sys, pathlib
root = pathlib.Path(__file__).resolve().parent.parent
spec = json.loads(pathlib.Path(sys.argv[1]).read_text(encoding='utf-8'))
q = lambda s: 'NULL' if s is None else "'" + str(s).replace("'", "''") + "'"
src = lambda name: f"(SELECT id FROM sources WHERE short_title = {q(name)})"
tag = pathlib.Path(sys.argv[1]).stem
GRADES = {'kamil', 'tam', 'kafi', 'hasan', 'salih', 'jaiz', 'mafhum', 'waqf', 'naqis', 'qabih', 'la_waqf',
          'lazim', 'mamnu', 'wasl_awla', 'waqf_awla', 'muanaqa'}

out = [f"-- مولَّد بـ scripts/gen_waqf.py من {sys.argv[1]} — لا يُحرَّر يدويًا", f"-- {spec['title']}",
       "-- كل السجلات «مسودة» حتى تُراجع.", "SET search_path = maknaz, quran, public;", ""]

for s in spec.get('sources', []):
    out.append("INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, edition, muhaqqiq, publisher, khizana_book_id) "
               f"VALUES ({q(s['title'])}, {q(s['short'])}, {q(s['author'])}, {s.get('death') or 'NULL'}, {q(s.get('kind', 'kitab'))}, "
               f"{q(s.get('science', 'waqf'))}, {q(s.get('edition'))}, {q(s.get('muhaqqiq'))}, {q(s.get('publisher'))}, {q(s.get('khizana'))}) "
               "ON CONFLICT (short_title) WHERE short_title IS NOT NULL DO NOTHING;")
out.append("")
for k, t in spec['texts'].items():
    text = (root / t['file']).read_text(encoding='utf-8').strip().split('\n')[t['line'] - 1]
    out.append(f"INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES "
               f"({src(t['source'])}, {q(t.get('volume'))}, {q(t['page'])}, {q(text)}, {q(tag + ':' + k)});")
out.append("")

for p in spec['points']:
    out.append(f"-- {p['at']}")
    for j in p['j']:
        assert j['grade'] in GRADES and j.get('alt', 'tam') in GRADES, j
        t = spec['texts'][j['text']]
        st = f"(SELECT id FROM source_texts WHERE notes = {q(tag + ':' + j['text'])})"
        ws = [f"wajh_at({q(w['key'])}, {q(w.get('to'))}, {q(w.get('text'))})" for w in j.get('wujuh', [])]
        out.append(
            f"WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)\n"
            f"  VALUES (waqf_point({q(p['at'])}), {q(j['grade'])}, {q(j.get('alt'))}, {q(j.get('cond'))}, {src(t['source'])}, {st}, "
            f"{q(t.get('volume'))}, {q(t['page'])}, {q(j.get('note'))}) RETURNING id)\n"
            + (f"INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES {', '.join(f'({w})' for w in ws)}) v(w);"
               if ws else "SELECT 1 FROM j;"))
    out.append("")
out.append(f"UPDATE source_texts SET notes = NULL WHERE notes LIKE {q(tag + ':%')};")
(root / spec['out']).write_text('\n'.join(out) + '\n', encoding='utf-8')
print(spec['out'])
