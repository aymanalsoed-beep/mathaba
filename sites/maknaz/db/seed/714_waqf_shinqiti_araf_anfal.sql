-- مولَّد بـ scripts/gen_waqf.py من data/waqf/714_shinqiti_araf_anfal.json — لا يُحرَّر يدويًا
-- أثر القراءات في الوقف والابتداء (٦): الأعراف والأنفال — ترجيح محمود الشنقيطي
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;


INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '244', 'من قرأ برفع «ولباسُ» فهذا يقف عند قوله تعالى: «وريشا»؛ لأن الكلام في امتنان الله تعالى بإنزال اللباس انتهى عند هذه الكلمة، واستأنف الله تعالى خبرًا آخر فيه أن لباس التقوى خير.', '714_shinqiti_araf_anfal:s1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '244', 'فهو من جملة المنة على بني آدم، فلا يفصل بينه وبين ما عُطف عليه.', '714_shinqiti_araf_anfal:s2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '248', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: قول من منع إعمال تأثير القراءات في الوقف وجعله في القراءتين عند قوله تعالى: «يوم القيامة»', '714_shinqiti_araf_anfal:s3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '252', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: القول بأنَّ الوقف عند قوله تعالى: «يطلبه حثيثا» لا يكون إلا عند من يقرأ لابن عامر، ويمتنع لمن قرأ لغيره؛ لئلا ينفصل بوقفه المعطوف عمّا عُطف عليه.', '714_shinqiti_araf_anfal:s4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '255', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: مذهب من رأى الوصل أتمَّ وأولى من الوقف على رأس الآية في القراءتين', '714_shinqiti_araf_anfal:s5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '264-265', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: القول أنَّ الوقف على «فلا هادي له» لا يمتنع إلا لمن يجزم الراء وحده، وأمّا من ضمَّها فسيّان في ذلك وجها القراءة بالنون أو الياء', '714_shinqiti_araf_anfal:s6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '267-268', 'فهم متفقون على أنَّ الوقف عند قوله تعالى: «ولو كثرت» لا يكون إلا لمن كسر الهمزة؛ لأن الكلام السابق انقطع عندها وجاء ما بعدها مستأنفًا؛ وأمّا من قرأ بفتح الهمزة فلا وقف له لاتصال الكلام بما قبله في كل تقدير، وهذا هو الوجه الراجح إن شاء الله تعالى.', '714_shinqiti_araf_anfal:s7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '270', 'والراجح - والعلم عند الله تعالى - هو: أنَّ للقراءتين أثرًا في الوقف كما ذهب إليه أكثرهم معلِّلين ذلك بالتفريق بين معنى «إنَّ» و«أنَّ».', '714_shinqiti_araf_anfal:s8');

-- 7:26:9
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:26:9'), 'waqf', NULL, 'على رفع «ولباسُ التقوى» استئنافًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s1'), NULL, '244', 'عدّه المؤلف موضع اتفاق') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:26:10', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:26:9'), 'la_waqf', NULL, 'على نصب «ولباسَ» عطفًا على «لباسًا»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s2'), NULL, '244', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:26:10', NULL, 'وَلِبَاسَ'))) v(w);

-- 7:32:21
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:32:21'), 'waqf', NULL, 'على نصب «خالصةً» ورفعها سواء، لا أثر للقراءة', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s3'), NULL, '248', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:32:19', NULL, NULL)), (wajh_at('7:32:19', NULL, 'خَالِصَةࣱ'))) v(w);

-- 7:54:19
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:54:19'), 'waqf', NULL, 'على رفع «والشمسُ والقمرُ والنجومُ مسخراتٌ» (ابن عامر)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s4'), NULL, '252', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:54:20', NULL, 'وَٱلشَّمۡسُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:54:19'), 'la_waqf', NULL, 'على نصبها عطفًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s4'), NULL, '252', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:54:20', NULL, NULL))) v(w);

-- 7:97:9
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:97:9'), 'wasl_awla', NULL, 'على «أوَ أمِن» بفتح الواو و«أوْ أمِن» بسكونها', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s5'), NULL, '255', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:98:1', NULL, NULL)), (wajh_at('7:98:1', NULL, 'أَوۡ أَمِنَ'))) v(w);

-- 7:186:6
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:186:6'), 'waqf', NULL, 'على رفع «ويذرُهم» أو «ونذرُهم» استئنافًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s6'), NULL, '264-265', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:186:7', NULL, NULL)), (wajh_at('7:186:7', NULL, 'وَنَذَرُهُمۡ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('7:186:6'), 'la_waqf', NULL, 'على جزم «ويذرْهم» (حمزة والكسائي) عطفًا على محل الجواب', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s6'), NULL, '264-265', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('7:186:7', NULL, 'وَيَذَرۡهُمۡ'))) v(w);

-- 8:19:20
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('8:19:20'), 'waqf', NULL, 'على كسر «وإنّ الله»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s7'), NULL, '267-268', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('8:19:21', NULL, 'وَإِنَّ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('8:19:20'), 'la_waqf', NULL, 'على فتح «وأنّ الله»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s7'), NULL, '267-268', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('8:19:21', NULL, NULL))) v(w);

-- 8:59:5
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('8:59:5'), 'waqf', NULL, 'على كسر «إنهم لا يعجزون» استئنافًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s8'), NULL, '270', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('8:59:6', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('8:59:5'), 'la_waqf', NULL, 'على فتح «أنهم» (ابن عامر) بتقدير لام العلة', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '714_shinqiti_araf_anfal:s8'), NULL, '270', 'الحكمان من ترجيحه أن للقراءتين أثرًا في الوقف') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('8:59:6', NULL, 'أَنَّهُمۡ'))) v(w);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '714_shinqiti_araf_anfal:%';
