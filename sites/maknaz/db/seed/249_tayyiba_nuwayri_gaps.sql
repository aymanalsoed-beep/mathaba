-- مولَّد بـ scripts/gen_farsh.py من data/farsh/249_tayyiba_nuwayri_gaps.json — لا يُحرَّر يدويًا
-- الطيبة من شرح النويري: مواضع النشر المعلّقة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '466', 'يدعو كلقمان (حما) ... (صحب) ... وقرأ مدلول (حما) البصريان، و (صحب) [حمزة، والكسائى، وحفص وخلف] وأنّ ما يدعون من دونه أول موضعى الحج [٦٢] وفى لقمان [٣٠] بياء الغيب على أنه إخبار مناسبة ل يعبدون. والباقون بتاء الخطاب', '249_tayyiba_nuwayri_gaps:yadun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '472', 'ثقّل فرضنا (حبر) ... أى: قرأ الكل غير (حبر) وفرضنها [١] بتخفيف الراء ... وقرأ [ذو] (حبر) ابن كثير وأبو عمرو بتشديدها', '249_tayyiba_nuwayri_gaps:faradna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '483', 'وحذرون امدد (كفى) (ل) ى الخلف (م) ن ... وقرأ مدلول (كفا) الكوفيون و (من) ابن ذكوان: لجميع حذرون [٥٦] بألف بعد الحاء، واختلف عن ذى لام (لى) هشام: فروى الدجوانى عنه كذلك، وروى عنه الحلوانى بحذف الألف، وبه قرأ الباقون.', '249_tayyiba_nuwayri_gaps:hadhirun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '483-484', 'خلق فاضمم حرّكا ... بالضّم (ن) ل (إ) ذ ك) م (فتى) ... وقرأ ذو نون (نل) عاصم، وألف (إذ) نافع، وكاف (كم) ابن عامر، و (فتى) حمزة، وخلف: إنّ هذآ إلّا خلق [١٣٧] بضم الخاء واللام ... والباقون بفتح الخاء', '249_tayyiba_nuwayri_gaps:khuluq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '496', 'عنهم يصدر (ح) ن ... (ث) ب (ك) م بفتح الضّمّ والكسر يضمّ', '249_tayyiba_nuwayri_gaps:yasdur');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '525', 'ننكسه ضمّ حرّك اشدد كسر ضم ... (ن) ل (ف) ز ... أى: قرأ ذو نون (نل) عاصم وفاء (فز) حمزة: ننكّسه فى الخلق [يس: ٦٨] بضم الأول وفتح الثانى وتشديد الثالث', '249_tayyiba_nuwayri_gaps:nunakkis');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '539-540', 'زد تأمرونى النّون (م) ن خلف (ل) با ... و (عمّ) خفّه ... أى: قرأ ذو لام (لبا) هشام: أفغير الله تأمروننى [الزمر: ٦٤] بزيادة نون ... والباقون بحذفها. واختلف فيها عن ذى ميم (من) ابن ذكوان: فروى بكر بن شاذان عن زيد عن الرملى عن الصورى عن ابن ذكوان- بنون واحدة مخففة ... وروى سائر الرواة عن زيد، والرملى، والصورى، والأخفش- بنونين ... وقرأ [ذو] (عم) المدنيان وابن عامر- بتخفيف النون، والباقون بتشديدها ... تأمرونى أعبد فتحها المدنيان وابن كثير', '249_tayyiba_nuwayri_gaps:tamuruni');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '472', 'وأما فى الحديد [٢٧]، [فاتفق] عن البزى على إسكانها، واختلف عن قنبل: فروى عنه ابن مجاهد إسكان الهمزة كالجماعة، وروى عنه ابن شنبوذ فتح الهمزة وألف بعدها', '249_tayyiba_nuwayri_gaps:rafa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '561-562', '(د) م آنفا خلف (هـ) دا ... واختلف عن ذى هاء (هدى) البزى فى آنفا [١٦] ... نعم، روى سبط القصر من طريق النقاش عن أبى ربيعة عن البزى. ورواه ابن سوار عن ابن فرح عن البزى. ورواه ابن مجاهد عن مطر بن محمد عن البزى. ... وروى ابن الحباب وسائر أصحاب البزى عنه المد.', '249_tayyiba_nuwayri_gaps:anifa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '590', 'وكتابه أجمعوا (حما) عطف ... وقرأ ذو (حما) البصريان، وعين (عطف)؛ حفص: بكلمت ربّها وكتبه [١٢] بالجمع، والباقون بالتوحيد', '249_tayyiba_nuwayri_gaps:kutubihi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '610', 'نافرة امدد (صحبة) (غ) ث و (ت) رى ... قرأ مدلول (صحبة) حمزة، وعلى، وأبو بكر، وخلف، وغين (غث) رويس: عظاما ناخرة [١١] بألف بعد النون، والباقون بلا ألف ... أى: أن ذا تاء (ترى) دورى الكسائى خير فيها', '249_tayyiba_nuwayri_gaps:nakhira');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '614', 'تعرف جهّل نضرة الرفع (ثوى) ... أى: قرأ مدلول (ثوى) أبو جعفر، ويعقوب: تعرف فى وجوههم [٢٤] بضم التاء، وفتح الراء على البناء للمفعول، ورفع نضرة [٢٤] على النيابة عن الفاعل. والباقون بفتح التاء، وكسر الراء على البناء للفاعل ونصب نضرة على المفعولية.', '249_tayyiba_nuwayri_gaps:turaf');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '491', 'وعلى سؤقه بسورة الفتح [٢٩] بهمزة ساكنة بعد السين ... وعن قنبل أيضا إثبات واو بعد الهمزة فى بالسئوق [ص: ٣٣] وعلى سئوقه. قال الهذلى: [وهى طريق] ابن بكار عن ابن مجاهد، [والسامرى عن ابن شنبوذ', '249_tayyiba_nuwayri_gaps:suq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '1', '309-310', 'المصيطرون (ض) ر ... (ق) الخلف مع مصيطر والسّين (ل) ى ... وفيهما الخلف (ز) كى (ع) ن (م) لى ... أى: قرأ ذو ضاد (ضر) خلف فى البيت المتلو بلا خلاف عنه: الْمُصَيْطِرُونَ [الطور: ٣٧]، وبِمُصَيْطِرٍ بالغاشية [٢٢] بالإشمام. واختلف عن ذى قاف (ق) خلاد ... وقرأهما بالسين ذو لام (لى) هشام، واختلف فيهما عن ذى زاى (زكى) وعين (عن) وميم (ملى) قنبل وحفص وابن ذكوان', '249_tayyiba_nuwayri_gaps:musaytir');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '627', 'والنافثات عن رويس الخلف تم ... واختلف عن رويس فى النّفثت فى العقد [٤]: فروى النخاس عن التمار عنه من طريق الكارزينى، والجوهرى عن التمار النافثات ... وروى باقى أصحاب التمار عنه عن رويس النّفّثت، وبه قرأ الباقون.', '249_tayyiba_nuwayri_gaps:naffathat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), '2', '528', 'بزينة نوّن (ف) دا (ن) ل بعد (ص) ف ... فانصب ... أى: قرأ ذو فاء (فدا) حمزة ونون (نل) عاصم: [بزينة [الصافات: ٦] بالتنوين] وغيرهما بغيره. وذو صاد (صف) شعبة: الكواكب [الصافات: ٦] بالنصب، وغيره بالجر', '249_tayyiba_nuwayri_gaps:zina');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 115, 'قِ الْخُلْفَ مَعْ مُصَيْطِرٍ وَالسِّينُ لِي', 'وَفِيهِما الْخُلْفُ زَكِيٌّ عَنْ مَلِي', '[{"ramz": "قالخلف", "persons": ["خلاد"]}, {"ramz": "لى", "persons": ["هشام"]}, {"ramz": "زكى", "persons": ["قنبل"], "khulf": true}, {"ramz": "عن", "persons": ["حفص"]}, {"ramz": "ملى", "persons": ["ابن ذكوان"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 895, 'زِدْ تَأْمُرُونِي النُّونَ مِنْ خُلْفٍ لِبَا', 'وَعَمَّ خِفُّهُ وَفِيهَا والنَّبَا', '[{"ramz": "من", "persons": ["ابن ذكوان"], "khulf": true}, {"ramz": "لبا", "persons": ["هشام"]}, {"ramz": "عم", "persons": ["نافع", "أبو جعفر", "ابن عامر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 22:62:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('22:62:8') AND text = hafs_text('22:62:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('22:62:8'), hafs_text('22:62:8'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:yadun'), '2', '466', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('22:62:8') AND text = 'تَدۡعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('22:62:8'), 'تَدۡعُونَ', 'farsh', NULL, false, 'بالتاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:yadun'), '2', '466', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 800);

-- 31:30:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:30:8') AND text = hafs_text('31:30:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:30:8'), hafs_text('31:30:8'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:yadun'), '2', '466', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:30:8') AND text = 'تَدۡعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:30:8'), 'تَدۡعُونَ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:yadun'), '2', '466', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 800);

-- 24:1:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('24:1:3') AND text = hafs_text('24:1:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('24:1:3'), hafs_text('24:1:3'), 'farsh', NULL, true, 'بتخفيف الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:faradna'), '2', '472', v.n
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
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('24:1:3') AND text = 'وَفَرَّضۡنَٰهَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('24:1:3'), 'وَفَرَّضۡنَٰهَا', 'farsh', NULL, false, 'بتشديد الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:faradna'), '2', '472', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 809);

-- 26:56:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('26:56:3') AND text = hafs_text('26:56:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('26:56:3'), hafs_text('26:56:3'), 'farsh', NULL, true, 'بألف بعد الحاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:hadhirun'), '2', '483', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الداجوني'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('26:56:3') AND text = 'حَذِرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('26:56:3'), 'حَذِرُونَ', 'farsh', NULL, false, 'بحذف الألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:hadhirun'), '2', '483', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الحلواني'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 824);

-- 26:137:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('26:137:4') AND text = hafs_text('26:137:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('26:137:4'), hafs_text('26:137:4'), 'farsh', NULL, true, 'بضم الخاء واللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:khuluq'), '2', '483-484', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('26:137:4') AND text = 'خَلۡقُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('26:137:4'), 'خَلۡقُ', 'farsh', NULL, false, 'بفتح الخاء وإسكان اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:khuluq'), '2', '483-484', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 825);

-- 28:23:23
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:23:23') AND text = hafs_text('28:23:23') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:23:23'), hafs_text('28:23:23'), 'farsh', NULL, true, 'بضم الياء وكسر الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:yasdur'), '2', '496', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:23:23') AND text = 'يَصۡدُرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:23:23'), 'يَصۡدُرَ', 'farsh', NULL, false, 'بفتح الياء وضم الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:yasdur'), '2', '496', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 837);

