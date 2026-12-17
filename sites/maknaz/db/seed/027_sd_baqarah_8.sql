-- مولَّد بـ scripts/gen_farsh.py من data/farsh/027_sd_baqarah_8.json — لا يُحرَّر يدويًا
-- الشاطبية والدرة (٨): البقرة من الآية 233 إلى 252
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '50', '" لا تضار " قرأ ابن كثير وأبو عمرو ويعقوب برفع الراء مشددة، وقرأ أبو جعفر بسكون الراء مخففة، والباقون بفتح الراء مشددة، وهو عند الجميع مد لازم لالتقاء الساكنين.', '027_sd_baqarah_8:tudarr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '51', '" ما آتيتم " قرأ ابن كثير بقصر الهمزة والباقون بمدها.', '027_sd_baqarah_8:ataytum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '51', '" تمسوهن " معا، قرأ الأخوان وخلف بضم التاء وإثبات ألف بعد الميم فيمد لذلك مدا طويلا، والباقون بفتح التاء من غير ألف ولا مد، ووقف عليها يعقوب بهاء السكت.', '027_sd_baqarah_8:tamassuhunna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '51', '" قدره " معا قرأ ابن ذكوان وحفص والأصحاب وأبو جعفر بفتح الدال والباقون بسكونها.', '027_sd_baqarah_8:qadaruhu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '51', '" وصية " قرأ المدنيان والمكي وشعبة والكسائي ويعقوب وخلف في اختياره برفع التاء، والباقون بنصبها.', '027_sd_baqarah_8:wasiyya');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '51', '" فيضاعفه " قرأ نافع وأبو عمرو والأخوان وخلف بتخفيف العين وألف قبلها مع رفع الفاء وقرأ المكي وأبو جعفر بتشديد العين وحذف الألف مع رفع الفاء. وقرأ الشامي ويعقوب بتشديد العين وحذف الألف مع نصب الفاء. وقرأ عاصم بالتخفيف والنصب.', '027_sd_baqarah_8:yudaifu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '52', '" ويبسط " قرأ نافع والبزي وشعبة والكسائي وروح وأبو جعفر بالصاد. وقرأ قنبل وأبو عمرو وهشام وحفص ورويس وخلف عن حمزة وفي اختياره بالسين. وقرأ ابن ذكوان وخلاد بالصاد والسين.', '027_sd_baqarah_8:yabsut');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '52', '" وإليه ترجعون " قرأ يعقوب بفتح التاء وكسر الجيم، والباقون بضم التاء وفتح الجيم.', '027_sd_baqarah_8:turjaun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '52', '" عسيتم " قرأ نافع بكسر السين، والباقون بفتحها.', '027_sd_baqarah_8:asaytum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '52', '" مني إلا " فتح ياءه المدنيان والبصري وأسكنها الباقون.', '027_sd_baqarah_8:minni');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '52', '" غرفة " قرأ المدنيان والمكي والبصري بفتح الغين، والباقون بضمها.', '027_sd_baqarah_8:ghurfa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '52', '" ولولا دفع الله " قرأ نافع وأبو جعفر ويعقوب بكسر الدال وفتح الفاء وألف بعدها والباقون بفتح الدال وإسكان الفاء من غير ألف.', '027_sd_baqarah_8:difa');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 512, 'وَقَصْرُ أَتَيْتُمْ مِنْ رِباً وَأَتَيْتمُو', 'هُنَا دَارَ وَجْهاً لَيْسَ إِلاَ مُبَجَّلَا', '[{"ramz": "د", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 513, 'مَعاً قَدْرُ حَرِّكْ مِنْ صَحَابٍ وَحَيْثُ جَا', 'يُضَمُّ تَمَسُّوهُنَّ وَامْدُدْهُ شُلْشُلَا', '[{"ramz": "م", "persons": ["ابن ذكوان"]}, {"ramz": "صحاب", "persons": ["حمزة", "الكسائي", "حفص"]}, {"ramz": "ش", "persons": ["حمزة", "الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 514, 'وَصِيَّةً ارْفَعْ صَفْوُ حِرْمِيِّهِ رِضىً', 'وَيَبْصُطُ عَنْهُمْ غَيْرَ قُنْبُلِ اعْتَلَا', '[{"ramz": "ص", "persons": ["شعبة"]}, {"ramz": "حرمي", "persons": ["نافع", "ابن كثير"]}, {"ramz": "ر", "persons": ["الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 515, 'وَبِالسِّينِ بَاقِيِهِمْ وَفي الْخَلْقِ بَصْطَةً', 'وَقُلْ فِيهِماَ الوَجْهَانِ قَوْلاَ مُوَصَّلَا', '[{"ramz": "ق", "persons": ["خلاد"], "khulf": true}, {"ramz": "م", "persons": ["ابن ذكوان"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 516, 'يُضَاعِفَهُ ارْفَعْ فِي الْحَدِيدِ وَهَهُنَا', 'سَماَ شُكْرُهُ وَالْعَيْنُ في الْكُلِّ ثُقِّلَا', '[{"ramz": "سما", "persons": ["نافع", "ابن كثير", "أبو عمرو"]}, {"ramz": "ش", "persons": ["حمزة", "الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 517, 'كَماَ دَارَ وَاقْصُرْ مَعْ مُضَعَّفَةٍ وَقُلْ', 'عَسَيْتُمْ بِكَسْرِ السِّينِ حَيْثُ أَتى انْجَلَا', '[{"ramz": "ك", "persons": ["ابن عامر"]}, {"ramz": "د", "persons": ["ابن كثير"]}, {"ramz": "ا", "persons": ["نافع"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 518, 'دِفَاعُ بِهاَ وَالْحَجِّ فَتْحٌ وَسَاكِنٌ', 'وَقَصْرٌ خُصُوصًا غَرْفَةً ضَمَّ ذُو وِلَا', '[{"ramz": "خ", "persons": ["ابن كثير", "أبو عمرو", "ابن عامر", "عاصم", "حمزة", "الكسائي"]}, {"ramz": "ذ", "persons": ["ابن عامر", "عاصم", "حمزة", "الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 80, 'يُضَارَ بِخِفٍّ مَعْ سُكُونٍ وَقَدْرُهُ', 'فَحَرِّكْ إِذًا وَارْفَعْ وَصِيَّةَ حُطْ فُلَا', '[{"ramz": "ا", "persons": ["أبو جعفر"]}, {"ramz": "ح", "persons": ["يعقوب"]}, {"ramz": "ف", "persons": ["خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 81, 'يُضَاعِفُهُ انْصِبْ حُزْ وَشَدِّدْهُ كَيْفَ جَا', 'إِذًا حُمْ وَيَبْصُطْ بَصْطَةَ الْخَلْقِ يُعْتَلَا', '[{"ramz": "ح", "persons": ["يعقوب"]}, {"ramz": "ا", "persons": ["أبو جعفر"]}, {"ramz": "ح", "persons": ["يعقوب"]}, {"ramz": "ي", "persons": ["روح"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 82, 'عَسِيْتُ افْتَحِ اذْ غَرْفَه يُضَمُّ دِفَاعُ حُزْ', 'وَأَعْلَمُ فُزْ وَاكْسِرْ فَصُرْهُنَّ طِبْ أَلَا', '[{"ramz": "ا", "persons": ["أبو جعفر"]}, {"ramz": "ح", "persons": ["يعقوب"]}, {"ramz": "ف", "persons": ["خلف"]}, {"ramz": "ط", "persons": ["رويس"]}, {"ramz": "ا", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 400, 'وثِنْتَانِ مَعْ خَمْسِينَ مَعْ كَسْرِ هَمْزَةٍ', 'بِفتْحٍ أُولِي حُكْمٍ سِوَى مَا تَعَزَّلَا', '[]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 2:233:23
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:233:23') AND text = hafs_text('2:233:23') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:233:23'), hafs_text('2:233:23'), 'farsh', NULL, true, 'بفتح الراء مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:tudarr'), '1', '50', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:233:23') AND text = 'تُضَآرُّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:233:23'), 'تُضَآرُّ', 'farsh', NULL, false, 'برفع الراء مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:tudarr'), '1', '50', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 511);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:233:23') AND text = 'تُضَارۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:233:23'), 'تُضَارۡ', 'farsh', NULL, false, 'بسكون الراء مخففة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:tudarr'), '1', '50', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 79) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 80);

-- 2:233:55
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:233:55') AND text = hafs_text('2:233:55') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:233:55'), hafs_text('2:233:55'), 'farsh', NULL, true, 'بمد الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:ataytum'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:233:55') AND text = 'أَتَيۡتُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:233:55'), 'أَتَيۡتُم', 'farsh', NULL, false, 'بقصر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:ataytum'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 512);

-- 2:236:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:236:9') AND text = hafs_text('2:236:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:236:9'), hafs_text('2:236:9'), 'farsh', NULL, true, 'بفتح التاء من غير ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:tamassuhunna'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:236:9') AND text = 'تُمَٰسُّوهُنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:236:9'), 'تُمَٰسُّوهُنَّ', 'farsh', NULL, false, 'بضم التاء وألف بعد الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:tamassuhunna'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 513);

