-- مولَّد بـ scripts/gen_farsh.py من data/farsh/106_sd_munafiqun_tahrim.json — لا يُحرَّر يدويًا
-- فرش المنافقين إلى التحريم من البدور الزاهرة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '320', '" خشب " أسكن الشين قنبل وأبو عمرو والكسائي وضمها غيرهم.', '106_sd_munafiqun_tahrim:khushub');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '321', '" لوّوا " خفف الواو الأولى نافع وروح وشددها الباقون ولا خلاف بينهم في تخفيف الواو الثانية.', '106_sd_munafiqun_tahrim:lawwaw');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '321', '" وأكن " قرأ أبو عمرو بزيادة واو بين الكاف والنون مع نصب النون وغيره بحذف الواو وإسكان النون.', '106_sd_munafiqun_tahrim:akun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '321', '" بما تعملون " قرأ شعبة بياء الغيبة وغيره بتاء الخطاب.', '106_sd_munafiqun_tahrim:tamalun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '321', '" رسلهم " أسكن السين البصري وضمها غيره.', '106_sd_munafiqun_tahrim:rusuluhum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '321', '" يجمعكم " قرأ يعقوب بالنون وغيره بالياء التحتية.', '106_sd_munafiqun_tahrim:yajmaukum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '321', '" يكفر. ويدخله " قرأ المدنيان والشامي بالنون في الفعلين والباقون بالياء التحتية فيهما.', '106_sd_munafiqun_tahrim:nukaffir');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '321', '" يضاعفه " قرأ ابن كثير وابن عامر ويعقوب نحذف الألف وتشديد العين غيرهم بإثبات الألف وتخفيف العين.', '106_sd_munafiqun_tahrim:yudaifhu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '322', '" مبينة " فتح الياء ابن كثير وشعبة وكسرها غيرهما.', '106_sd_munafiqun_tahrim:mubayyina');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '322', '" بالغ أمره " قرأ حفص بحذف تنوين بالغ وخفض راء أمره وغيره بالتنوين ونصب راء أمره.', '106_sd_munafiqun_tahrim:baligh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '322', '" واللائي معا " تقدم الكلام عليه مبسوطا في سورة الأحزاب.', '106_sd_munafiqun_tahrim:allai');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '322', '" من أمره يسرا، بعد عسر يسرا " ضم السين في الجميع أبو جعفر وأسكنها غيره كذلك.', '106_sd_munafiqun_tahrim:yusr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '322', '" وجدكم " قرأ روح بكسر الواو وغيره بضمها.', '106_sd_munafiqun_tahrim:wujd');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '322', '" نكرا " قرأ المكي والبصري وهشام وحفص والأخوان وخلف بإسكان الكاف وغيرهم بضمها.', '106_sd_munafiqun_tahrim:nukr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '322', '" مبينات " فتح الياء المدنيان والمكي والبصريان وشعبة وكسرها غيرهم.', '106_sd_munafiqun_tahrim:mubayyinat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '322', '" يدخله " قرأ المدنيان والشامي بالنون وغيرهم بالياء التحتية.', '106_sd_munafiqun_tahrim:nudkhil');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '323', '" عرف " قرأ الكسائي بتخفيف الراء وغيره بتشديدها.', '106_sd_munafiqun_tahrim:arrafa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '323', '" تظاهرا " قرأ الكوفيون بتخفيف الظاء والباقون بتشديدها.', '106_sd_munafiqun_tahrim:tazahara');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '323', '" وجبريل " قرأ المدنيان والبصريان والشامي وحفص بكسر الجيم والراء وبعد الراء ياء ساكنة وبعدها اللام والمكي كذلك إلا إنه يفتح الجيم، وشعبة بفتح الجيم والراء وبعدها همزة مكسورة وبعد الهمزة اللام، والأخوان وخلف مثله لكنهم يزيدون ياء ساكنة بين الهمزة واللام.', '106_sd_munafiqun_tahrim:jibril');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '323', '" يبدله " قرأ المدنيان والبصري بفتح الباء وتشديد الدال وغيرهم بإسكان الباء وتخفيف الدال.', '106_sd_munafiqun_tahrim:yubdil');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '323', '" نصوحا " ضم النون شعبة وفتحها غيره.', '106_sd_munafiqun_tahrim:nasuh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '323', '" وكتبه " قرأ حفص والبصريان بضم الكاف والتاء على الجمع، والباقون بكسر الكاف وفتح التاء وألف بعدها على الإفراد.', '106_sd_munafiqun_tahrim:kutubih');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 1073, 'وَخَفَّ لَوَوْا إِلْفاً بِمَا يَعْمَلُونَ صِفْ', 'أَكُونَ بِوَاوٍ وَانْصِبُوا الْجَزْمَ حُفَّلَا', '[{"ramz": "ا", "persons": ["نافع"]}, {"ramz": "ص", "persons": ["شعبة"]}, {"ramz": "ح", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 1074, 'وَبَالِغُ لاَ تَنْوِينَ مَعْ خَفْضِ أَمْرِهِ', 'لِحَفْصٍ وَبِالتَّخَّفِيفِ عَرَّفَ رُفِّلَا', '[{"ramz": "حفص", "persons": ["حفص"]}, {"ramz": "ر", "persons": ["الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 1075, 'وَضَمَّ نَصُوحاً شُعْبَةٌ مِنْ تَفَوُّتٍ', 'عَلَى الْقَصْرِ وَالتَّشْدِيدِ شَقَّ تَهَلُّلَا', '[{"ramz": "شعبة", "persons": ["شعبة"]}, {"ramz": "ش", "persons": ["حمزة", "الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 76, 'وَنُذْرًا وَنُكْرًا رُسْلُنَا خُشْبُ سُبْلَنَا', 'حِمًا عُذْرًا اَوْ يَا قُرْبَةٌ سَكَّنَ الْمَلَا', '[{"ramz": "ح", "persons": ["يعقوب"]}, {"ramz": "ي", "persons": ["روح"]}, {"ramz": "ا", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 219, 'وَيَجْمَعُكُمْ نُوْنٌ حِمًى وُجْدِ كَسْرُ يَا', 'تَفَاوُتِ فِدْ تَدْعُونَ فِي تَدَّعُوا حُلَى', '[{"ramz": "ح", "persons": ["يعقوب"]}, {"ramz": "ي", "persons": ["روح"]}, {"ramz": "ف", "persons": ["خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 63:4:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:4:10') AND text = hafs_text('63:4:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:4:10'), hafs_text('63:4:10'), 'farsh', NULL, true, 'بضم الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:khushub'), '1', '320', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 76);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:4:10') AND text = 'خُشۡبࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:4:10'), 'خُشۡبࣱ', 'farsh', NULL, false, 'بإسكان الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:khushub'), '1', '320', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1072);

-- 63:5:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:5:9') AND text = hafs_text('63:5:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:5:9'), hafs_text('63:5:9'), 'farsh', NULL, true, 'بتشديد الواو الأولى' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:lawwaw'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 218);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:5:9') AND text = 'لَوَوۡاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:5:9'), 'لَوَوۡاْ', 'farsh', NULL, false, 'بتخفيف الواو الأولى' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:lawwaw'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1073) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 218);