-- 36:68:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:68:3') AND text = hafs_text('36:68:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:68:3'), hafs_text('36:68:3'), 'farsh', NULL, true, 'بضم النون الأولى وفتح الثانية وكسر الكاف مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:nunakkis'), '2', '525', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:68:3') AND text = 'نَنۡكُسۡهُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:68:3'), 'نَنۡكُسۡهُ', 'farsh', NULL, false, 'بفتح النون الأولى وإسكان الثانية وضم الكاف مخففة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:nunakkis'), '2', '525', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 880);

-- 39:64:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('39:64:4') AND text = hafs_text('39:64:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('39:64:4'), hafs_text('39:64:4'), 'farsh', NULL, true, 'بنون مشددة وإسكان الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:tamuruni'), '2', '539-540', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('39:64:4') AND text = 'تَأۡمُرُونِّيَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('39:64:4'), 'تَأۡمُرُونِّيَ', 'farsh', NULL, false, 'بنون مشددة وفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:tamuruni'), '2', '539-540', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 895);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('39:64:4') AND text = 'تَأۡمُرُونِيَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('39:64:4'), 'تَأۡمُرُونِيَ', 'farsh', NULL, false, 'بنون واحدة مخففة وفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:tamuruni'), '2', '539-540', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 895);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('39:64:4') AND text = 'تَأۡمُرُونَنِي' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('39:64:4'), 'تَأۡمُرُونَنِي', 'farsh', NULL, false, 'بنونين مخففتين وإسكان الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:tamuruni'), '2', '539-540', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, 'لابن ذكوان من رواية سائر الرواة عن زيد والرملي والصوري والأخفش'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية سائر الرواة عن زيد والرملي والصوري والأخفش'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 895);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('39:64:4') AND text = 'تَأۡمُرُونِي' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('39:64:4'), 'تَأۡمُرُونِي', 'farsh', NULL, false, 'بنون واحدة مخففة وإسكان الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:tamuruni'), '2', '539-540', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية بكر بن شاذان عن زيد عن الرملي عن الصوري، والخبازي عن الشذائي عن الرملي، وسلامة عن الأخفش'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 895);

