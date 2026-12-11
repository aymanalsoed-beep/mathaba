-- مولَّد بـ scripts/gen_farsh.py من data/farsh/209_nashr_baqarah_10.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (١٠): أنا قبل الهمز، ننشزها، اعلم، فصرهن، ربوة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '230-231', '(وَاخْتَلَفُوا) فِي: إِثْبَاتِ الْأَلِفِ مِنْ (أَنَا) وَحَذْفِهَا إِذَا أَتَى بَعْدَهَا هَمْزَةٌ مَضْمُومَةٌ، أَوْ مَفْتُوحَةٌ، أَوْ مَكْسُورَةٌ فَقَرَأَ الْمَدَنِيَّانِ بِإِثْبَاتِهَا عِنْدَ الْمَضْمُومَةِ وَالْمَفْتُوحَةِ نَحْوَ أَنَا أُحْيِي، أَنَا أَوَّلُ، أَنَا أُنَبِّئُكُمْ، أَنَا آتِيكَ، وَاخْتُلِفَ عَنْ قَالُونَ عِنْدَ الْمَكْسُورَةِ نَحْوَ إِنْ أَنَا إِلَّا ... (قُلْتُ) : وَالْوَجْهَانِ صَحِيحَانِ عَنْ قَالُونَ نَصًّا وَأَدَاءً ... وَقَرَأَ الْبَاقُونَ بِحَذْفِ الْأَلِفِ وَصْلًا فِي الْأَحْوَالِ الثَّلَاثَةِ، وَلَا خِلَافَ فِي إِثْبَاتِهَا وَقْفًا كَمَا تَقَدَّمَ فِي بَابِهِ', '209_nashr_baqarah_10:ana');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '231', '(وَاخْتَلَفُوا) فِي: نُنْشِزُهَا فَقَرَأَ ابْنُ عَامِرٍ، وَالْكُوفِيُّونَ بِالزَّايِ الْمَنْقُوطَةِ. وَقَرَأَ الْبَاقُونَ بِالرَّاءِ الْمُهْمَلَةِ.', '209_nashr_baqarah_10:nunshiz');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '231-232', '(وَاخْتَلَفُوا) فِي: وَصْلِ هَمْزَةِ قَالَ أَعْلَمُ وَالْجَزْمِ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ بِالْوَصْلِ، وَإِسْكَانِ الْمِيمِ عَلَى الْأَمْرِ، وَإِذَا ابْتَدَأَ كَسَرَا هَمْزَةَ الْوَصْلِ. وَقَرَأَ الْبَاقُونَ بِقَطْعِ الْهَمْزَةِ وَالرَّفْعِ عَلَى الْخَبَرِ.', '209_nashr_baqarah_10:iclam');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '232', '(وَاخْتَلَفُوا) فِي: فَصُرْهُنَّ إِلَيْكَ فَقَرَأَ أَبُو جَعْفَرٍ وَحَمْزَةُ وَخَلَفٌ وَرُوَيْسٌ بِكَسْرِ الصَّادِ، وَقَرَأَ الْبَاقُونَ بِضَمِّهَا', '209_nashr_baqarah_10:surhunna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '232', '(وَاخْتَلَفُوا) فِي: رَبْوَةٍ هُنَا، وَفِي الْمُؤْمِنُونَ فَقَرَأَ ابْنُ عَامِرٍ وَعَاصِمٌ بِفَتْحِ الرَّاءِ، وَقَرَأَ الْبَاقُونَ بِضَمِّهَا', '209_nashr_baqarah_10:rabwa');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 505, 'وَالْكَسْرِ بِنْ خُلْفًا وَرَا فِى نُنْشِزُ', 'سَمَا وَوَصْلُ اعْلَمْ بِجَزْمٍ فِي رُزُوا', '[{"ramz": "بن", "persons": ["قالون"], "khulf": true}, {"ramz": "سما", "persons": ["نافع", "ابن كثير", "أبو عمرو", "أبو جعفر", "يعقوب"]}, {"ramz": "في", "persons": ["حمزة"]}, {"ramz": "رزوا", "persons": ["الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 506, 'صُرْهُنَّ كَسْرُ الضَّمِّ غِثْ فَتىً ثُمَا', 'رَبْوَةٌ الضَّمُ مَعًا شَفَا سَمَا', '[{"ramz": "غث", "persons": ["رويس"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "ثما", "persons": ["أبو جعفر"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "سما", "persons": ["نافع", "ابن كثير", "أبو عمرو", "أبو جعفر", "يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 2:258:21
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:258:21') AND text = hafs_text('2:258:21') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:258:21'), hafs_text('2:258:21'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:258:21') AND text = hafs_text('2:258:21') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:258:21'), hafs_text('2:258:21'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 2:259:53
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:259:53') AND text = hafs_text('2:259:53') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:259:53'), hafs_text('2:259:53'), 'farsh', NULL, true, 'بالزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:nunshiz'), '2', '231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:259:53') AND text = 'نُنشِرُهَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:259:53'), 'نُنشِرُهَا', 'farsh', NULL, false, 'بالراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:nunshiz'), '2', '231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 505);

