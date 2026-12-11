-- مولَّد بـ scripts/gen_farsh.py من data/farsh/102_sd_waqia.json — لا يُحرَّر يدويًا
-- فرش سورة الواقعة من البدور الزاهرة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" ينزفون " قرأ الكوفيون بكسر الزاي وغيرهم بفتحها واتفق العشرة على ضم الياء فيه', '102_sd_waqia:yunzafun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" وحور عين " قرأ الأخوان وأبو جعفر بخفض الراء من حور والنون من عين، والباقون برفعهما.', '102_sd_waqia:hur');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" عربا " قرأ شعبة وحمزة وخلف بإسكان الراء والباقون بضمها.', '102_sd_waqia:uruba');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" متنا " كسر الميم الأخوان وحفص وخلف ونافع وضمها غيرهم.', '102_sd_waqia:mitna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" أو آباؤنا " قرأ قالون وأبو جعفر وابن عامر بإسكان الواو والباقون بفتحها', '102_sd_waqia:aw');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" شرب " قرأ المدنيان وعاصم وحمزة بضم الشين وغيرهم بفتحها.', '102_sd_waqia:shurb');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" قدرنا " خفف الدال ابن كثير وشددها غيره.', '102_sd_waqia:qadarna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" النشأة " تقدم في سورة النجم حكمه لجميع القراء وصلا ووقفا.', '102_sd_waqia:nashaa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" تذكرون " خفف الذال حفص والأخوان وخلف وشددها الباقون.', '102_sd_waqia:tadhakkarun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '313', '" إنا لمغرمون " قرأ شعبة بهمزتين محققتين: الأولى مفتوحة والثانية مكسورة وغيره بهمزه واحدة مكسورة محققة.', '102_sd_waqia:mughramun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '313', '" بمواقع " قرأ الأخوان وخلف بإسكان الواو وغيرهم بفتحها وألف بعدها.', '102_sd_waqia:mawaqi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '313', '" فروح " قرأ رويس بضم الراء وغيره بفتحها.', '102_sd_waqia:rawh');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 1059, 'وَحُورٌ وَعِينٌ خَفْضُ رَفْعِهِمَا شَفَا', 'وَعُرْباً سُكُونُ الضَّمِّ صُحِّحَ فَاعْتَلَى', '[{"ramz": "ش", "persons": ["حمزة", "الكسائي"]}, {"ramz": "ص", "persons": ["شعبة"]}, {"ramz": "ف", "persons": ["حمزة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 1060, 'وَخِفُّ قَدَرْناَ دَارَ وَانْضَمَّ شُرْبَ فِي', 'نَدَى الصَّفْوِ وَاسْتِفْهَامُ إِنَّا صَفَا وِلَا', '[{"ramz": "د", "persons": ["ابن كثير"]}, {"ramz": "ف", "persons": ["حمزة"]}, {"ramz": "ن", "persons": ["عاصم"]}, {"ramz": "ا", "persons": ["نافع"]}, {"ramz": "ص", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 1061, 'بِمَوْقِعِ بِالإِسْكاَنِ وَالْقَصْرِ شَائِعٌ', 'وَقَدْ أَخَذَ اضْمُمْ وَاكْسِرِ الْخَاءَ حُوَّلَا', '[{"ramz": "ش", "persons": ["حمزة", "الكسائي"]}, {"ramz": "ح", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 214, 'بِفَتْحٍ فَرَوْحُ اضْمُمْ طُوَى وَحِمىً أُخِذْ', 'وَبَعْدُ كَحَفْصٍ أَنْظِرُوا اضْمُمْ وَصِلْ فُلَا', '[{"ramz": "ط", "persons": ["رويس"]}, {"ramz": "ح", "persons": ["يعقوب"]}, {"ramz": "ف", "persons": ["خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 56:19:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:19:5') AND text = hafs_text('56:19:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:19:5'), hafs_text('56:19:5'), 'farsh', NULL, true, 'بكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:yunzafun'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 997);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:19:5') AND text = 'يُنزَفُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:19:5'), 'يُنزَفُونَ', 'farsh', NULL, false, 'بفتح الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:yunzafun'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 56:22:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:22:1') AND text = hafs_text('56:22:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:22:1'), hafs_text('56:22:1'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:hur'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 213);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:22:1') AND text = 'وَحُورٍ عِينࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:22:1'), 'وَحُورٍ عِينࣲ', 'farsh', NULL, false, 'بالخفض' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:hur'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1059) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 213);

-- 56:22:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:22:2') AND text = hafs_text('56:22:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:22:2'), hafs_text('56:22:2'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:hur'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 213);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:22:2') AND text = 'وَحُورٍ عِينࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:22:2'), 'وَحُورٍ عِينࣲ', 'farsh', NULL, false, 'بالخفض' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:hur'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1059) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 213);

-- 56:37:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:37:1') AND text = hafs_text('56:37:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:37:1'), hafs_text('56:37:1'), 'farsh', NULL, true, 'بضم الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:uruba'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:37:1') AND text = 'عُرۡبًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:37:1'), 'عُرۡبًا', 'farsh', NULL, false, 'بإسكان الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:uruba'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1059);