-- 57:27:17
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:27:17') AND text = hafs_text('57:27:17') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:27:17'), hafs_text('57:27:17'), 'farsh', NULL, true, 'بإسكان الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:rafa'), '2', '472', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من رواية ابن مجاهد'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:27:17') AND text = 'رَءَافَةࣰ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:27:17'), 'رَءَافَةࣰ', 'farsh', NULL, false, 'بفتح الهمزة وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:rafa'), '2', '472', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من رواية ابن شنبوذ'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 809) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 810);

-- 47:16:16
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:16:16') AND text = hafs_text('47:16:16') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:16:16'), hafs_text('47:16:16'), 'farsh', NULL, true, 'بمد الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:anifa'), '2', '561-562', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب وسائر أصحابه'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:16:16') AND text = 'أَنِفًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:16:16'), 'أَنِفًا', 'farsh', NULL, false, 'بقصر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:anifa'), '2', '561-562', v.n
       FROM w CROSS JOIN (VALUES
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'للبزي من طريق النقاش عن أبي ربيعة (سبط الخياط)، وابن فرح (ابن سوار)، ومطر بن محمد (ابن مجاهد)'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 922);

-- 66:12:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:12:14') AND text = hafs_text('66:12:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:12:14'), hafs_text('66:12:14'), 'farsh', NULL, true, 'بضم الكاف والتاء على الجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:kutubihi'), '2', '590', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:12:14') AND text = 'وَكِتَٰبِهِۦ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:12:14'), 'وَكِتَٰبِهِۦ', 'farsh', NULL, false, 'بكسر الكاف وفتح التاء وألف على الإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:kutubihi'), '2', '590', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 955);