-- 2:236:17
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:236:17') AND text = hafs_text('2:236:17') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:236:17'), hafs_text('2:236:17'), 'farsh', NULL, true, 'بفتح الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:qadaruhu'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 513) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 80);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:236:17') AND text = 'قَدۡرُهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:236:17'), 'قَدۡرُهُۥ', 'farsh', NULL, false, 'بإسكان الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:qadaruhu'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 2:236:20
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:236:20') AND text = hafs_text('2:236:20') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:236:20'), hafs_text('2:236:20'), 'farsh', NULL, true, 'بفتح الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:qadaruhu'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 513) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 80);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:236:20') AND text = 'قَدۡرُهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:236:20'), 'قَدۡرُهُۥ', 'farsh', NULL, false, 'بإسكان الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:qadaruhu'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 2:237:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:237:6') AND text = hafs_text('2:237:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:237:6'), hafs_text('2:237:6'), 'farsh', NULL, true, 'بفتح التاء من غير ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:tamassuhunna'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:237:6') AND text = 'تُمَٰسُّوهُنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:237:6'), 'تُمَٰسُّوهُنَّ', 'farsh', NULL, false, 'بضم التاء وألف بعد الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:tamassuhunna'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 513);

-- 2:240:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:240:6') AND text = hafs_text('2:240:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:240:6'), hafs_text('2:240:6'), 'farsh', NULL, true, 'بنصب التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:wasiyya'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:240:6') AND text = 'وَصِيَّةࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:240:6'), 'وَصِيَّةࣱ', 'farsh', NULL, false, 'برفع التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:wasiyya'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 514) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 80);