-- 63:10:19
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:10:19') AND text = hafs_text('63:10:19') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:10:19'), hafs_text('63:10:19'), 'farsh', NULL, true, 'بحذف الواو وجزم النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:akun'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 218);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:10:19') AND text = 'وَأَكُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:10:19'), 'وَأَكُونَ', 'farsh', NULL, false, 'بواو بين الكاف والنون ونصب النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:akun'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1073);

-- 63:11:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:11:11') AND text = hafs_text('63:11:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:11:11'), hafs_text('63:11:11'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:tamalun'), '1', '321', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:11:11') AND text = 'يَعۡمَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:11:11'), 'يَعۡمَلُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:tamalun'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1073);

-- 64:6:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:6:5') AND text = hafs_text('64:6:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:6:5'), hafs_text('64:6:5'), 'farsh', NULL, true, 'بضم السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:rusuluhum'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:6:5') AND text = 'رُسۡلُهُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:6:5'), 'رُسۡلُهُم', 'farsh', NULL, false, 'بإسكان السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:rusuluhum'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 616);

-- 64:9:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:9:2') AND text = hafs_text('64:9:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:9:2'), hafs_text('64:9:2'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yajmaukum'), '1', '321', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:9:2') AND text = 'نَجۡمَعُكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:9:2'), 'نَجۡمَعُكُمۡ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yajmaukum'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 219);

-- 64:9:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:9:13') AND text = hafs_text('64:9:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:9:13'), hafs_text('64:9:13'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nukaffir'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:9:13') AND text = 'نُكَفِّرۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:9:13'), 'نُكَفِّرۡ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nukaffir'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 592);

-- 64:9:16
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:9:16') AND text = hafs_text('64:9:16') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:9:16'), hafs_text('64:9:16'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nukaffir'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:9:16') AND text = 'وَنُدۡخِلۡهُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:9:16'), 'وَنُدۡخِلۡهُ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nukaffir'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 592);

-- 64:17:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:17:6') AND text = hafs_text('64:17:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:17:6'), hafs_text('64:17:6'), 'farsh', NULL, true, 'بالألف وتخفيف العين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yudaifhu'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:17:6') AND text = 'يُضَعِّفۡهُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:17:6'), 'يُضَعِّفۡهُ', 'farsh', NULL, false, 'بحذف الألف وتشديد العين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yudaifhu'), '1', '321', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 81);

