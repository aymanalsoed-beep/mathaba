-- مولَّد بـ scripts/gen_waqf.py من data/waqf/721_shinqiti_tafsil_2.json — لا يُحرَّر يدويًا
-- أثر القراءات في الوقف والابتداء (١٣): المواضع المفصّلة، الإسراء إلى لقمان — ترجيح محمود الشنقيطي
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;


INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '347', 'فالذي يترجّح - والعلم عند الله تعالى - هو: ما قال به العمّانيُّ من منع الوقف في القراءتين؛ لما فيهما من تعلق ببعضهما على كل الأوجه', '721_shinqiti_tafsil_2:s1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '349', 'والذي يترجّح - والعلم عند الله تعالى - هو: القول بأنَّ الوقف متعلّقٌ بهذا التقدير وحده وليس على إطلاقه؛ لأنّ الخطاب للقاتل سابقٌ للقتل', '721_shinqiti_tafsil_2:s2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '356', 'هذان القولان متّفقان على أنّ من قرأ لابن عامر فوقفُه عند قوله تعالى: «ما لهم من دونه من ولي». وهذا الوقف ... هو الصحيح ... وأمّا ما ذهب إليه السجاونديُّ والعمّانيُّ من جواز الوقف عند قوله تعالى: «ما لهم من دونه من ولي» في قراءة الجمهور فهو صحيحٌ أيضًا', '721_shinqiti_tafsil_2:s3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '360', 'أرجحها - والعلم عند الله تعالى - القول بمنع الوقف على رأس الآية بإطلاق', '721_shinqiti_tafsil_2:s4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '363', 'وعليه فإن الراجح - والعلم عند الله تعالى - هو أن الوقف عند قوله تعالى: «ذلك عيسى ابن مريم» جائزٌ على هذا الوجه وحده في قراءة الرفع', '721_shinqiti_tafsil_2:s5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '377', 'والذي يترجّح من ذلك - والعلم عند الله تعالى - هو: تقييد جواز هذا الوقف بإعمال تقدير الجملة استئنافًا منقطعًا مما قبله', '721_shinqiti_tafsil_2:s6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '380', 'منع الوقف على رأس الآية: «ألا تجوع فيها ولا تعرى» في قراءة الفتح: «وأنك»', '721_shinqiti_tafsil_2:s7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '401', 'وبذلك يكون هذا الموضع محل اتفاقٍ بين العلماء قيّدوا فيه الوقف عند قوله تعالى: «بما صبروا» بقراءة حمزة والكسائيّ ومنعوه في غيرها', '721_shinqiti_tafsil_2:s8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '407', 'ولذا كان مذهب التفصيل في وجه قراءة الرفع الذي يجوز معه الوقف أرجح من إطلاق الحكم', '721_shinqiti_tafsil_2:s9');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '412-413', 'والذي يترجّح من ذلك - والعلم عند الله تعالى - هو: التفصيل في الوقف عند قوله تعالى: «ومن بعد صلاة العشاء» ... وهذا وقفٌ مبنيٌّ على اعتبار صالح، أعني: تقدير الحذف في الفعل الناصب', '721_shinqiti_tafsil_2:s10');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '415', 'وما ذكره العلماء من إطلاق الوقف عند قوله تعالى: «تجري من تحتها الأنهار» في قراءة الجزم: «ويجعلْ» يُحمل على التقييد الذي قال به النحاس', '721_shinqiti_tafsil_2:s11');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '417', 'وما ذهب إليه السجاوندي - رحمه الله تعالى - وجيه؛ لأنّ العدول في الضمائر من الخطاب في قوله تعالى: «تقولون» إلى الغَيبة في قوله تعالى: «يستطيعون» يُفضي إلى الاختلاف بين جزئي الآية من حيث جهة الخطاب', '721_shinqiti_tafsil_2:s12');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '426', 'فهم متفقون على أن من نصب «ويضيقَ» فليس رأس الآية بوقفٍ له ... ويبقى التنبيهُ إلى أنَّ من أطلق من العلماء القولَ بأنَّ رأس الآية وقفٌ في قراءة الرفع حُمل إطلاقه على التقييد الذي عليه الآخرون، وهو وجه الإخبار على سبيل الاستئناف', '721_shinqiti_tafsil_2:s13');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '434', 'فالذي يترجّح - والعلم عند الله تعالى - هو: حمل الإطلاق في قول الجمهور بالوقف عند قوله تعالى: «فانظر كيف كان عاقبة مكرهم» على هذا التقييد', '721_shinqiti_tafsil_2:s14');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '436', 'وما زاده الهمذانيّ والجعبريّ من جواز الوقف عند قوله تعالى: «إنك لا تسمع الموتى» في قراءة الجمهور هو الراجح - والعلم عند الله تعالى', '721_shinqiti_tafsil_2:s15');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '439', 'والذي يترجّح من ذلك - والعلم عند الله تعالى -: حمل الإطلاق عند من قال بالوقف في قراءة الكسر على التقييد الذي يقصر الوقف على تقدير الإخبار', '721_shinqiti_tafsil_2:s16');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '442', 'ولذا فالذي يترجّح والعلم عند الله هو حمل الإطلاق الذي قال به الهمذانيُّ والعمّانيُّ على هذا التقييد', '721_shinqiti_tafsil_2:s17');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '448', 'والذي يترجّح من ذلك - والعلم عند الله تعالى - هو: ما ذهب إليه الأكثرون من تقييد الوقف بتقدير واحدٍ في قراءة الرفع ومنعه فيما عدا ذلك الوجه أو قراءة النصب', '721_shinqiti_tafsil_2:s18');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '453', 'وأمّا الوجه الذي ذكره ابن غلبون وامتنع عليه الوقف فالآية تحتمله؛ ولذلك فهو تقييد راجح - والعلم عند الله تعالى - للإطلاق الذي عليه أكثر العلماء في الوقف عند قوله تعالى: «ليكفروا بما آتيناهم»', '721_shinqiti_tafsil_2:s19');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '460', 'والذي يظهر - والعلم عند الله تعالى - هو ترجيح القول بمنع الوقف في القراءتين', '721_shinqiti_tafsil_2:s20');

