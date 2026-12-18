-- مولَّد بـ scripts/gen_waqf.py من data/waqf/720_shinqiti_tafsil_1.json — لا يُحرَّر يدويًا
-- أثر القراءات في الوقف والابتداء (١٢): المواضع المفصّلة، آل عمران إلى النحل — ترجيح محمود الشنقيطي
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;


INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '164', 'والذي يترجَّح - والعلم عند الله تعالى -: هو القول بالتفصيل الذي ذكره العمّانيّ - رحمه الله تعالى - نظرًا لما يعرف في قراءة نافع من طول المدود على تعددها، وصلة ميم الجمع', '720_shinqiti_tafsil_1:s1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '173', 'وأمّا من تعدّدت عنده جهة الكلام فله الوقف عند «طوعا وكرها» حيث وجَّه الفعل الأوّل للغائب وقرأ: «أفغير دين الله يبغون» ثم وجّه الكلامَ في الفعل الثاني للمخاطب فقرأ: «وإليه تُرجعون»', '720_shinqiti_tafsil_1:s2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '177', 'كما يترجّح في قراءة الخطاب ما ذهب إليه الجعبريُّ - رحمه الله تعالى - من تعلّق الحكم بجواز الوقف أو الوصل بسياق الآيات ... فلا يبقى ممكنًا غير الوقف', '720_shinqiti_tafsil_1:s3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '214-215', 'والذي يترجّح - والعلم عند الله تعالى - هو: أن يُراعى التفصيل المتعلّق بالخلاف في توجيه القراءتين وتأثيرهما في الوقف ... للقارئ الوقف عند «إنه لا يفلح الظالمون» على كلتا القراءتين بالياء وبالنون إن كانتا متعلقتين بما بعدهما', '720_shinqiti_tafsil_1:s4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '224', 'لم يجز الوقف عند «لأبيه» على قراءة الجمهور بالنصب «آزرَ» غير الجعبريّ', '720_shinqiti_tafsil_1:s5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '225', 'الوقف في قراءة يعقوب لا يشترط تقييده بتقدير؛ لأنّ الأصحّ في تقديريه حمله على النداء ... وهو وقفٌ جائزٌ لا يتم به المعنى والأَولى فيه الوصل', '720_shinqiti_tafsil_1:s6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '250', 'والذي يترجّح من ذلك - والعلم عند الله تعالى - استواء القراءتين في جواز الوقف وعدمه؛ لاستواء إعرابهما ومعناهما', '720_shinqiti_tafsil_1:s7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '257', 'والذي يترجّح من ذلك - والعلم عند الله تعالى - أنَّ من خفّف الياء فالوقف له جائزٌ وكذلك الوصل، وأمّا من شدّدها فحكم الوقف له على رأس الآية أو على «حقيق» يتعلّق بالتقدير الإعرابيّ الذي تُحمل عليه القراءة', '720_shinqiti_tafsil_1:s8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '260', 'والذي يترجّح - والعلم عند الله تعالى - هو: ما ذهب إليه ابن غلبون والدانيُّ من التفريق بين القراءات واختلاف الوقف بحسبها لما علّلاه به من اتصال الكلام باتحاد جهة صدوره في قراءةٍ وانقطاعه بتعدد الجهتين على القراءة الأخرى', '720_shinqiti_tafsil_1:s9');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '272', 'والذي يترجّح من ذلك - والعلم عند الله تعالى - هو: أنَّ القراءات الثلاث لا أثر لاختلافها على الوقف في الآية؛ وسبب ذلك تقارب معانيها', '720_shinqiti_tafsil_1:s10');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '298', 'والذي يترجّح من ذلك - والعلم عند الله تعالى - هو: ما ذهبا إليه من تأثير القراءات في الوقف، بالقيد الذي وضعه العمّانيّ - رحمه الله تعالى -؛ لأنّ إطلاق جواز الوقف في قراءة من يرفع الكلمتين يترتب عليه في الوجه الآخر فصلٌ بين المعطوف وما عطف عليه', '720_shinqiti_tafsil_1:s11');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '315', 'والذي يترجّح من ذلك - والعلم عند الله تعالى - هو: ما ذهب إليه ابنُ الأنباري وابنُ غلبون والدانيُّ من التفصيل في حكم الوقف عند قوله تعالى: «إنه ليس من أهلك». وما ذهب إليه العمّانيُّ من استواء القراءتين صحيح، ولكن في وجهٍ واحدٍ من أوجه تقدير قراءة الجمهور، وهو الذي يعود فيه الضمير على ابنِ نوح', '720_shinqiti_tafsil_1:s12');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '342', 'اتفق العلماء على منع الوقف لمن يقرأ بنصب الفعل في قراءة ابن عامر والكسائي', '720_shinqiti_tafsil_1:s13');

-- 3:49:10
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('3:49:10'), 'salih', NULL, 'على كسر «إنيَ أخلق» (نافع وأبو جعفر)، لطول المدود وقصور النفس', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s1'), NULL, '164', 'الأحسن عنده بلوغ «بيوتكم» لمن أطاقه') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('3:49:11', NULL, 'إِنِّيَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('3:49:10'), 'la_waqf', NULL, 'على فتح «أنّي»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s1'), NULL, '164', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('3:49:11', NULL, NULL)), (wajh_at('3:49:11', NULL, 'أَنِّيَ'))) v(w);