-- 65:1:23
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:1:23') AND text = hafs_text('65:1:23') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:1:23'), hafs_text('65:1:23'), 'farsh', NULL, true, 'بكسر الياء المشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:mubayyina'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:1:23') AND text = 'مُّبَيَّنَةࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:1:23'), 'مُّبَيَّنَةࣲ', 'farsh', NULL, false, 'بفتح الياء المشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:mubayyina'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 595);

-- 65:3:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:3:14') AND text = hafs_text('65:3:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:3:14'), hafs_text('65:3:14'), 'farsh', NULL, true, 'بلا تنوين وخفض أمره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:baligh'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1074);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:3:14') AND text = 'بَٰلِغࣱ أَمۡرَهُۥۚ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:3:14'), 'بَٰلِغࣱ أَمۡرَهُۥۚ', 'farsh', NULL, false, 'بالتنوين ونصب أمره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:baligh'), '1', '322', v.n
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
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 65:3:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:3:15') AND text = hafs_text('65:3:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:3:15'), hafs_text('65:3:15'), 'farsh', NULL, true, 'بلا تنوين وخفض أمره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:baligh'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1074);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:3:15') AND text = 'بَٰلِغࣱ أَمۡرَهُۥۚ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:3:15'), 'بَٰلِغࣱ أَمۡرَهُۥۚ', 'farsh', NULL, false, 'بالتنوين ونصب أمره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:baligh'), '1', '322', v.n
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
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 65:4:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:1') AND text = hafs_text('65:4:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:1'), hafs_text('65:4:1'), 'farsh', NULL, true, 'بهمزة مكسورة بعدها ياء ساكنة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:allai'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 965);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:1') AND text = 'وَٱلَّٰٓءِ' AND is_hafs = false AND description = 'بهمزة مكسورة بلا ياء' ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:1'), 'وَٱلَّٰٓءِ', 'farsh', NULL, false, 'بهمزة مكسورة بلا ياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:allai'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, false, NULL::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 966);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:1') AND text = 'وَٱلَّٰٓءِ' AND is_hafs = false AND description = 'بتسهيل الهمزة بين بين بلا ياء' ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:1'), 'وَٱلَّٰٓءِ', 'farsh', NULL, false, 'بتسهيل الهمزة بين بين بلا ياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:allai'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, false, 'مع المد والقصر'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'مع المد والقصر'::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'مع المد والقصر'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, true, 'مع المد والقصر'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 966);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:1') AND text = 'وَٱلَّٰيۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:1'), 'وَٱلَّٰيۡ', 'farsh', NULL, false, 'بإبدال الهمزة ياء ساكنة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:allai'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'مع المد المشبع للساكنين'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, true, 'مع المد المشبع للساكنين'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 965);

-- 65:4:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:12') AND text = hafs_text('65:4:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:12'), hafs_text('65:4:12'), 'farsh', NULL, true, 'بهمزة مكسورة بعدها ياء ساكنة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:allai'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 965);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:12') AND text = 'وَٱلَّٰٓءِ' AND is_hafs = false AND description = 'بهمزة مكسورة بلا ياء' ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:12'), 'وَٱلَّٰٓءِ', 'farsh', NULL, false, 'بهمزة مكسورة بلا ياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:allai'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, false, NULL::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 966);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:12') AND text = 'وَٱلَّٰٓءِ' AND is_hafs = false AND description = 'بتسهيل الهمزة بين بين بلا ياء' ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:12'), 'وَٱلَّٰٓءِ', 'farsh', NULL, false, 'بتسهيل الهمزة بين بين بلا ياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:allai'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, false, 'مع المد والقصر'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'مع المد والقصر'::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'مع المد والقصر'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, true, 'مع المد والقصر'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 966);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:12') AND text = 'وَٱلَّٰيۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:12'), 'وَٱلَّٰيۡ', 'farsh', NULL, false, 'بإبدال الهمزة ياء ساكنة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:allai'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'مع المد المشبع للساكنين'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, true, 'مع المد المشبع للساكنين'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 965);

-- 65:4:28
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:28') AND text = hafs_text('65:4:28') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:28'), hafs_text('65:4:28'), 'farsh', NULL, true, 'بإسكان السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yusr'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:4:28') AND text = 'يُسُرࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:4:28'), 'يُسُرࣰا', 'farsh', NULL, false, 'بضم السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yusr'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 74);

-- 65:6:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:6:6') AND text = hafs_text('65:6:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:6:6'), hafs_text('65:6:6'), 'farsh', NULL, true, 'بضم الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:wujd'), '1', '322', v.n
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
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:6:6') AND text = 'وِجۡدِكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:6:6'), 'وِجۡدِكُمۡ', 'farsh', NULL, false, 'بكسر الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:wujd'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 219);