-- 17:2:12
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('17:2:12'), 'la_waqf', NULL, 'على «تتخذوا» و«يتخذوا» سواء', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s1'), NULL, '347', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('17:2:9', NULL, NULL)), (wajh_at('17:2:9', NULL, 'يَتَّخِذُواْ'))) v(w);

-- 17:33:15
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('17:33:15'), 'waqf', NULL, 'على الخطاب «فلا تُسرف» إذا كان الخطاب للقاتل (الفاء استئنافية)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s2'), NULL, '349', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('17:33:17', NULL, 'تُسۡرِف'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('17:33:15'), 'la_waqf', NULL, 'على الخطاب إذا كان لولي الدم أو ولاة الأمر (الفاء للتعقيب)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s2'), NULL, '349', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('17:33:17', NULL, 'تُسۡرِف'))) v(w);

-- 18:26:18
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('18:26:18'), 'waqf', NULL, 'على قراءة ابن عامر «ولا تُشركْ» (نهي بعد خبر)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s3'), NULL, '356', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('18:26:20', NULL, 'تُشۡرِكۡ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('18:26:18'), 'jaiz', NULL, 'على قراءة الجمهور «ولا يُشركُ»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s3'), NULL, '356', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('18:26:20', NULL, NULL))) v(w);

-- 19:5:13
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('19:5:13'), 'la_waqf', NULL, 'على رفع «يرثُني ويرثُ» وجزمهما سواء', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s4'), NULL, '360', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('19:6:1', NULL, NULL)), (wajh_at('19:6:1', NULL, 'يَرِثۡنِي وَيَرِثۡ'))) v(w);

-- 19:34:4
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('19:34:4'), 'jaiz', NULL, 'على رفع «قولُ الحق» بإضمار مبتدأ: هو قول الحق', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s5'), NULL, '363', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('19:34:5', NULL, 'قَوۡلُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('19:34:4'), 'la_waqf', NULL, 'على رفع «قولُ» نعتًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s5'), NULL, '363', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('19:34:5', NULL, 'قَوۡلُ'))) v(w);

