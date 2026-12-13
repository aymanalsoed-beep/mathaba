-- مولَّد بـ scripts/gen_farsh.py من data/farsh/002_baqarah_1.json — لا يُحرَّر يدويًا
-- سورة البقرة (١): من أولها إلى الآية 28
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '207', '(وَاخْتَلَفُوا) فِي: (وَمَا يُخَادِعُونَ) فَقَرَأَ نَافِعٌ وَابْنُ كَثِيرٍ وَأَبُو عَمْرٍو بِضَمِّ الْيَاءِ وَأَلِفٍ بَعْدَ الْخَاءِ وَكَسْرِ الدَّالِ. وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْيَاءِ وَسُكُونِ الْخَاءِ وَفَتْحِ الدَّالِ مِنْ غَيْرِ أَلِفٍ', '002_baqarah_1:yukhadiun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '207-208', 'وَاخْتَلَفُوا فِي يَكْذِبُونَ فَقَرَأَ الْكُوفِيُّونَ بِفَتْحِ الْيَاءِ وَتَخْفِيفِ الذَّالِ، وَقَرَأَ الْبَاقُونَ بِالضَّمِّ وَالتَّشْدِيدِ.', '002_baqarah_1:yakdhibun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '208', '(وَاخْتَلَفُوا) فِي: قِيلَ، وَغِيضَ، وَجِيءَ، وَحِيلَ، وَسِيقَ، وَسِيءَ، وَسِيئَتْ، فَقَرَأَ الْكِسَائِيُّ وَهِشَامٌ وَرُوَيْسٌ بِإِشْمَامِ الضَّمِّ كَسْرَ أَوَائِلِهِنَّ. وَافَقَهُمُ ابْنُ ذَكْوَانَ فِي حِيلَ وَسِيقَ وَسِيءَ وَسِيئَتْ، وَوَافَقَهُمُ الْمَدَنِيَّانِ فِي سِيءَ وَسِيئَتْ فَقَطْ. وَالْبَاقُونَ بِإِخْلَاصِ الْكَسْرِ.', '002_baqarah_1:qila');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '208', '(وَاخْتَلَفُوا) فِي: تُرْجَعُونَ وَمَا جَاءَ مِنْهُ إِذَا كَانَ مِنْ رُجُوعِ الْآخِرَةِ نَحْوَ إِلَيْهِ تُرْجَعُونَ، وَيَوْمَ يُرْجَعُونَ إِلَيْهِ سَوَاءٌ كَانَ غَيْبًا، أَوْ خِطَابًا، وَكَذَلِكَ تُرْجَعُ الْأُمُورُ، وَيُرْجَعُ الْأَمْرُ فَقَرَأَ يَعْقُوبُ بِفَتْحِ حَرْفِ الْمُضَارَعَةِ وَكَسْرِ الْجِيمِ فِي جَمِيعِ الْقُرْآنِ.', '002_baqarah_1:turjaun');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 433, 'وَمَا يُخَادِعُونَ يَخْدَعُونَا', 'كَنْزٌ ثَوىَ اضْمُمْ شُدَّ يَكْذِبُونَا', '[{"ramz": "كنز", "persons": ["ابن عامر", "عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "ثوى", "persons": ["أبو جعفر", "يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 434, 'كَمَا سَمَا وَقِيلَ غِيضَ جِي أَشِمْ', 'فِي كَسْرِهَا الضَّمَّ رَجَا غِنىً لَزِمْ', '[{"ramz": "ك", "persons": ["ابن عامر"]}, {"ramz": "سما", "persons": ["نافع", "أبو جعفر", "ابن كثير", "أبو عمرو", "يعقوب"]}, {"ramz": "ر", "persons": ["الكسائي"]}, {"ramz": "غ", "persons": ["رويس"]}, {"ramz": "ل", "persons": ["هشام"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 436, 'وَتُرْجَعُوا الضَّمَّ افْتَحًا واكْسِرْ ظَمَا', 'إِنْ كَانَ لِلأُخْرَى وَذُو يَوْمًا حِمَا', '[{"ramz": "ظ", "persons": ["يعقوب"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 2:9:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:9:6') AND text = 'يُخَٰدِعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:9:6'), 'يُخَٰدِعُونَ', 'farsh', NULL, false, 'بضم الياء وألف بعد الخاء وكسر الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:yukhadiun'), '2', '207', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 433);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:9:6') AND text = hafs_text('2:9:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:9:6'), hafs_text('2:9:6'), 'farsh', NULL, true, 'بفتح الياء وسكون الخاء وفتح الدال من غير ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:yukhadiun'), '2', '207', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 433);

-- 2:10:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:10:12') AND text = hafs_text('2:10:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:10:12'), hafs_text('2:10:12'), 'farsh', NULL, true, 'بفتح الياء وتخفيف الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:yakdhibun'), '2', '207-208', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 433);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:10:12') AND text = 'يُكَذِّبُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:10:12'), 'يُكَذِّبُونَ', 'farsh', NULL, false, 'بضم الياء وتشديد الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:yakdhibun'), '2', '207-208', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 434);

-- 2:11:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:11:2') AND text = hafs_text('2:11:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:11:2'), hafs_text('2:11:2'), 'farsh', NULL, true, 'بإخلاص الكسر' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:qila'), '2', '208', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:11:2') AND text = hafs_text('2:11:2') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:11:2'), hafs_text('2:11:2'), 'farsh', NULL, false, 'بإشمام الضم كسر أوله' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:qila'), '2', '208', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 434);

-- 2:13:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:13:2') AND text = hafs_text('2:13:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:13:2'), hafs_text('2:13:2'), 'farsh', NULL, true, 'بإخلاص الكسر' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:qila'), '2', '208', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:13:2') AND text = hafs_text('2:13:2') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:13:2'), hafs_text('2:13:2'), 'farsh', NULL, false, 'بإشمام الضم كسر أوله' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:qila'), '2', '208', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 434);

-- 2:28:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:28:13') AND text = 'تَرۡجِعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:28:13'), 'تَرۡجِعُونَ', 'farsh', NULL, false, 'بفتح حرف المضارعة وكسر الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:turjaun'), '2', '208', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 436);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:28:13') AND text = hafs_text('2:28:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:28:13'), hafs_text('2:28:13'), 'farsh', NULL, true, 'بضم حرف المضارعة وفتح الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '002_baqarah_1:turjaun'), '2', '208', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, '«وكذلك قرأ الباقون في غيره» (ج2/ص209)'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, '«وكذلك قرأ الباقون في غيره» (ج2/ص209)'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, '«وكذلك قرأ الباقون في غيره» (ج2/ص209)'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, '«وكذلك قرأ الباقون في غيره» (ج2/ص209)'::text),
         (person('عاصم'), NULL::int, NULL::int, false, '«وكذلك قرأ الباقون في غيره» (ج2/ص209)'::text),
         (person('حمزة'), NULL::int, NULL::int, false, '«وكذلك قرأ الباقون في غيره» (ج2/ص209)'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, '«وكذلك قرأ الباقون في غيره» (ج2/ص209)'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, '«وكذلك قرأ الباقون في غيره» (ج2/ص209)'::text),
         (person('خلف'), NULL::int, NULL::int, false, '«وكذلك قرأ الباقون في غيره» (ج2/ص209)'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '002_baqarah_1:%';