-- 3:83:12
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('3:83:12'), 'waqf', NULL, 'على قراءة أبي عمرو: «يبغون» بالغيب ثم «تُرجعون» بالخطاب', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s2'), NULL, '173', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('3:83:14', NULL, 'تُرۡجَعُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('3:83:12'), 'la_waqf', NULL, 'على الغيب في الفعلين، لئلا ينفصل المعطوف', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s2'), NULL, '173', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('3:83:14', NULL, NULL)), (wajh_at('3:83:14', NULL, 'يَرۡجِعُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('3:83:12'), 'la_waqf', NULL, 'على الخطاب في الفعلين', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s2'), NULL, '173', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('3:83:4', NULL, 'تَبۡغُونَ'))) v(w);

-- 3:114:15
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('3:114:15'), 'waqf', NULL, 'على الخطاب «وما تفعلوا»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s3'), NULL, '177', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('3:115:2', NULL, 'تَفۡعَلُواْ'))) v(w);

-- 6:21:14
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:21:14'), 'waqf', NULL, 'على «نحشرهم» و«يحشرهم» إذا عُلّق «ويوم» بما بعده', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s4'), NULL, '214-215', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:22:2', NULL, NULL)), (wajh_at('6:22:2', NULL, 'يَحۡشُرُهُمۡ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:21:14'), 'la_waqf', NULL, 'على القراءتين إذا عُلّق «ويوم» بما قبله: لا يفلح الظالمون يوم نحشرهم', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s4'), NULL, '214-215', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:22:2', NULL, NULL)), (wajh_at('6:22:2', NULL, 'يَحۡشُرُهُمۡ'))) v(w);

-- 6:74:4
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:74:4'), 'wasl_awla', NULL, 'على رفع «آزرُ» (يعقوب) منادى، والأولى الوصل', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s6'), NULL, '225', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:74:5', NULL, 'ءَازَرُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:74:4'), 'la_waqf', NULL, 'على نصب «آزرَ» بدلًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s5'), NULL, '224', 'حكاه عن العلماء سوى الجعبري') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:74:5', NULL, NULL))) v(w);

-- 7:43:16
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:43:16'), 'jaiz', NULL, 'على «وما كنا» و«ما كنا» سواء', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s7'), NULL, '250', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:43:17', NULL, NULL)), (wajh_at('7:43:17', NULL, 'مَا'))) v(w);

-- 7:104:8
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:104:8'), 'jaiz', NULL, 'على تخفيف «على أن» (الوقف والوصل جائزان)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s8'), NULL, '257', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:105:2', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:104:8'), 'la_waqf', NULL, 'على تشديد «عليَّ» إذا جُعل «حقيق» نعتًا لرسول', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s8'), NULL, '257', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:105:2', NULL, 'عَلَيَّ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:104:8'), 'jaiz', NULL, 'على تشديد «عليَّ» إذا جُعلت جملة خبرية: واجبٌ عليّ', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s8'), NULL, '257', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:105:2', NULL, 'عَلَيَّ'))) v(w);

-- 7:140:9
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:140:9'), 'waqf', NULL, 'على «أنجيناكم»: الكلام من الله بعد كلام موسى', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s9'), NULL, '260', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:141:2', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:140:9'), 'la_waqf', NULL, 'على «أنجاكم» (ابن عامر): الكلام متصل من موسى', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s9'), NULL, '260', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:141:2', NULL, 'أَنجَىٰكُم'))) v(w);

-- 9:37:5
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('9:37:5'), 'waqf', NULL, 'على «يُضَلّ» و«يُضِلّ» و«يَضِلّ» سواء', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s10'), NULL, '272', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('9:37:6', NULL, NULL)), (wajh_at('9:37:6', NULL, 'يُضِلُّ')), (wajh_at('9:37:6', NULL, 'يَضِلُّ'))) v(w);

-- 10:61:32
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('10:61:32'), 'waqf', NULL, 'على رفع «أصغرُ… أكبرُ» إذا حُمل على الاستئناف', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s11'), NULL, '298', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('10:61:34', NULL, 'أَصۡغَرُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('10:61:32'), 'la_waqf', NULL, 'على النصب، أو الرفع عطفًا على موضع «مثقال»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s11'), NULL, '298', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('10:61:34', NULL, NULL)), (wajh_at('10:61:34', NULL, 'أَصۡغَرُ'))) v(w);

-- 11:46:6
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('11:46:6'), 'waqf', NULL, 'على «عملٌ غيرُ» إذا لم يعد الضمير على ابن نوح (عائدًا على السؤال)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s12'), NULL, '315', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('11:46:8', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('11:46:6'), 'la_waqf', NULL, 'على «عملٌ غيرُ» إذا عاد الضمير على ابن نوح', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s12'), NULL, '315', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('11:46:8', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('11:46:6'), 'la_waqf', NULL, 'على «عَمِلَ غيرَ» (الكسائي ويعقوب)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s12'), NULL, '315', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('11:46:8', NULL, 'عَمِلَ غَيۡرَ'))) v(w);

-- 16:40:9
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('16:40:9'), 'la_waqf', NULL, 'على نصب «فيكونَ» (ابن عامر والكسائي)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '720_shinqiti_tafsil_1:s13'), NULL, '342', 'نقله اتفاقًا') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('16:40:10', NULL, 'فَيَكُونَ'))) v(w);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '720_shinqiti_tafsil_1:%';