-- 20:77:13
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('20:77:13'), 'waqf', NULL, 'على «لا تخافُ» إذا قُدّرت الجملة استئنافًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s6'), NULL, '377', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('20:77:15', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('20:77:13'), 'la_waqf', NULL, 'على «لا تخافُ» إذا قُدّرت حالًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s6'), NULL, '377', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('20:77:15', NULL, NULL))) v(w);

-- 20:118:7
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('20:118:7'), 'la_waqf', NULL, 'على فتح «وأنّك»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s7'), NULL, '380', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('20:119:1', NULL, NULL))) v(w);

-- 23:111:5
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('23:111:5'), 'waqf', NULL, 'على كسر «إنّهم» (حمزة والكسائي) استئنافًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s8'), NULL, '401', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('23:111:6', NULL, 'إِنَّهُمۡ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('23:111:5'), 'la_waqf', NULL, 'على فتح «أنّهم»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s8'), NULL, '401', 'حكاه اتفاقًا') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('23:111:6', NULL, NULL))) v(w);

-- 24:36:14
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('24:36:14'), 'la_waqf', NULL, 'على «يُسبِّح» مبنيًّا للمعلوم: لا يُفصل الفعل عن فاعله «رجال»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s9'), NULL, '407', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('24:36:10', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('24:36:14'), 'waqf', NULL, 'على «يُسبَّح» للمجهول إذا رُفع «رجال» بفعل مضمر أو خبرًا لمبتدأ محذوف', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s9'), NULL, '407', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('24:36:10', NULL, 'يُسَبَّحُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('24:36:14'), 'la_waqf', NULL, 'على «يُسبَّح» إذا عمل الظرف «في بيوت» في «رجال»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s9'), NULL, '407', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('24:36:10', NULL, 'يُسَبَّحُ'))) v(w);

-- 24:58:27
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('24:58:27'), 'waqf', NULL, 'على رفع «ثلاثُ عورات»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s10'), NULL, '412-413', 'حكاه اتفاقًا') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('24:58:28', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('24:58:27'), 'salih', NULL, 'على نصب «ثلاثَ» بفعل محذوف، لمن لم يتمكن نَفَسه من الزيادة', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s10'), NULL, '412-413', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('24:58:28', NULL, 'ثَلَٰثَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('24:58:27'), 'la_waqf', NULL, 'على نصب «ثلاثَ» بدلًا مما سبق', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s10'), NULL, '412-413', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('24:58:28', NULL, 'ثَلَٰثَ'))) v(w);

-- 25:10:14
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('25:10:14'), 'waqf', NULL, 'على رفع «ويجعلُ» استئنافًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s11'), NULL, '415', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('25:10:15', NULL, 'وَيَجۡعَلُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('25:10:14'), 'la_waqf', NULL, 'على الجزم «ويجعلْ» جوابًا للشرط، إلا من قدّره رفعًا مدغمًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s11'), NULL, '415', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('25:10:15', NULL, NULL))) v(w);

-- 25:19:4
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('25:19:4'), 'waqf', NULL, 'على الغيب «يستطيعون»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s12'), NULL, '417', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('25:19:6', NULL, 'يَسۡتَطِيعُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('25:19:4'), 'la_waqf', NULL, 'على الخطاب «تستطيعون» حتى «ولا نصرا»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s12'), NULL, '417', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('25:19:6', NULL, NULL))) v(w);

-- 26:12:6
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('26:12:6'), 'waqf', NULL, 'على رفع «ويضيقُ» إخبارًا مستأنفًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s13'), NULL, '426', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('26:13:1', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('26:12:6'), 'la_waqf', NULL, 'على نصب «ويضيقَ»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s13'), NULL, '426', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('26:13:1', NULL, 'وَيَضِيقَ'))) v(w);

