-- مولَّد بـ scripts/gen_waqf.py من data/waqf/718_shinqiti_muminun_luqman.json — لا يُحرَّر يدويًا
-- أثر القراءات في الوقف والابتداء (١٠): المؤمنون إلى لقمان — ترجيح محمود الشنقيطي
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;


INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '396', 'فيتحصّل من ذلك جواز الوقف في قراءة الكسر على كلا التقديرين', '718_shinqiti_muminun_luqman:s1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '399', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: أنَّ قوله تعالى: «سبحان الله عما يصفون» يوقف عليه في قراءة من يرفع: «عالمُ»، ويمتنع الوقف فيه لمن يقرأ بالجرّ «عالمِ»', '718_shinqiti_muminun_luqman:s2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '404', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: أنَّ رأس الآية وقفٌ في قراءة الجمهور على وجهٍ واحدٍ من أوجه التقدير، وهو رفع الكلمة بالابتداء', '718_shinqiti_muminun_luqman:s3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '419', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: القول بأنَّ هذا الوقف لا وجه له في القراءتين؛ لأنه فصل للقول: «أنسجد لما تأمرنا» «لما يأمرنا» عن قائله', '718_shinqiti_muminun_luqman:s4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '422', 'العلماء في هذا الموضع متفقون على أنَّ رأس الآية وقفٌ في قراءة ابن عامر وشعبة دون قراءة الجمهور، وهذا هو الراجح', '718_shinqiti_muminun_luqman:s5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '428', 'والذي يترجَّح - والعلم عند الله تعالى -: أنَّ رأس الآية وقفٌ في القراءتين، وهو في قراءة التخفيف أحسنٌ', '718_shinqiti_muminun_luqman:s6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '431', 'يترجّح القول بتقييد الوقف عند رأس الآية بقراءة التخفيف', '718_shinqiti_muminun_luqman:s7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '440', 'والذي يترجَّح - والعلم عند الله تعالى - هو: قول النحاس في قصر الوقف على قراءة الغيب دونَ الخطاب', '718_shinqiti_muminun_luqman:s8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '445', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: أنَّ هذا الموضع وقفٌ في قراءة الرفع وحدَها، ويتقيّد بوجه الاستئناف وحدَه', '718_shinqiti_muminun_luqman:s9');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '450', 'والذي يترجَّح - والعلم عند الله تعالى - هو: قول الجعبري: بأنَّ رأس الآية وقفٌ في القراءتين لا يتقيّد بواحدةٍ دون الأخرى', '718_shinqiti_muminun_luqman:s10');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '455', 'والذي يترجَّح - والعلم عند الله تعالى - هو: قول من جعله وقفًا في قراءة الخطاب: «ثم إليه ترجعون»، وامتناعُ الوقف لمن قرأ بالغيب: «ثم إليه يرجعون»', '718_shinqiti_muminun_luqman:s11');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '458', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: قول من قصَر الوقف عند رأس الآية على قراءة الرفع وقيّد ذلك بوجه إضمار الابتداء', '718_shinqiti_muminun_luqman:s12');

-- 23:51:11
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('23:51:11'), 'waqf', NULL, 'على كسر «وإنّ» (قراءة الكوفيين)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s1'), NULL, '396', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('23:52:1', NULL, NULL))) v(w);

-- 23:91:24
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('23:91:24'), 'waqf', NULL, 'على رفع «عالمُ»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s2'), NULL, '399', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('23:92:1', NULL, 'عَٰلِمُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('23:91:24'), 'la_waqf', NULL, 'على جرّ «عالمِ» بدلًا من لفظ الجلالة', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s2'), NULL, '399', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('23:92:1', NULL, NULL))) v(w);

-- 24:8:11
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('24:8:11'), 'waqf', NULL, 'على رفع «والخامسةُ» بالابتداء', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s3'), NULL, '404', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('24:9:1', NULL, 'وَٱلۡخَٰمِسَةُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('24:8:11'), 'la_waqf', NULL, 'على نصب «والخامسةَ»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s3'), NULL, '404', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('24:9:1', NULL, NULL))) v(w);