-- 56:47:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:47:4') AND text = hafs_text('56:47:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:47:4'), hafs_text('56:47:4'), 'farsh', NULL, true, 'بكسر الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:mitna'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:47:4') AND text = 'مُتۡنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:47:4'), 'مُتۡنَا', 'farsh', NULL, false, 'بضم الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:mitna'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 574) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 89);

-- 56:48:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:48:1') AND text = hafs_text('56:48:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:48:1'), hafs_text('56:48:1'), 'farsh', NULL, true, 'بفتح الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:aw'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:48:1') AND text = 'أَوۡ ءَابَآؤُنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:48:1'), 'أَوۡ ءَابَآؤُنَا', 'farsh', NULL, false, 'بإسكان الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:aw'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 996) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 193);

-- 56:55:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:55:2') AND text = hafs_text('56:55:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:55:2'), hafs_text('56:55:2'), 'farsh', NULL, true, 'بضم الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:shurb'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1060);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:55:2') AND text = 'شَرۡبَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:55:2'), 'شَرۡبَ', 'farsh', NULL, false, 'بفتح الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:shurb'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 213) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 214);

-- 56:60:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:60:2') AND text = hafs_text('56:60:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:60:2'), hafs_text('56:60:2'), 'farsh', NULL, true, 'بتشديد الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:qadarna'), '1', '312', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:60:2') AND text = 'قَدَرۡنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:60:2'), 'قَدَرۡنَا', 'farsh', NULL, false, 'بتخفيف الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:qadarna'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1060);

-- 56:62:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:62:3') AND text = hafs_text('56:62:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:62:3'), hafs_text('56:62:3'), 'farsh', NULL, true, 'بإسكان الشين بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:nashaa'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 177);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:62:3') AND text = 'ٱلنَّشَآءَةَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:62:3'), 'ٱلنَّشَآءَةَ', 'farsh', NULL, false, 'بفتح الشين وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:nashaa'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 952);

-- 56:62:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:62:6') AND text = hafs_text('56:62:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:62:6'), hafs_text('56:62:6'), 'farsh', NULL, true, 'بتخفيف الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:tadhakkarun'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 677);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:62:6') AND text = 'تَذَّكَّرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:62:6'), 'تَذَّكَّرُونَ', 'farsh', NULL, false, 'بتشديد الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:tadhakkarun'), '1', '312', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 56:66:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:66:1') AND text = hafs_text('56:66:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:66:1'), hafs_text('56:66:1'), 'farsh', NULL, true, 'بهمزة واحدة مكسورة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:mughramun'), '1', '313', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:66:1') AND text = 'أَءِنَّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:66:1'), 'أَءِنَّا', 'farsh', NULL, false, 'بهمزتين محققتين الأولى مفتوحة والثانية مكسورة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:mughramun'), '1', '313', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1060);

-- 56:75:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:75:3') AND text = hafs_text('56:75:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:75:3'), hafs_text('56:75:3'), 'farsh', NULL, true, 'بفتح الواو وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:mawaqi'), '1', '313', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:75:3') AND text = 'بِمَوۡقِعِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:75:3'), 'بِمَوۡقِعِ', 'farsh', NULL, false, 'بإسكان الواو بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:mawaqi'), '1', '313', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1061);

-- 56:89:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:89:1') AND text = hafs_text('56:89:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:89:1'), hafs_text('56:89:1'), 'farsh', NULL, true, 'بفتح الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:rawh'), '1', '313', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:89:1') AND text = 'فَرُوحࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:89:1'), 'فَرُوحࣱ', 'farsh', NULL, false, 'بضم الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '102_sd_waqia:rawh'), '1', '313', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 214);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '102_sd_waqia:%';
