-- مولَّد بـ scripts/gen_waqf.py من data/waqf/712_shinqiti_nisa_maida.json — لا يُحرَّر يدويًا
-- أثر القراءات في الوقف والابتداء (٤): النساء والمائدة — ترجيح محمود الشنقيطي
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;


INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '193', 'والذي يترجَّح من هذه الأقوال - والعلم عند الله تعالى - هو: ما ذهب إليه ابن غلبون والداني والسجاوندي من أنَّ كلمة «والأرحام» في القراءتين إن حُملت على الإتباع للفظ الجلالة ... أو الضمير في «به» فلا وقف عند «تساءلون به»؛ لما سينتج عن ذلك من فصل المعطوف عمّا عُطف عليه ... وأمّا من حمل الخفض في قراءة حمزة على أنَّه قسمٌ من الله بالأرحام ... فوقفه على هذا التقدير يكون عند «تساءلون به»', '712_shinqiti_nisa_maida:s1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '196', 'والذي يترجَّح - والعلم عند الله تعالى - هو: أنَّ الوقف عند «كتاب الله عليكم» يكون على القراءتين دون استحسانه في واحدةٍ على أختها', '712_shinqiti_nisa_maida:s2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '199', 'والذي يترجَّح - والعلم عند الله تعالى - هو: ما ذهب إليه أكثر العلماء من الوقف عند قوله تعالى: «قل متاع الدنيا قليل» ثم تستأنف القراءة بعد ذلك إلى خاتمة الآية دون تفريق بين القراءتين', '712_shinqiti_nisa_maida:s3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '202', 'اتفق العلماء على أنَّ من قرأ بنصب الأسماء الخمسة جميعها ... فلا وقف له حتى يبلغ قوله: «والجروح قصاص». كما اتفقوا في هذه الآية على أنَّ من قرأ بقراءة الكسائي فالوقف له عند «أن النفس بالنفس»', '712_shinqiti_nisa_maida:s4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '202', 'واتفقوا على أنَّ من قرأ بنصب الأسماء الأربعة ... ورفع بعد ذلك قوله: «والجروح قصاص» فوقفه عند قوله سبحانه: «والسن بالسن»؛ لانقطاع الكلام عند ذلك واستئنافه من بعد', '712_shinqiti_nisa_maida:s5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '205-206', 'والذي يترجَّح من ذلك - والعلم عند الله تعالى - هو: ما ذهب إليه القائلون بأنَّ الوقف عند رأس الآية «وموعظة للمتقين» لا يكون إلا لمن يجزم الفعل على سبيل الأمر وهم جمهور القراء', '712_shinqiti_nisa_maida:s6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '208', 'والذي يترجَّح - والعلم عند الله تعالى - هو: القول باختصاص الوقف على رأس الآية بقراءة ابن عامر وحده دون الجمهور', '712_shinqiti_nisa_maida:s7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '210', 'فالذي يترجَّح - والعلم عند الله تعالى - هو: مذهب الأكثرين في منع الوقف على رأس الآية لمن يقرأ لأبي عمرو ويعقوب؛ لما يترتَّب على الوقف لهما من قطع التابع عن متبوعه', '712_shinqiti_nisa_maida:s8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '212', 'وبذلك يبقى ما جاء من الوقوف في هذه الآية مبنيًّا على اختلاف القراءات لا اعتبار به؛ وذلك لاتفاق الأئمة على ردِّه وإلغائه.', '712_shinqiti_nisa_maida:s9');

-- 4:1:22
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('4:1:22'), 'la_waqf', NULL, 'على نصب «والأرحامَ» عطفًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s1'), NULL, '193', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('4:1:23', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('4:1:22'), 'la_waqf', NULL, 'على خفض «والأرحامِ» (حمزة) عطفًا على الضمير', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s1'), NULL, '193', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('4:1:23', NULL, 'وَٱلۡأَرۡحَامِ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('4:1:22'), 'waqf', NULL, 'على خفض «والأرحامِ» (حمزة) قسمًا مستأنفًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s1'), NULL, '193', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('4:1:23', NULL, 'وَٱلۡأَرۡحَامِ'))) v(w);

-- 4:24:10
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('4:24:10'), 'jaiz', NULL, 'على «وأُحِلَّ» و«وأَحَلَّ» سواء', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s2'), NULL, '196', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('4:24:11', NULL, NULL)), (wajh_at('4:24:11', NULL, 'وَأَحَلَّ'))) v(w);

-- 4:77:41
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('4:77:41'), 'waqf', NULL, 'على «ولا تُظلمون» و«ولا يُظلمون» سواء، والجملة بعده معترضة', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s3'), NULL, '199', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('4:77:47', NULL, NULL)), (wajh_at('4:77:47', NULL, 'يُظۡلَمُونَ'))) v(w);

-- 5:45:6
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:45:6'), 'waqf', NULL, 'على رفع «والعينُ» وما بعدها (الكسائي)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s4'), NULL, '202', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:45:7', NULL, 'وَٱلۡعَيۡنُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:45:6'), 'la_waqf', NULL, 'على نصب الأسماء الخمسة', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s4'), NULL, '202', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:45:7', NULL, NULL)), (wajh_at('5:45:15', NULL, NULL))) v(w);

-- 5:45:14
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:45:14'), 'waqf', NULL, 'على نصب الأربعة ورفع «والجروحُ»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s5'), NULL, '202', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:45:13', NULL, NULL)), (wajh_at('5:45:15', NULL, 'وَٱلۡجُرُوحُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:45:14'), 'la_waqf', NULL, 'على نصب الأسماء الخمسة، فلا وقف حتى «قصاص»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s4'), NULL, '202', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:45:13', NULL, NULL)), (wajh_at('5:45:15', NULL, NULL))) v(w);

-- 5:46:26
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:46:26'), 'waqf', NULL, 'على جزم «ولْيحكمْ» أمرًا (الجمهور)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s6'), NULL, '205-206', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:47:1', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:46:26'), 'la_waqf', NULL, 'على «ولِيحكمَ» بالنصب (حمزة) عطفًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s6'), NULL, '205-206', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:47:1', NULL, 'وَلِيَحۡكُمَ'))) v(w);

-- 5:49:33
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:49:33'), 'waqf', NULL, 'على الخطاب «تبغون» (ابن عامر)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s7'), NULL, '208', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:50:3', NULL, 'تَبۡغُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:49:33'), 'la_waqf', NULL, 'على الغيبة «يبغون» (الجمهور)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s7'), NULL, '208', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:50:3', NULL, NULL))) v(w);

-- 5:52:28
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:52:28'), 'la_waqf', NULL, 'على «ويقولَ» بالنصب (أبو عمرو ويعقوب) عطفًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s8'), NULL, '210', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:53:1', NULL, 'وَيَقُولَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:52:28'), 'waqf', NULL, 'على «ويقولُ» و«يقولُ» بالرفع استئنافًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s8'), NULL, '210', 'الوقف لهم من مفهوم منعه لأبي عمرو ويعقوب وقوله: العلماء متفقون في الوقف عند رأس الآية') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:53:1', NULL, NULL)), (wajh_at('5:53:1', NULL, 'يَقُولُ'))) v(w);

-- 5:57:16
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('5:57:16'), 'la_waqf', NULL, 'على نصب «والكفارَ» وخفضه، فهو معطوف على ما قبله', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '712_shinqiti_nisa_maida:s9'), NULL, '212', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('5:57:17', NULL, NULL)), (wajh_at('5:57:17', NULL, 'وَٱلۡكُفَّارِ'))) v(w);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '712_shinqiti_nisa_maida:%';