-- 65:7:24
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:7:24') AND text = hafs_text('65:7:24') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:7:24'), hafs_text('65:7:24'), 'farsh', NULL, true, 'بإسكان السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yusr'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:7:24') AND text = 'عُسُرࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:7:24'), 'عُسُرࣲ', 'farsh', NULL, false, 'بضم السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yusr'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 74);

-- 65:7:25
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:7:25') AND text = hafs_text('65:7:25') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:7:25'), hafs_text('65:7:25'), 'farsh', NULL, true, 'بإسكان السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yusr'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:7:25') AND text = 'يُسُرࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:7:25'), 'يُسُرࣰا', 'farsh', NULL, false, 'بضم السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yusr'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 74);

-- 65:8:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:8:14') AND text = hafs_text('65:8:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:8:14'), hafs_text('65:8:14'), 'farsh', NULL, true, 'بإسكان الكاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nukr'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 618);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:8:14') AND text = 'نُّكُرࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:8:14'), 'نُّكُرࣰا', 'farsh', NULL, false, 'بضم الكاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nukr'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 76);

-- 65:11:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:11:6') AND text = hafs_text('65:11:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:11:6'), hafs_text('65:11:6'), 'farsh', NULL, true, 'بكسر الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:mubayyinat'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 595);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:11:6') AND text = 'مُبَيَّنَٰتࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:11:6'), 'مُبَيَّنَٰتࣲ', 'farsh', NULL, false, 'بفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:mubayyinat'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 65:11:21
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:11:21') AND text = hafs_text('65:11:21') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:11:21'), hafs_text('65:11:21'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nudkhil'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:11:21') AND text = 'نُدۡخِلۡهُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:11:21'), 'نُدۡخِلۡهُ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nudkhil'), '1', '322', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 592);

-- 66:3:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:3:14') AND text = hafs_text('66:3:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:3:14'), hafs_text('66:3:14'), 'farsh', NULL, true, 'بتشديد الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:arrafa'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:3:14') AND text = 'عَرَفَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:3:14'), 'عَرَفَ', 'farsh', NULL, false, 'بتخفيف الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:arrafa'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1074);

-- 66:4:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:4:9') AND text = hafs_text('66:4:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:4:9'), hafs_text('66:4:9'), 'farsh', NULL, true, 'بتخفيف الظاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:tazahara'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 465);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:4:9') AND text = 'تَظَّٰهَرَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:4:9'), 'تَظَّٰهَرَا', 'farsh', NULL, false, 'بتشديد الظاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:tazahara'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 66:4:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:4:15') AND text = hafs_text('66:4:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:4:15'), hafs_text('66:4:15'), 'farsh', NULL, true, 'بكسر الجيم والراء بلا همزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:jibril'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:4:15') AND text = 'وَجَبۡرِيلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:4:15'), 'وَجَبۡرِيلُ', 'farsh', NULL, false, 'بفتح الجيم وكسر الراء بلا همزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:jibril'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 472);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:4:15') AND text = 'وَجَبۡرَئِلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:4:15'), 'وَجَبۡرَئِلُ', 'farsh', NULL, false, 'بفتح الجيم والراء وبعدها همزة مكسورة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:jibril'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 471) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 472);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:4:15') AND text = 'وَجَبۡرَئِيلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:4:15'), 'وَجَبۡرَئِيلُ', 'farsh', NULL, false, 'بفتح الجيم والراء وهمزة مكسورة بعدها ياء ساكنة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:jibril'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 471);

-- 66:5:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:5:6') AND text = hafs_text('66:5:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:5:6'), hafs_text('66:5:6'), 'farsh', NULL, true, 'بإسكان الباء وتخفيف الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yubdil'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 848) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 151);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:5:6') AND text = 'يُبَدِّلَهُۥٓ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:5:6'), 'يُبَدِّلَهُۥٓ', 'farsh', NULL, false, 'بفتح الباء وتشديد الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:yubdil'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

-- 66:8:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:8:8') AND text = hafs_text('66:8:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:8:8'), hafs_text('66:8:8'), 'farsh', NULL, true, 'بفتح النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nasuh'), '1', '323', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:8:8') AND text = 'نُّصُوحًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:8:8'), 'نُّصُوحًا', 'farsh', NULL, false, 'بضم النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:nasuh'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 1075);

-- 66:12:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:12:14') AND text = hafs_text('66:12:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:12:14'), hafs_text('66:12:14'), 'farsh', NULL, true, 'بضم الكاف والتاء على الجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:kutubih'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 544);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:12:14') AND text = 'وَكِتَٰبِهِۦ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:12:14'), 'وَكِتَٰبِهِۦ', 'farsh', NULL, false, 'بكسر الكاف وفتح التاء وألف على الإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '106_sd_munafiqun_tahrim:kutubih'), '1', '323', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '106_sd_munafiqun_tahrim:%';