-- 79:11:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('79:11:4') AND text = hafs_text('79:11:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('79:11:4'), hafs_text('79:11:4'), 'farsh', NULL, true, 'بغير ألف بعد النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:nakhira'), '2', '610', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), NULL::int, true, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('79:11:4') AND text = 'نَّاخِرَةٗ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('79:11:4'), 'نَّاخِرَةٗ', 'farsh', NULL, false, 'بألف بعد النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:nakhira'), '2', '610', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), NULL::int, true, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الدوري عن الكسائي مخيَّر فيها'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 980);

-- 83:24:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('83:24:1') AND text = hafs_text('83:24:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('83:24:1'), hafs_text('83:24:1'), 'farsh', NULL, true, 'بفتح التاء وكسر الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:turaf'), '2', '614', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('83:24:1') AND text = 'تُعۡرَفُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('83:24:1'), 'تُعۡرَفُ', 'farsh', NULL, false, 'بضم التاء وفتح الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:turaf'), '2', '614', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 986);

-- 83:24:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('83:24:4') AND text = hafs_text('83:24:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('83:24:4'), hafs_text('83:24:4'), 'farsh', NULL, true, 'بنصب التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:turaf'), '2', '614', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('83:24:4') AND text = 'نَضۡرَةُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('83:24:4'), 'نَضۡرَةُ', 'farsh', NULL, false, 'برفع التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:turaf'), '2', '614', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 986);

-- 38:33:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:33:5') AND text = hafs_text('38:33:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:33:5'), hafs_text('38:33:5'), 'farsh', NULL, true, 'بغير همز' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:suq'), '2', '491', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:33:5') AND text = 'بِٱلسُّؤۡقِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:33:5'), 'بِٱلسُّؤۡقِ', 'farsh', NULL, false, 'بهمزة ساكنة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:suq'), '2', '491', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من غير طريق ابن بكار عن ابن مجاهد والسامري عن ابن شنبوذ'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 831) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 832);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:33:5') AND text = 'بِٱلسُّؤُوقِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:33:5'), 'بِٱلسُّؤُوقِ', 'farsh', NULL, false, 'بهمزة مضمومة بعدها واو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:suq'), '2', '491', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من طريق ابن بكار عن ابن مجاهد والسامري عن ابن شنبوذ (الهذلي)'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 831) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 832);

-- 48:29:39
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:29:39') AND text = hafs_text('48:29:39') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:29:39'), hafs_text('48:29:39'), 'farsh', NULL, true, 'بواو ساكنة بلا همز' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:suq'), '2', '491', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:29:39') AND text = 'سُؤۡقِهِۦ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:29:39'), 'سُؤۡقِهِۦ', 'farsh', NULL, false, 'بهمزة ساكنة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:suq'), '2', '491', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من غير طريق ابن بكار عن ابن مجاهد والسامري عن ابن شنبوذ'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 831) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 832);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:29:39') AND text = 'سُؤُوقِهِۦ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:29:39'), 'سُؤُوقِهِۦ', 'farsh', NULL, false, 'بهمزة مضمومة بعدها واو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:suq'), '2', '491', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من طريق ابن بكار عن ابن مجاهد والسامري عن ابن شنبوذ (الهذلي)'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 831) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 832);

