#!/usr/bin/env python3
"""يولّد ملف seed للفرش من ملف JSON في data/farsh/.
  scripts/gen_farsh.py data/farsh/002_baqarah_1.json
عبارات المصدر تُقرأ بحروفها من ملفات data/ (السطر المذكور، والعدّ من 1)، وتُقابل قبل ذلك بأداة التحقق في خزانة المعارف.
الموضع: "س:آ:ك" لكلمة، أو "س:آ:ك-س:آ:ك" لخلاف يمتد على أكثر من كلمة.
الوجه: "hafs": true نصه من مصحف حفص في مرقوم، و"hafs_text": true نصه كحفص مع أنه وجه آخر (كالإشمام)، و"text" نص مكتوب.
الوجه الواحد يُنسب من مصادر كثيرة: إن وُجد في الموضع وجه بالنص نفسه (وموافقة حفص نفسها) أُضيفت إليه النسبة ولم يُكرَّر.
الشاهد: "shahid": رقم بيت في الطيبة، أو قائمة [["الشاطبية", 108], ["الدرة", 10]].
النسبة: {"p": العَلَم} للقارئ، ومعه "qari" إذا كان راويًا، و"tariq" لطريق من طرق النشر، و"khulf" و"note"."""
import json, sys, pathlib
root = pathlib.Path(__file__).resolve().parent.parent
spec = json.loads(pathlib.Path(sys.argv[1]).read_text(encoding='utf-8'))
q = lambda s: 'NULL' if s is None else "'" + str(s).replace("'", "''") + "'"
src = lambda name: f"(SELECT id FROM sources WHERE short_title = {q(name)})"
tag = pathlib.Path(sys.argv[1]).stem

out = [f"-- مولَّد بـ scripts/gen_farsh.py من {sys.argv[1]} — لا يُحرَّر يدويًا", f"-- {spec['title']}",
       "-- كل السجلات «مسودة» حتى تُراجع.", "SET search_path = maknaz, quran, public;", ""]

for k, t in spec['texts'].items():
    text = (root / t['file']).read_text(encoding='utf-8').strip().split('\n')[t['line'] - 1]
    out.append(f"INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES "
               f"({src(t['source'])}, {q(t['volume'])}, {q(t['page'])}, {q(text)}, {q(tag + ':' + k)});")
out.append("")
for v in spec.get('verses', []):
    out.append(f"INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES "
               f"({src(v['source'])}, {v['no']}, {q(v['sadr'])}, {q(v['ajuz'])}, {q(json.dumps(v['rumuz'], ensure_ascii=False))}) "
               f"ON CONFLICT (source_id, verse_no) DO NOTHING;")
out.append("")

for item in spec['items']:
    t = spec['texts'][item['text']]
    st = f"(SELECT id FROM source_texts WHERE notes = {q(tag + ':' + item['text'])})"
    bab = f"(SELECT id FROM abwab WHERE name = {q(item['bab'])})" if item.get('bab') else 'NULL'
    for key in item['keys']:
        out.append(f"-- {key}")
        ks = key.split('-')
        sp = f"span({', '.join(q(k) for k in ks)})"
        for w in item['wujuh']:
            text = f"hafs_text({', '.join(q(k) for k in ks)})" if (w.get('hafs') or w.get('hafs_text')) else q(w['text'])
            hafs = 'true' if w.get('hafs') else 'false'
            sh = w.get('shahid')
            sh = [] if sh is None else [[w.get('shahid_source', 'الطيبة'), sh]] if isinstance(sh, int) else sh
            rows = []
            for a in w['who']:
                riwaya = f"riwaya({q(a['qari'])}, {q(a['p'])})" if a.get('qari') else 'NULL::int'
                tariq = (f"(SELECT id FROM turuq WHERE riwaya_id = {riwaya} AND parent_id IS NULL AND name = {q(a['tariq'])})"
                         if a.get('tariq') else 'NULL::int')
                rows.append(f"(person({q(a['p'])}), {riwaya}, {tariq}, {'true' if a.get('khulf') else 'false'}, {q(a.get('note') or w.get('note'))}::text)")
            # نصّان متطابقان لوجهين في البند نفسه (كالإتمام والاختلاس): يُميَّزان بالوصف
            same = sum(1 for x in item['wujuh'] if not x.get('hafs') and x.get('text') == w.get('text')) > 1
            by_desc = f" AND description = {q(w['desc'])}" if same and not w.get('hafs') else ''
            out.append(
                f"WITH f AS (SELECT id FROM wujuh WHERE span_id = {sp} AND text = {text} AND is_hafs = {hafs}{by_desc} ORDER BY id LIMIT 1),\n"
                f"     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT "
                f"{sp}, {text}, {q(item['kind'])}, {bab}, {hafs}, {q(w['desc'])} WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),\n"
                f"     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),\n"
                f"     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)\n"
                f"       SELECT w.id, v.p, v.r, v.t, {q(w.get('grade', 'mutawatir'))}, v.k, {src(t['source'])}, {st}, {q(t['volume'])}, {q(t['page'])}, v.n\n"
                f"       FROM w CROSS JOIN (VALUES\n         " + ",\n         ".join(rows) + f"\n       ) v(p, r, t, k, n))\n"
                + (f"INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON "
                   + " OR ".join(f"(mv.source_id = {src(a)} AND mv.verse_no = {n})" for a, n in sh) + ";"
                   if sh else "SELECT 1 FROM w;"))
        out.append("")
out.append(f"UPDATE source_texts SET notes = NULL WHERE notes LIKE {q(tag + ':%')};")
(root / spec['out']).write_text('\n'.join(out) + '\n', encoding='utf-8')
print(spec['out'])