-- 2:259:61
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:259:61') AND text = hafs_text('2:259:61') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:259:61'), hafs_text('2:259:61'), 'farsh', NULL, true, 'بقطع الهمزة والرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:iclam'), '2', '231-232', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:259:61') AND text = 'ٱعۡلَمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:259:61'), 'ٱعۡلَمۡ', 'farsh', NULL, false, 'بوصل الهمزة والجزم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:iclam'), '2', '231-232', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 505);

-- 2:260:22
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:260:22') AND text = hafs_text('2:260:22') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:260:22'), hafs_text('2:260:22'), 'farsh', NULL, true, 'بضم الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:surhunna'), '2', '232', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:260:22') AND text = 'فَصِرۡهُنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:260:22'), 'فَصِرۡهُنَّ', 'farsh', NULL, false, 'بكسر الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:surhunna'), '2', '232', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 506);

-- 2:265:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:265:13') AND text = hafs_text('2:265:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:265:13'), hafs_text('2:265:13'), 'farsh', NULL, true, 'بفتح الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:rabwa'), '2', '232', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('2:265:13') AND text = 'بِرُبۡوَةٍ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('2:265:13'), 'بِرُبۡوَةٍ', 'farsh', NULL, false, 'بضم الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:rabwa'), '2', '232', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 506);

-- 6:163:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:163:6') AND text = hafs_text('6:163:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:163:6'), hafs_text('6:163:6'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:163:6') AND text = hafs_text('6:163:6') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:163:6'), hafs_text('6:163:6'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 7:143:39
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('7:143:39') AND text = hafs_text('7:143:39') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('7:143:39'), hafs_text('7:143:39'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('7:143:39') AND text = hafs_text('7:143:39') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('7:143:39'), hafs_text('7:143:39'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 7:188:23
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('7:188:23') AND text = hafs_text('7:188:23') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('7:188:23'), hafs_text('7:188:23'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('7:188:23') AND text = hafs_text('7:188:23') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('7:188:23'), hafs_text('7:188:23'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 505);

-- 12:45:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('12:45:8') AND text = hafs_text('12:45:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('12:45:8'), hafs_text('12:45:8'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('12:45:8') AND text = 'أَنَآ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('12:45:8'), 'أَنَآ', 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 12:69:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('12:69:10') AND text = hafs_text('12:69:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('12:69:10'), hafs_text('12:69:10'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('12:69:10') AND text = 'أَنَآ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('12:69:10'), 'أَنَآ', 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 18:34:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('18:34:8') AND text = hafs_text('18:34:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('18:34:8'), hafs_text('18:34:8'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('18:34:8') AND text = hafs_text('18:34:8') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('18:34:8'), hafs_text('18:34:8'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 18:39:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('18:39:15') AND text = hafs_text('18:39:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('18:39:15'), hafs_text('18:39:15'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('18:39:15') AND text = hafs_text('18:39:15') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('18:39:15'), hafs_text('18:39:15'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 23:50:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('23:50:8') AND text = hafs_text('23:50:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('23:50:8'), hafs_text('23:50:8'), 'farsh', NULL, true, 'بفتح الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:rabwa'), '2', '232', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('23:50:8') AND text = 'رُبۡوَةٖ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('23:50:8'), 'رُبۡوَةٖ', 'farsh', NULL, false, 'بضم الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:rabwa'), '2', '232', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 506);

-- 26:115:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('26:115:2') AND text = hafs_text('26:115:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('26:115:2'), hafs_text('26:115:2'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('26:115:2') AND text = hafs_text('26:115:2') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('26:115:2'), hafs_text('26:115:2'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 505);

-- 27:39:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('27:39:5') AND text = hafs_text('27:39:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('27:39:5'), hafs_text('27:39:5'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('27:39:5') AND text = hafs_text('27:39:5') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('27:39:5'), hafs_text('27:39:5'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 27:40:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('27:40:7') AND text = hafs_text('27:40:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('27:40:7'), hafs_text('27:40:7'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('27:40:7') AND text = hafs_text('27:40:7') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('27:40:7'), hafs_text('27:40:7'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 40:42:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('40:42:11') AND text = hafs_text('40:42:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('40:42:11'), hafs_text('40:42:11'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('40:42:11') AND text = 'وَأَنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('40:42:11'), 'وَأَنَا', 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 43:81:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:81:6') AND text = hafs_text('43:81:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:81:6'), hafs_text('43:81:6'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:81:6') AND text = 'فَأَنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:81:6'), 'فَأَنَا', 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

-- 46:9:21
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:9:21') AND text = hafs_text('46:9:21') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:9:21'), hafs_text('46:9:21'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:9:21') AND text = 'أَنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:9:21'), 'أَنَا', 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 505);

-- 60:1:36
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('60:1:36') AND text = hafs_text('60:1:36') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('60:1:36'), hafs_text('60:1:36'), 'farsh', NULL, true, 'بحذف الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('60:1:36') AND text = hafs_text('60:1:36') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('60:1:36'), hafs_text('60:1:36'), 'farsh', NULL, false, 'بإثبات الألف وصلًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '209_nashr_baqarah_10:ana'), '2', '230-231', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'ولا خلاف في إثباتها وقفًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 504);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '209_nashr_baqarah_10:%';
