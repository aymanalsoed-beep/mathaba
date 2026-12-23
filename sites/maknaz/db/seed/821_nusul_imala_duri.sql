-- مولَّد بـ scripts/gen_usul.py من data/usul/821_nashr_imala_duri.json — لا يُحرَّر يدويًا
-- أصول النشر: ما انفرد الدوري عن الكسائي بإمالته، على الطيبة والنشر
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '38', 'وَاخْتَصَّ الدُّورِيُّ فِي رِوَايَتِهِ عَنِ الْكِسَائِيِّ بِإِمَالَةِ ... وَآذَانِهِمْ وَآذَانِنَا وَطُغْيَانِهِمْ حَيْثُ وَقَعَ وَبَارِئِكُمْ فِي الْمَوْضِعَيْنِ مِنَ الْبَقَرَةِ وَسَارِعُوا وَيُسَارِعُونَ، وَنُسَارِعُ حَيْثُ وَقَعَ وَالْجَوَارِ فِي الشُّورَى وَالرَّحْمَنِ وَكُوِّرَتْ', '821_nashr_imala_duri:duri');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '38', 'وَاخْتُلِفَ عَنْهُ فِي: الْبَارِئُ الْمُصَوِّرُ مِنْ سُورَةِ الْحَشْرِ فَرَوَى عَنْهُ إِمَالَتَهُ، وَأَجْرَاهُ مُجْرَى بَارِئِكُمْ جُمْهُورُ الْمَغَارِبَةِ ... وَرَوَاهُ عَنْهُ بِالْفَتْحِ خُصُوصًا أَبُو عُثْمَانَ الضَّرِيرُ', '821_nashr_imala_duri:bari');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 288, 'مَحْيَايَ مَعْ آذَانِنَا آذَانِهِمْ', 'جَوَارِ مَعْ بَارِئْكُمُ طُغْيَانِهِمْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 289, 'مِشْكَاةِ جَبَّارِينَ مَعْ أَنْصَارِيْ', 'وَبابِ سَارِعُوا وَخُلْفُ الْبَارِيْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- ما انفرد به الدوري عن الكسائي: طغيانهم وآذانهم وبارئكم ويسارعون والجوار: 28 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'ما انفرد به الدوري عن الكسائي: طغيانهم وآذانهم وبارئكم ويسارعون والجوار', 'يميل الدوري عن الكسائي وحده: «آذانهم» و«آذاننا» و«طغيانهم» و«بارئكم» و«سارعوا» و«يسارعون» و«نسارع» و«الجوار»، واختُلف عنه في «البارئ» في الحشر. والباقون بالفتح.', '{"fn": "imala", "args": {"keys": ["2:15:6", "2:19:12", "2:54:13", "2:54:20", "3:114:10", "3:133:1", "3:176:4", "5:41:6", "5:52:6", "5:62:4", "6:25:12", "6:110:12", "7:186:9", "10:11:17", "17:46:8", "18:11:3", "18:57:21", "21:90:11", "23:56:1", "23:61:2", "23:75:10", "41:5:9", "41:44:21", "42:32:3", "55:24:2", "59:24:4", "71:7:9", "81:16:1"]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ما انفرد به الدوري عن الكسائي: طغيانهم وآذانهم وبارئكم ويسارعون والجوار' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الدوري'), riwaya('الكسائي', 'الدوري'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ما انفرد به الدوري عن الكسائي: طغيانهم وآذانهم وبارئكم ويسارعون والجوار' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الدوري'), riwaya('الكسائي', 'الدوري'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:15:6', '2:15:6', 'طُغۡيٰ۪نِهِمۡ'),
  ('2:19:12', '2:19:12', 'ءَاذ۪انِهِم'),
  ('2:54:13', '2:54:13', 'ب۪ارِئِكُمۡ'),
  ('2:54:20', '2:54:20', 'ب۪ارِئِكُمۡ'),
  ('3:114:10', '3:114:10', 'وَيُسٰ۪رِعُونَ'),
  ('3:133:1', '3:133:1', 'وَس۪ارِعُوٓاْ'),
  ('3:176:4', '3:176:4', 'يُسٰ۪رِعُونَ'),
  ('5:41:6', '5:41:6', 'يُسٰ۪رِعُونَ'),
  ('5:52:6', '5:52:6', 'يُسٰ۪رِعُونَ'),
  ('5:62:4', '5:62:4', 'يُسٰ۪رِعُونَ'),
  ('6:25:12', '6:25:12', 'ءَاذ۪انِهِمۡ'),
  ('6:110:12', '6:110:12', 'طُغۡيٰ۪نِهِمۡ'),
  ('7:186:9', '7:186:9', 'طُغۡيٰ۪نِهِمۡ'),
  ('10:11:17', '10:11:17', 'طُغۡيٰ۪نِهِمۡ'),
  ('17:46:8', '17:46:8', 'ءَاذ۪انِهِمۡ'),
  ('18:11:3', '18:11:3', 'ءَاذ۪انِهِمۡ'),
  ('18:57:21', '18:57:21', 'ءَاذ۪انِهِمۡ'),
  ('21:90:11', '21:90:11', 'يُسٰ۪رِعُونَ'),
  ('23:56:1', '23:56:1', 'نُس۪ارِعُ'),
  ('23:61:2', '23:61:2', 'يُسٰ۪رِعُونَ'),
  ('23:75:10', '23:75:10', 'طُغۡيٰ۪نِهِمۡ'),
  ('41:5:9', '41:5:9', 'ءَاذ۪انِنَا'),
  ('41:44:21', '41:44:21', 'ءَاذ۪انِهِمۡ'),
  ('42:32:3', '42:32:3', 'ٱلۡجَو۪ارِ'),
  ('55:24:2', '55:24:2', 'ٱلۡجَو۪ارِ'),
  ('59:24:4', '59:24:4', 'ٱلۡب۪ارِئُ'),
  ('71:7:9', '71:7:9', 'ءَاذ۪انِهِمۡ'),
  ('81:16:1', '81:16:1', 'ٱلۡجَو۪ارِ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:bari'), '2'::text, '38'::text, NULL::text, ARRAY['59:24:4']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 288) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 289);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:duri'), '2'::text, '38'::text, NULL::text, NULL::text[], ARRAY['59:24:4']::text[]),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '821_nashr_imala_duri:bari'), '2'::text, '38'::text, NULL::text, ARRAY['59:24:4']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 288) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 289);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'ما انفرد به الدوري عن الكسائي: طغيانهم وآذانهم وبارئكم ويسارعون والجوار' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '821_nashr_imala_duri:%';