-- 52:37:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:37:7') AND text = hafs_text('52:37:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:37:7'), hafs_text('52:37:7'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:musaytir'), '1', '309-310', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, false, NULL::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, NULL::text),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), NULL::int, true, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:37:7') AND text = 'ٱلۡمُسَيۡطِرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:37:7'), 'ٱلۡمُسَيۡطِرُونَ', 'farsh', NULL, false, 'بالسين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:musaytir'), '1', '309-310', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 115);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:37:7') AND text = hafs_text('52:37:7') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:37:7'), hafs_text('52:37:7'), 'farsh', NULL, false, 'بإشمام الصاد زايًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:musaytir'), '1', '309-310', v.n
       FROM w CROSS JOIN (VALUES
         (person('خلف'), riwaya('حمزة', 'خلف'), NULL::int, false, 'والإشمام لخلاد رواية جمهور المشارقة والمغاربة'::text),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), NULL::int, true, 'والإشمام لخلاد رواية جمهور المشارقة والمغاربة'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 115);

-- 88:22:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('88:22:3') AND text = hafs_text('88:22:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('88:22:3'), hafs_text('88:22:3'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:musaytir'), '1', '309-310', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, false, NULL::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, NULL::text),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), NULL::int, true, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('88:22:3') AND text = 'بِمُسَيۡطِرٍ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('88:22:3'), 'بِمُسَيۡطِرٍ', 'farsh', NULL, false, 'بالسين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:musaytir'), '1', '309-310', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 115);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('88:22:3') AND text = hafs_text('88:22:3') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('88:22:3'), hafs_text('88:22:3'), 'farsh', NULL, false, 'بإشمام الصاد زايًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:musaytir'), '1', '309-310', v.n
       FROM w CROSS JOIN (VALUES
         (person('خلف'), riwaya('حمزة', 'خلف'), NULL::int, false, 'والإشمام لخلاد رواية جمهور المشارقة والمغاربة'::text),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), NULL::int, true, 'والإشمام لخلاد رواية جمهور المشارقة والمغاربة'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 115);

-- 113:4:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('113:4:3') AND text = hafs_text('113:4:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('113:4:3'), hafs_text('113:4:3'), 'farsh', NULL, true, 'بتشديد الفاء وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:naffathat'), '2', '627', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لرويس من رواية باقي أصحاب التمار'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('113:4:3') AND text = 'ٱلنَّٰفِثَٰتِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('113:4:3'), 'ٱلنَّٰفِثَٰتِ', 'farsh', NULL, false, 'بألف بعد النون وكسر الفاء مخففة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:naffathat'), '2', '627', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'لرويس من رواية النخاس عن التمار من طريق الكارزيني، والجوهري عن التمار'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 999);

-- 37:6:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:6:5') AND text = hafs_text('37:6:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:6:5'), hafs_text('37:6:5'), 'farsh', NULL, true, 'بتنوين زينة وجر الكواكب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:zina'), '2', '528', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:6:5') AND text = 'بِزِينَةٍ ٱلۡكَوَاكِبَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:6:5'), 'بِزِينَةٍ ٱلۡكَوَاكِبَ', 'farsh', NULL, false, 'بتنوين زينة ونصب الكواكب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:zina'), '2', '528', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 882);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:6:5') AND text = 'بِزِينَةِ ٱلۡكَوَاكِبِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:6:5'), 'بِزِينَةِ ٱلۡكَوَاكِبِ', 'farsh', NULL, false, 'بترك التنوين وجر الكواكب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:zina'), '2', '528', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 882);

-- 37:6:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:6:6') AND text = hafs_text('37:6:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:6:6'), hafs_text('37:6:6'), 'farsh', NULL, true, 'بتنوين زينة وجر الكواكب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:zina'), '2', '528', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:6:6') AND text = 'بِزِينَةٍ ٱلۡكَوَاكِبَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:6:6'), 'بِزِينَةٍ ٱلۡكَوَاكِبَ', 'farsh', NULL, false, 'بتنوين زينة ونصب الكواكب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:zina'), '2', '528', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 882);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:6:6') AND text = 'بِزِينَةِ ٱلۡكَوَاكِبِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:6:6'), 'بِزِينَةِ ٱلۡكَوَاكِبِ', 'farsh', NULL, false, 'بترك التنوين وجر الكواكب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'شرح النويري على الطيبة'), (SELECT id FROM source_texts WHERE notes = '249_tayyiba_nuwayri_gaps:zina'), '2', '528', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 882);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '249_tayyiba_nuwayri_gaps:%';