-- 25:60:8
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('25:60:8'), 'la_waqf', NULL, 'على «تأمرنا» و«يأمرنا» سواء', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s4'), NULL, '419', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('25:60:11', NULL, NULL)), (wajh_at('25:60:11', NULL, 'يَأۡمُرُنَا'))) v(w);

-- 25:68:22
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('25:68:22'), 'waqf', NULL, 'على رفع «يضاعفُ» (ابن عامر وشعبة)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s5'), NULL, '422', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('25:69:1', NULL, 'يُضَعَّفُ')), (wajh_at('25:69:1', NULL, 'يُضَٰعَفُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('25:68:22'), 'la_waqf', NULL, 'على الجزم «يضاعفْ»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s5'), NULL, '422', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('25:69:1', NULL, NULL)), (wajh_at('25:69:1', NULL, 'يُضَعَّفۡ'))) v(w);

-- 26:192:4
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('26:192:4'), 'waqf', NULL, 'على القراءتين، وهو في قراءة التخفيف «نَزَلَ» أحسن', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s6'), NULL, '428', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('26:193:1', NULL, NULL)), (wajh_at('26:193:1', NULL, 'نَزَّلَ بِهِ ٱلرُّوحَ ٱلۡأَمِينَ'))) v(w);

-- 27:24:17
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:24:17'), 'waqf', NULL, 'على قراءة التخفيف «ألَا يا اسجدوا»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s7'), NULL, '431', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:25:1', NULL, 'أَلَا يَسۡجُدُواْ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:24:17'), 'la_waqf', NULL, 'على قراءة التشديد «ألّا يسجدوا»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s7'), NULL, '431', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:25:1', NULL, NULL))) v(w);

-- 27:93:6
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:93:6'), 'waqf', NULL, 'على الغيب «عما يعملون»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s8'), NULL, '440', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:93:11', NULL, 'يَعۡمَلُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:93:6'), 'la_waqf', NULL, 'على الخطاب «عما تعملون»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s8'), NULL, '440', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:93:11', NULL, NULL))) v(w);

-- 28:34:9
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('28:34:9'), 'waqf', NULL, 'على رفع «يصدقُني» بوجه الاستئناف', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s9'), NULL, '445', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('28:34:10', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('28:34:9'), 'la_waqf', NULL, 'على جزم «يصدقْني»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s9'), NULL, '445', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('28:34:10', NULL, 'يُصَدِّقۡنِيٓ'))) v(w);

-- 29:41:19
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('29:41:19'), 'waqf', NULL, 'على الغيب «يدعون» والخطاب «تدعون» سواء', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s10'), NULL, '450', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('29:42:5', NULL, NULL)), (wajh_at('29:42:5', NULL, 'تَدۡعُونَ'))) v(w);

-- 30:11:8
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('30:11:8'), 'waqf', NULL, 'على الخطاب «تُرجعون»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s11'), NULL, '455', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('30:11:8', NULL, NULL)), (wajh_at('30:11:8', NULL, 'تَرۡجِعُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('30:11:8'), 'la_waqf', NULL, 'على الغيب «يُرجعون»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s11'), NULL, '455', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('30:11:8', NULL, 'يُرۡجَعُونَ')), (wajh_at('30:11:8', NULL, 'يَرۡجِعُونَ'))) v(w);

-- 31:2:4
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('31:2:4'), 'waqf', NULL, 'على رفع «ورحمةٌ» بإضمار مبتدأ', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s12'), NULL, '458', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('31:3:2', NULL, 'وَرَحۡمَةࣱ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('31:2:4'), 'la_waqf', NULL, 'على نصب «ورحمةً»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '718_shinqiti_muminun_luqman:s12'), NULL, '458', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('31:3:2', NULL, NULL))) v(w);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '718_shinqiti_muminun_luqman:%';
