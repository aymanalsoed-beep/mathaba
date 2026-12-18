-- مولَّد بـ scripts/gen_usul.py من data/usul/806_nashr_hamzatan_kalima.json — لا يُحرَّر يدويًا
-- أصول النشر (٧): الهمزتان من كلمة، على الطيبة والنشر
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '363', 'فَسَهَّلَهَا بَيْنَ الْهَمْزَةِ وَالْأَلِفِ ابْنُ كَثِيرٍ وَأَبُو عَمْرٍو وَأَبُو جَعْفَرٍ، وَقَالُونُ، وَرُوَيْسٌ، وَالْأَصْبَهَانِيُّ، عَنْ وَرْشٍ، وَاخْتُلِفَ عَنِ الْأَزْرَقِ عَنْهُ، وَعَنْ هِشَامٍ', '806_nashr_hamzatan_kalima:fath');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '363', 'أَمَّا الْأَزْرَقُ فَأَبْدَلَهَا عَنْهُ أَلِفًا خَالِصَةً صَاحِبُ " التَّيْسِيرِ "', '806_nashr_hamzatan_kalima:azraq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '364', 'وَفَصَلَ بَيْنَ الْهَمْزَتَيْنِ بِأَلِفٍ أَبُو عَمْرٍو وَأَبُو جَعْفَرٍ، وَقَالُونُ، وَاخْتُلِفَ، عَنْ هِشَامٍ، فَرَوَى عَنْهُ الْحُلْوَانِيُّ مِنْ جَمِيعِ طُرُقِهِ الْفَصْلَ كَذَلِكَ. وَرَوَى الدَّاجُونِيُّ عَنْ أَصْحَابِهِ عَنْهُ بِغَيْرِ فَصْلٍ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ مِمَّنْ حَقَّقَ الثَّانِيَةَ أَوْ سَهَّلَهَا', '806_nashr_hamzatan_kalima:fasl');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '370', 'فَسَهَّلَهَا بَيْنَ بَيْنَ - أَيْ بَيْنَ الْهَمْزَةِ وَالْيَاءِ - نَافِعٌ، ٥٥ وَابْنُ كَثِيرٍ وَأَبُو عَمْرٍو وَأَبُو جَعْفَرٍ، وَرُوَيْسٌ، وَحَقَّقَهَا الْكُوفِيُّونَ، وَابْنُ عَامِرٍ وَرَوْحٌ، وَاخْتُلِفَ عَنْ رُوَيْسٍ فِي حَرْفِ الْأَنْعَامِ، وَعَنْ هِشَامٍ فِي حَرْفِ فُصِّلَتْ', '806_nashr_hamzatan_kalima:kasr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '370', 'وَحَقَّقَهَا الْكُوفِيُّونَ، وَابْنُ عَامِرٍ وَرَوْحٌ', '806_nashr_hamzatan_kalima:tahqiq_k');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '370', 'أَمَّا حَرْفُ الْأَنْعَامِ وَهُوَ (أَيِنَّكُمْ لَتَشْهَدُونِ) فَرَوَى أَبُو الطَّيِّبِ، عَنْ رُوَيْسٍ تَحْقِيقَهُ خِلَافًا لِأَصْلِهِ، وَنَصَّ أَبُو الْعَلَاءِ فِي غَايَتِهِ عَلَى التَّخْيِيرِ فِيهِ لَهُ بَيْنَ التَّسْهِيلِ وَالتَّحْقِيقِ', '806_nashr_hamzatan_kalima:ruways');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '370', 'وَأَمَّا حَرْفُ فُصِّلَتْ وَهُوَ (أَيِنَّكُمْ لَتَكْفُرُونَ) فَجُمْهُورُ الْمَغَارِبَةِ عَنْ هِشَامٍ عَلَى التَّسْهِيلِ خِلَافًا لِأَصْلِهِ', '806_nashr_hamzatan_kalima:fuss');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '370', 'وَجُمْهُورُ الْعِرَاقِيِّينَ عَنْهُ عَلَى التَّحْقِيقِ', '806_nashr_hamzatan_kalima:fuss_i');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '370', 'وَفَصَلَ بَيْنَ الْهَمْزَتَيْنِ بِأَلِفٍ فِي جَمِيعِ الْبَابِ أَبُو عَمْرٍو وَأَبُو جَعْفَرٍ وَقَالُونُ، وَاخْتُلِفَ عَنْ هِشَامٍ', '806_nashr_hamzatan_kalima:fasl_k');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '374', 'فَسَهَّلَ الْهَمْزَةَ الثَّانِيَةَ فِيهَا نَافِعٌ وَابْنُ كَثِيرٍ وَأَبُو عَمْرٍو وَأَبُو جَعْفَرٍ، وَرُوَيْسٌ، وَحَقَّقَهَا الْبَاقُونَ، وَفَصَلَ بَيْنَهُمَا بِأَلِفٍ أَبُو جَعْفَرٍ، وَاخْتُلِفَ عَنْ أَبِي عَمْرٍو وَقَالُونَ وَهِشَامٍ', '806_nashr_hamzatan_kalima:damm');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '378', 'فَحَقَّقَ الْهَمْزَتَيْنِ جَمِيعًا فِي الْخَمْسَةِ ابْنُ عَامِرٍ وَعَاصِمٌ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَرَوْحٌ. وَسَهَّلَ الثَّانِيَةَ فِيهَا الْبَاقُونَ، وَهُمْ: نَافِعٌ وَأَبُو عَمْرٍو وَابْنُ كَثِيرٍ وَأَبُو جَعْفَرٍ وَرُوَيْسٌ', '806_nashr_hamzatan_kalima:aimma');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '379', 'وَذَهَبَ آخَرُونَ مِنْهُمْ إِلَى أَنَّهَا تُجْعَلُ يَاءً خَالِصَةً', '806_nashr_hamzatan_kalima:aimma_y');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '380', 'فَقَرَأَ أَبُو جَعْفَرٍ بِإِدْخَالِ الْأَلِفِ بَيْنَهُمَا عَلَى أَصْلِهِ فِي بَابِ الْهَمْزَتَيْنِ مِنْ كَلِمَةٍ، هَذَا مَعَ تَسْهِيلِهِ الثَّانِيَةَ، وَافَقَهُ وَرْشٌ مِنْ طَرِيقِ الْأَصْبَهَانِيِّ عَلَى ذَلِكَ فِي الثَّانِي مِنَ الْقَصَصِ وَفِي السَّجْدَةِ', '806_nashr_hamzatan_kalima:aimma_m');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '380', 'وَاخْتُلِفَ عَنْ هِشَامٍ، فَرَوَى عَنْهُ الْمَدَّ', '806_nashr_hamzatan_kalima:aimma_h');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 175, 'ثَانِيهِمَا سَهِّلْ غِنَى حِرْمٍ حَلاَ', 'وَخُلْفُ ذِي الْفَتْحِ لَوىَ أَبْدِلْ جَلاَ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 176, 'خُلْفًا وَغَيْرُ المَكِّ أَنْ يُؤْتَى أَحَدْ', 'يُخْبِرُ أَنْ كَانَ رَوَى اعْلَمْ حَبْرُ عَدْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 190, 'وَالمَدُّ قَبْلَ الْفَتْحِ وَالكَسْرِ حَجَرْ', 'بِنْ ثِقْ لَهُ الخُلْفُ وَقَبْلَ الضَّمِّ ثَرْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 177, 'وَحُقِّقَتْ شِمْ فِي صَبَا وَأَعْجَمِي', 'حَم شِدْ صُحْبَةَ أَخْبِرْ زِدْ لُمِ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 184, 'بِخُلْفِهِ أَئِنَّ الاَنْعَامَ اخْتُلِفْ', 'غَوْثٌ أَئِنَّ فُصِّلَتْ خُلْفٌ لَطُفْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 194, 'أَئِمَّةً سَهِّلْ أَوَ ابْدِلْ حُطْ غِنَا', 'حِرْمٍ وَمَدٌّ لَاحَ بالْخُلْفِ ثَنَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 195, 'مُسَهِّلًا وَالأَصْبَهَانِي بِالْقَصَصْ', 'فِى الثَّانِ وَالسَّجْدَةِ مَعْهُ المَدُّ نَصْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 191, 'وَالْخُلْفُ حُزْ بِي لُذْ وَعَنْهُ أَوَّلاَ', 'كَشُعْبَةٍ وَغَيْرُهُ امْدُدْ سَهِّلاَ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- الهمزتان من كلمة: الثانية مفتوحة: 19 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: الثانية مفتوحة', 'الهمزتان من كلمة والثانية مفتوحة: سهّل الثانية ابن كثير وأبو عمرو وأبو جعفر وقالون ورويس والأصبهاني، وللأزرق التسهيل والإبدال ألفًا، ولهشام التحقيق والتسهيل، وحققها الباقون. وفصل بينهما بألف أبو عمرو وأبو جعفر وقالون، وهشام بخلف.', '{"fn": "ha_words", "args": {"keys": ["27:40:25", "56:64:1", "21:62:2", "36:23:1", "58:13:1", "5:116:7", "25:17:9", "36:10:3", "17:61:10", "56:59:1", "79:27:1", "2:6:6", "3:20:14", "2:140:14", "3:81:21", "12:39:3", "11:72:3", "56:69:1", "56:72:1"]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fath'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:6:6', '2:6:6', 'ءَأَنذَرۡتَهُمۡ'),
  ('2:140:14', '2:140:14', 'ءَأَنتُمۡ'),
  ('3:20:14', '3:20:14', 'ءَأَسۡلَمۡتُمۡۚ'),
  ('3:81:21', '3:81:21', 'ءَأَقۡرَرۡتُمۡ'),
  ('5:116:7', '5:116:7', 'ءَأَنتَ'),
  ('11:72:3', '11:72:3', 'ءَأَلِدُ'),
  ('12:39:3', '12:39:3', 'ءَأَرۡبَابࣱ'),
  ('17:61:10', '17:61:10', 'ءَأَسۡجُدُ'),
  ('21:62:2', '21:62:2', 'ءَأَنتَ'),
  ('25:17:9', '25:17:9', 'ءَأَنتُمۡ'),
  ('27:40:25', '27:40:25', 'ءَأَشۡكُرُ'),
  ('36:10:3', '36:10:3', 'ءَأَنذَرۡتَهُمۡ'),
  ('36:23:1', '36:23:1', 'ءَأَتَّخِذُ'),
  ('56:59:1', '56:59:1', 'ءَأَنتُمۡ'),
  ('56:64:1', '56:64:1', 'ءَأَنتُمۡ'),
  ('56:69:1', '56:69:1', 'ءَأَنتُمۡ'),
  ('56:72:1', '56:72:1', 'ءَأَنتُمۡ'),
  ('58:13:1', '58:13:1', 'ءَأَشۡفَقۡتُمۡ'),
  ('79:27:1', '79:27:1', 'ءَأَنتُمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl'), '1'::text, '364'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl'), '1'::text, '364'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 176);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fath'), '1'::text, '363'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fath'), '1'::text, '363'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fath'), '1'::text, '363'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بإبدال الثانية ألفًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:azraq'), '1'::text, '363'::text, 'من طريق الأزرق'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 176);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fath'), '1'::text, '363'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fath'), '1'::text, '363'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fath'), '1'::text, '363'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fath'), '1'::text, '363'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتحقيق الهمزتين مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl'), '1'::text, '364'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مفتوحة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- الهمزتان من كلمة: الثانية مكسورة: 9 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: الثانية مكسورة', 'الهمزتان من كلمة والثانية مكسورة: سهّلها نافع وابن كثير وأبو عمرو وأبو جعفر ورويس، وحققها الكوفيون وابن عامر وروح. وفصل بينهما بألف أبو عمرو وأبو جعفر وقالون، وهشام بخلف. واختُلف عن رويس في حرف الأنعام.', '{"fn": "ha_words", "args": {"keys": ["27:55:1", "27:61:15", "27:62:11", "6:19:19", "29:29:1", "27:64:11", "27:60:21", "27:63:14", "37:36:2"]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('6:19:19', '6:19:19', 'أَئِنَّكُمۡ'),
  ('27:55:1', '27:55:1', 'أَئِنَّكُمۡ'),
  ('27:60:21', '27:60:21', 'أَءِلَٰهࣱ'),
  ('27:61:15', '27:61:15', 'أَءِلَٰهࣱ'),
  ('27:62:11', '27:62:11', 'أَءِلَٰهࣱ'),
  ('27:63:14', '27:63:14', 'أَءِلَٰهࣱ'),
  ('27:64:11', '27:64:11', 'أَءِلَٰهࣱ'),
  ('29:29:1', '29:29:1', 'أَئِنَّكُمۡ'),
  ('37:36:2', '37:36:2', 'أَئِنَّا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:ruways'), '1'::text, '370'::text, NULL::text, ARRAY['6:19:19']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 177);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'), '1'::text, '370'::text, NULL::text, NULL::text[], ARRAY['6:19:19']::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:ruways'), '1'::text, '370'::text, NULL::text, ARRAY['6:19:19']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتحقيق الهمزتين مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: الثانية مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- الهمزتان من كلمة: مواضع الإدخال لهشام: 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: مواضع الإدخال لهشام', 'الهمزتان من كلمة والثانية مكسورة (أئنكم في الشعراء، أئنك وأئفكا في الصافات): على أصولهم، ولهشام الفصل وتركه.', '{"fn": "ha_words", "args": {"keys": ["26:41:6", "37:52:2", "37:86:1"]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: مواضع الإدخال لهشام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: مواضع الإدخال لهشام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: مواضع الإدخال لهشام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: مواضع الإدخال لهشام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: مواضع الإدخال لهشام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: مواضع الإدخال لهشام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: مواضع الإدخال لهشام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('26:41:6', '26:41:6', 'أَئِنَّ'),
  ('37:52:2', '37:52:2', 'أَءِنَّكَ'),
  ('37:86:1', '37:86:1', 'أَئِفۡكًا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 177);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتحقيق الهمزتين مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: مواضع الإدخال لهشام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت', '«أئنكم لتكفرون» في فصلت: لهشام التسهيل (عند جمهور المغاربة) مع الفصل، والتحقيق (عند جمهور العراقيين) مع الفصل وتركه، والباقون على أصولهم.', '{"fn": "ha_words", "args": {"keys": ["41:9:2"]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fuss'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('41:9:2', '41:9:2', 'أَئِنَّكُمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:tahqiq_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fuss_i'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 184);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:kasr'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fuss'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fasl_k'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 184) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتحقيق الهمزتين مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:fuss_i'), '1'::text, '370'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 184) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئنكم لتكفرون» في فصلت' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- الهمزتان من كلمة: «أئمة»: 5 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: «أئمة»', '«أئمة»: حقق الهمزتين ابن عامر والكوفيون وروح، وسهّل الثانية الباقون (نافع وابن كثير وأبو عمرو وأبو جعفر ورويس)، ولهم أيضًا إبدالها ياءً خالصة. وفصل بألف أبو جعفر مع التسهيل، والأصبهاني في ثاني القصص والسجدة، وهشام بخلف.', '{"fn": "ha_words", "args": {"keys": ["9:12:11", "21:73:2", "28:5:10", "28:41:2", "32:24:3"]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن كثير'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('نافع'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن كثير'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('9:12:11', '9:12:11', 'أَئِمَّةَ'),
  ('21:73:2', '21:73:2', 'أَئِمَّةࣰ'),
  ('28:5:10', '28:5:10', 'أَئِمَّةࣰ'),
  ('28:41:2', '28:41:2', 'أَئِمَّةࣰ'),
  ('32:24:3', '32:24:3', 'أَئِمَّةࣰ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 194);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma'), '1'::text, '378'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 194);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بإبدال الثانية ياءً خالصة' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma_y'), '1'::text, '379'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma_y'), '1'::text, '379'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma_y'), '1'::text, '379'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma_y'), '1'::text, '379'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma_y'), '1'::text, '379'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 194);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma_m'), '1'::text, '380'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma_m'), '1'::text, '380'::text, NULL::text, ARRAY['28:41:2', '32:24:3']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 194) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 195);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتحقيق الهمزتين مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:aimma_h'), '1'::text, '380'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 194);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئمة»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- الهمزتان من كلمة: «أؤنبئكم»: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: «أؤنبئكم»', '«أؤنبئكم» في آل عمران: سهّل الثانية نافع وابن كثير وأبو عمرو وأبو جعفر ورويس، وحققها الباقون، وفصل أبو جعفر بألف، واختُلف عن أبي عمرو وقالون وهشام في الفصل.', '{"fn": "ha_words", "args": {"keys": ["3:15:2"]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('3:15:2', '3:15:2', 'أَؤُنَبِّئُكُم');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 177) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 191);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 191);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتحقيق الهمزتين مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 191);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنبئكم»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- الهمزتان من كلمة: «أؤنزل» و«أؤلقي»: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»', '«أؤنزل» في ص و«أؤلقي» في القمر: كأختيهما، ولهشام فيهما أيضًا التسهيل مع الفصل.', '{"fn": "ha_words", "args": {"keys": ["38:8:1", "54:25:1"]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('38:8:1', '38:8:1', 'أَءُنزِلَ'),
  ('54:25:1', '54:25:1', 'أَءُلۡقِيَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 177) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 191);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 175);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 190) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 191);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتحقيق الهمزتين مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '806_nashr_hamzatan_kalima:damm'), '1'::text, '374'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 191);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أؤنزل» و«أؤلقي»' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '806_nashr_hamzatan_kalima:%';