-- 2:245:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:245:8') AND text = hafs_text('2:245:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:245:8'), hafs_text('2:245:8'), 'farsh', NULL, true, 'بالألف وتخفيف العين ونصب الفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:yudaifu'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:245:8') AND text = 'فَيُضَٰعِفُهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:245:8'), 'فَيُضَٰعِفُهُۥ', 'farsh', NULL, false, 'بالألف وتخفيف العين ورفع الفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:yudaifu'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 516);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:245:8') AND text = 'فَيُضَعِّفُهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:245:8'), 'فَيُضَعِّفُهُۥ', 'farsh', NULL, false, 'بتشديد العين وحذف الألف ورفع الفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:yudaifu'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 81);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:245:8') AND text = 'فَيُضَعِّفَهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:245:8'), 'فَيُضَعِّفَهُۥ', 'farsh', NULL, false, 'بتشديد العين وحذف الألف ونصب الفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:yudaifu'), '1', '51', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 81);

-- 2:245:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:245:14') AND text = hafs_text('2:245:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:245:14'), hafs_text('2:245:14'), 'farsh', NULL, true, 'بالسين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:yabsut'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('خلف'), riwaya('حمزة', 'خلف'), NULL::int, false, NULL::text),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), NULL::int, true, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 515);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:245:14') AND text = 'وَيَبۡصُطُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:245:14'), 'وَيَبۡصُطُ', 'farsh', NULL, false, 'بالصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:yabsut'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), NULL::int, true, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 514) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 515) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 81);

-- 2:245:16
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:245:16') AND text = hafs_text('2:245:16') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:245:16'), hafs_text('2:245:16'), 'farsh', NULL, true, 'بضم التاء وفتح الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:turjaun'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:245:16') AND text = 'تَرۡجِعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:245:16'), 'تَرۡجِعُونَ', 'farsh', NULL, false, 'بفتح التاء وكسر الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:turjaun'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 63);

-- 2:246:24
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:246:24') AND text = hafs_text('2:246:24') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:246:24'), hafs_text('2:246:24'), 'farsh', NULL, true, 'بفتح السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:asaytum'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 82);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:246:24') AND text = 'عَسِيتُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:246:24'), 'عَسِيتُمۡ', 'farsh', NULL, false, 'بكسر السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:asaytum'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 517);

-- 2:249:19
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:249:19') AND text = hafs_text('2:249:19') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:249:19'), hafs_text('2:249:19'), 'usul', (SELECT id FROM abwab WHERE name = 'ياءات الإضافة'), true, 'بإسكان الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:minni'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 400);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:249:19') AND text = 'مِنِّيَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:249:19'), 'مِنِّيَ', 'usul', (SELECT id FROM abwab WHERE name = 'ياءات الإضافة'), false, 'بفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:minni'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 400);

-- 2:249:23
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:249:23') AND text = hafs_text('2:249:23') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:249:23'), hafs_text('2:249:23'), 'farsh', NULL, true, 'بضم الغين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:ghurfa'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 518) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 82);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:249:23') AND text = 'غَرۡفَةَۢ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:249:23'), 'غَرۡفَةَۢ', 'farsh', NULL, false, 'بفتح الغين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:ghurfa'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 2:251:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:251:15') AND text = hafs_text('2:251:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:251:15'), hafs_text('2:251:15'), 'farsh', NULL, true, 'بفتح الدال وإسكان الفاء بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:difa'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 518);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:251:15') AND text = 'دِفَٰعُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:251:15'), 'دِفَٰعُ', 'farsh', NULL, false, 'بكسر الدال وفتح الفاء وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '027_sd_baqarah_8:difa'), '1', '52', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 82);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '027_sd_baqarah_8:%';