-- 27:51:5
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:51:5'), 'waqf', NULL, 'على كسر «إنّا» استئنافًا لا تفسيرًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s14'), NULL, '434', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:51:6', NULL, 'إِنَّا'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:51:5'), 'la_waqf', NULL, 'على فتح «أنّا»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s14'), NULL, '434', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:51:6', NULL, NULL))) v(w);

-- 27:80:4
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:80:4'), 'waqf', NULL, 'على «ولا يَسمع الصمُّ» (ابن كثير)', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s15'), NULL, '436', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:80:6', NULL, 'يَسۡمَعُ ٱلصُّمُّ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:80:4'), 'jaiz', NULL, 'على قراءة الجمهور «ولا تُسمع الصمَّ»: عطف جمل', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s15'), NULL, '436', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:80:6', NULL, NULL))) v(w);

-- 27:82:10
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:82:10'), 'waqf', NULL, 'على كسر «إنّ الناس» بتقدير الإخبار', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s16'), NULL, '439', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:82:11', NULL, 'إِنَّ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('27:82:10'), 'la_waqf', NULL, 'على الكسر بتقدير حكاية القول، وعلى الفتح', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s16'), NULL, '439', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('27:82:11', NULL, 'إِنَّ')), (wajh_at('27:82:11', NULL, NULL))) v(w);

-- 28:6:4
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('28:6:4'), 'waqf', NULL, 'على «ويرى فرعونُ…» (حمزة والكسائي وخلف) بتقدير الاستئناف', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s17'), NULL, '442', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('28:6:5', NULL, 'وَيَرَىٰ فِرۡعَوۡنُ وَهَٰمَٰنُ وَجُنُودُهُمَا'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('28:6:4'), 'la_waqf', NULL, 'على قراءة الجمهور «ونُريَ»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s17'), NULL, '442', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('28:6:5', NULL, NULL))) v(w);

-- 29:25:7
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('29:25:7'), 'waqf', NULL, 'على رفع «مودّةُ» خبرًا لمبتدأ محذوف', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s18'), NULL, '448', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('29:25:8', NULL, 'مَّوَدَّةُ بَيۡنِكُمۡ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('29:25:7'), 'la_waqf', NULL, 'على رفع «مودّةُ» خبرًا لـ«إنّ»، وعلى النصب مفعولًا لأجله', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s18'), NULL, '448', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('29:25:8', NULL, 'مَّوَدَّةُ بَيۡنِكُمۡ')), (wajh_at('29:25:8', NULL, NULL)), (wajh_at('29:25:8', NULL, 'مَّوَدَّةࣰ بَيۡنَكُمۡ'))) v(w);

-- 29:66:3
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('29:66:3'), 'waqf', NULL, 'على جزم «ولْيتمتعوا» تهديدًا، واللام الأولى لام علّة', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s19'), NULL, '453', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('29:66:4', NULL, 'وَلۡيَتَمَتَّعُواْ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('29:66:3'), 'la_waqf', NULL, 'على كسر «ولِيتمتعوا»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s19'), NULL, '453', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('29:66:4', NULL, NULL))) v(w);

-- 31:6:12
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('31:6:12'), 'la_waqf', NULL, 'على نصب «ويتخذَها» ورفعها', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '721_shinqiti_tafsil_2:s20'), NULL, '460', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('31:6:13', NULL, NULL)), (wajh_at('31:6:13', NULL, 'وَيَتَّخِذُهَا'))) v(w);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '721_shinqiti_tafsil_2:%';
