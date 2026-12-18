-- مولَّد بـ scripts/gen_waqf.py من data/waqf/713_shinqiti_anam.json — لا يُحرَّر يدويًا
-- أثر القراءات في الوقف والابتداء (٥): الأنعام — ترجيح محمود الشنقيطي
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;


INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '218', 'والذي يترجَّح - والعلم عند الله تعالى - هو: تقييد جواز الوقف عند «يا ليتنا نرد» بإعمال هذا التقدير الأخير؛ لأنَّه الوجه الوحيد الذي ينقطع به اتصال الكلام بما قبله، وجميع الأوجه والقراءات سواه لا يوقف فيها عند «يا ليتنا نرد»', '713_shinqiti_anam:s1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '221', 'أنَّ الجميع متفقون على الوقف عند «كتب ربكم على نفسه الرحمة» لمن يكسر الهمزة فيقرأ: «إنه من عمل»', '713_shinqiti_anam:s2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '222', 'والذي يترجَّح من أقوال العلماء في الوقف عند «كتب ربكم على نفسه الرحمة» هو: القول بمنع الوقف مطلقًا لمن فتح الهمزة', '713_shinqiti_anam:s3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '227', 'لاتفاق الجميع على أنَّ من قرأ بالياء في الأفعال الثلاثة: «يجعلونه قراطيس يبدونها ويخفون كثيرا» فله أن يقف عند «نورا وهدى للناس» ... فإنَّ مذهب التفريق بين القراءتين في الوقف بقصره على قراءة الغيب؛ لانقطاع الكلام مما قبله، ومنعه في قراءة الخطاب؛ لاتصال الخطاب هو الذي يترجَّح.', '713_shinqiti_anam:s4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '233', 'المتفق عليه بين هذه الأقوال جميعًا هو أنَّ من كسر الهمزة فوقفه عند قوله تعالى: «وما يشعركم» ... والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: أنَّ من فتح الهمزة فلا عبرة بتقديرها الذي يحملها عليه، فيمتنع على ذلك الوقف مطلقًا عند قوله تعالى: «وما يشعركم»', '713_shinqiti_anam:s5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '236-237', 'فالوقف عليهما واحدٌ ويجوز على القراءتين بلا تفريق، إن لم يسمح أداء القراءة الصوتي بمواصلة الآيتين لحين بلوغ محل الوقف الثاني ... وإذا كان نظام الأداء في القراءة يساعد على الوصل بين الآيتين حين بلوغ محل الوقف؛ فالذي يظهر - والعلم عند الله تعالى - أنَّه أولى من الوقف', '713_shinqiti_anam:s6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '239', 'والذي يترجَّح - والعلم عند الله تعالى - هو: القول بجواز الوقف عند «ولكل درجات مما عملوا» على قراءة ابن عامر ومنعه على غيرها', '713_shinqiti_anam:s7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '242', 'لاتفاق الجميع على أنَّ الوقف لمن كسر الهمزة إنَّما هو على رأس الآية «ذلكم وصاكم به لعلكم تذكرون» ... فالذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: ما ذهب إليه أبو جعفر النحاس من الوقف على قراءة الكسر والفتح كليهما شريطة جعل التقدير لمن يفتح الهمزة مبنيًّا على حذف لام العلة', '713_shinqiti_anam:s8');

-- 6:27:9
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:27:9'), 'waqf', NULL, 'على رفع «ولا نكذبُ… ونكونُ» بتقدير الاستئناف خارج التمني', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s1'), NULL, '218', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:27:11', NULL, 'نُكَذِّبُ')), (wajh_at('6:27:14', NULL, 'وَنَكُونُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:27:9'), 'la_waqf', NULL, 'على نصب الفعلين', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s1'), NULL, '218', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:27:11', NULL, NULL)), (wajh_at('6:27:14', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:27:9'), 'la_waqf', NULL, 'على رفع الأول ونصب الثاني (ابن عامر)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s1'), NULL, '218', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:27:11', NULL, 'نُكَذِّبُ')), (wajh_at('6:27:14', NULL, NULL))) v(w);

-- 6:54:13
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:54:13'), 'waqf', NULL, 'على كسر «إنه من عمل»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s2'), NULL, '221', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:54:14', NULL, 'إِنَّهُۥ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:54:13'), 'la_waqf', NULL, 'على فتح «أنه من عمل»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s3'), NULL, '222', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:54:14', NULL, NULL))) v(w);

-- 6:91:25
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:91:25'), 'waqf', NULL, 'على الغيب «يجعلونه… يبدونها… ويخفون»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s4'), NULL, '227', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:91:26', NULL, 'يَجۡعَلُونَهُۥ')), (wajh_at('6:91:28', NULL, 'يُبۡدُونَهَا')), (wajh_at('6:91:29', NULL, 'وَيُخۡفُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:91:25'), 'la_waqf', NULL, 'على الخطاب «تجعلونه… تبدونها… وتخفون»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s4'), NULL, '227', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:91:26', NULL, NULL)), (wajh_at('6:91:28', NULL, NULL)), (wajh_at('6:91:29', NULL, NULL))) v(w);

-- 6:109:16
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:109:16'), 'waqf', NULL, 'على كسر «إنها»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s5'), NULL, '233', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:109:17', NULL, 'إِنَّهَآ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:109:16'), 'la_waqf', NULL, 'على فتح «أنها» بأي تقدير', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s5'), NULL, '233', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:109:17', NULL, NULL))) v(w);

-- 6:127:10
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:127:10'), 'wasl_awla', NULL, 'على «يحشرهم» و«نحشرهم» سواء: يجوز الوقف إن لم يتسع النَّفَس، والوصل أولى إن اتسع', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s6'), NULL, '236-237', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:128:2', NULL, NULL)), (wajh_at('6:128:2', NULL, 'نَحۡشُرُهُمۡ'))) v(w);

-- 6:132:4
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:132:4'), 'waqf', NULL, 'على الخطاب «تعملون» (ابن عامر)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s7'), NULL, '239', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:132:9', NULL, 'تَعۡمَلُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:132:4'), 'la_waqf', NULL, 'على الغيب «يعملون»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s7'), NULL, '239', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:132:9', NULL, NULL))) v(w);

-- 6:152:35
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:152:35'), 'waqf', NULL, 'على كسر «وإنّ هذا»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s8'), NULL, '242', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:153:1', NULL, 'وَإِنَّ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('6:152:35'), 'waqf', NULL, 'على فتح «وأنّ» و«وأنْ» بتقدير لام العلة (ولأنّ هذا صراطي)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '713_shinqiti_anam:s8'), NULL, '242', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('6:153:1', NULL, NULL)), (wajh_at('6:153:1', NULL, 'وَأَنۡ'))) v(w);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '713_shinqiti_anam:%';
