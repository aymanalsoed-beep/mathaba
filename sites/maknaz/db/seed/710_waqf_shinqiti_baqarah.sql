-- مولَّد بـ scripts/gen_waqf.py من data/waqf/710_shinqiti_baqarah.json — لا يُحرَّر يدويًا
-- أثر القراءات في الوقف والابتداء (٢): البقرة — ترجيح محمود الشنقيطي
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, edition, muhaqqiq, publisher, khizana_book_id) VALUES ('أثر القراءات في الوقف والابتداء: دراسة نظرية تطبيقية', 'أثر القراءات في الوقف والابتداء', 'محمود بن كابر بن عيسى الشنقيطي', NULL, 'kitab', 'waqf', 'الأولى', NULL, 'دار التدمرية، الرياض (إصدارات الجمعية العلمية السعودية للقرآن الكريم وعلومه – الرسائل العلمية ٢٣)', NULL) ON CONFLICT (short_title) WHERE short_title IS NOT NULL DO NOTHING;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '109', 'والذي يترجَّح - والعلم عند الله - هو: القول بالتفصيل الذي ذكره ابن غلبون وغيره من أنَّ الوقف على قراءة الغيب وقفٌ تامٌّ؛ لما فيه من كمال الانقطاع بين خاتمة الآية وما يسبقها؛ ولما في الابتداء بعده من معنى الاستئناف. وأنَّ قراءة الوصل يحسن الوقف فيها على لفظ الجلالة دون الابتداء بما بعده؛ لاتصال الكلام واتحاد جهة الخطاب به.', '710_shinqiti_baqarah:s1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '113', 'أنَّ كلا الوجهين في رفع الفعل صحيحٌ في حال الوصل، ولا أثر للفرق بينهما، وإنما يترتَّب الفرق على الوقف، فيتعيَّن إعلام من يختار الوقف على «كن» بوجه ذلك؛ وهو: أنَّ الخبر انتهى عند وقفه على «كن»، واستُؤنف من بعدُ كلامٌ آخر.', '710_shinqiti_baqarah:s2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '114', 'لأنَّ الفعل وجوابه حقُّهما الوصل لا الفصل؛ ولأنَّ الجملة في قراءة النصب لا تنتهي قبل تمام الآية.', '710_shinqiti_baqarah:s3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '118', 'فإنَّ الذي يترجَّح - والعلم عند الله - هو القول بما ذهب إليه ابن غلبون من تفصيل.', '710_shinqiti_baqarah:s4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '119', 'أنَّ الوقف على كلا القراءتين سائغٌ بشرط إعمال التقدير الذي نصَّ عليه المجيزون في قراءة الرفع؛ وهو تقدير النفي بمعنى: (ولستَ تُسأل)، أمّا من يرى الواو حاليةً فلا وقف له سائغًا إلا عند العمّاني', '710_shinqiti_baqarah:s5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '121', 'أنَّ قراءة الخبر بالفعل الماضي «واتَّخَذوا» لا يصحُّ الوقف قبلها على كلمة «وأمنا» على سبيل الاستحسان؛ وذلك لما يترتَّب على الوقف فيها من فصلٍ بين المعطوف والمعطوف عليه', '710_shinqiti_baqarah:s6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '121-122', 'أنَّ قراءة الأمر في كلمة «واتَّخِذوا» ينقطع الكلام قبلها ... ولذلك كان الوقف على آخر الخبر الأول أصحَّ وأولى وأبلغَ من وصل الكلام', '710_shinqiti_baqarah:s7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '124', 'بعد النظر في أقوال العلماء فإنَّا نجدهم اتفقوا على أنَّ قراءة الغَيبة يُوقف فيها على رأس الآية بلا خلاف، وإنَّما وقع الخلاف في قراءة الخطاب. والذي يترجَّح - والعلم عند الله - ما ذهب إليه النحاس والهمذاني من أنَّ الوقف على كلا القراءتين يكون على رأس الآية', '710_shinqiti_baqarah:s8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '128', 'فإنَّ الذي يترجَّح - والعلم عند الله تعالى - هو قول يعقوب وابن غلبون والسجاوندي والهمذاني الذين جعلوا الوقف في الآية مختصًّا بقراءة من يكسر الهمزة دون من يفتحها.', '710_shinqiti_baqarah:s9');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '130', 'من المهمّ التنبيه على أنَّ قراءة النصب أو الرفع في الكلمات الثلاث لم يذهب فيهما أحدٌ إلى جواز الوقف قبل «في الحج».', '710_shinqiti_baqarah:s10');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '130-131', 'فالذي يترجَّح - والعلم عند الله تعالى - هو ما ذهب إليه ابن غلبون من تفصيل الوقف على قراءة من يرفع الاسمين الأوَّلين وينصب الثالث، مع تقييد ذلك بإعمال "لا" عمل "ليس"', '710_shinqiti_baqarah:s11');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '133', 'والذي يترجَّح - والعلم عند الله تعالى - هو القول: بأنَّ الوقف يجوز عند «في ظلل من الغمام» على كلتا القراءتين', '710_shinqiti_baqarah:s12');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '136', 'فالذي يظهر - والعلم عند الله تعالى - هو ترجُّح قول ابن الأنباري، وأنَّه لا وقف إلا عند قوله تعالى: «فأتوهن من حيث أمركم الله».', '710_shinqiti_baqarah:s13');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '140', 'والذي يترجَّح - والعلم عند الله تعالى - هو ما ذهب إليه السجاوندي من القول بجواز الوقف على «ويذرون أزواجا» وإن كان الوصل أحسنَ في القراءتين كليهما', '710_shinqiti_baqarah:s14');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '142', 'والذي يترجَّح - والعلم عند الله تعالى - هو: القول بجواز الوقف على القراءتين ... مع العلم أنَّه في قراءة يعقوب يُفضَّل الوصل', '710_shinqiti_baqarah:s15');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '144-145', 'لاتفاق الجميع على أنَّ من رفع الراء سواءً كان فعله بالياء أو بالنون فالوقف له على «فهو خير لكم»، ومن قرأ بجزم الراء فهم متفقون أنَّه عطف كلمة «ونكفر» على جواب الشرط، فلا يجوز له فصل المعطوف عمّا عُطف عليه.', '710_shinqiti_baqarah:s16');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '146-147', 'لاتفاق الجميع على أنَّ من جزم الفعلين فهو يعطفهما على «يحاسبكم به الله» وبالتالي لا يقف على هذه الجملة ... واتفقوا كذلك على أنَّ من قرأ برفع الفعلين فله الوقف على «يحاسبكم به الله».', '710_shinqiti_baqarah:s17');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), NULL, '150', 'لاتفاق الجميع في الوقف على كلمة «ورسله» لمن قرأ بالنون «لا نفرق». ويبقى تفرُّد الجعبري عنهم في جعله الوقف على كلمة «ورسله» صالحًا لمن قرأ بالياء «لا يفرق» محلَّ نظر', '710_shinqiti_baqarah:s18');

-- 2:74:32
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:74:32'), 'tam', NULL, 'على قراءة الغيب «يعملون»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s1'), NULL, '109', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:74:37', NULL, 'يَعۡمَلُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:74:32'), 'hasan', NULL, 'على الخطاب «تعملون»، دون الابتداء بما بعده', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s1'), NULL, '109', 'في المطبوع «قراءة الوصل»، والمراد قراءة الخطاب') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:74:37', NULL, NULL))) v(w);

-- 2:117:10
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:117:10'), 'waqf', NULL, 'على رفع «فيكون» لمن قدّر الاستئناف', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s2'), NULL, '113', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:117:11', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:117:10'), 'la_waqf', NULL, 'على نصب «فيكون» جوابًا للأمر', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s3'), NULL, '114', 'ردّ قول الجعبري بجوازه') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:117:11', NULL, 'فَيَكُونَ'))) v(w);

-- 2:119:5
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:119:5'), 'waqf', NULL, 'على الجزم «ولا تسألْ» نهيًا مستأنفًا، ويُبتدأ بما بعده', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s4'), NULL, '118', 'رجّح تفصيل ابن غلبون') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:119:7', NULL, 'تَسۡـَٔلۡ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:119:5'), 'waqf', NULL, 'على الرفع «ولا تُسألُ» بتقدير النفي (ولستَ تُسأل)، لا على الحال', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s5'), NULL, '119', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:119:7', NULL, NULL))) v(w);

-- 2:125:6
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:125:6'), 'waqf_awla', NULL, 'على الأمر «واتَّخِذوا» بكسر الخاء', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s7'), NULL, '121-122', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:125:7', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:125:6'), 'la_waqf', NULL, 'على الخبر «واتَّخَذوا» بفتح الخاء، استحسانًا، لئلا يُفصل المعطوف', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s6'), NULL, '121', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:125:7', NULL, 'وَٱتَّخَذُواْ'))) v(w);

-- 2:139:14
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:139:14'), 'waqf', NULL, 'على الغيبة «أم يقولون»، بلا خلاف', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s8'), NULL, '124', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:140:2', NULL, 'يَقُولُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:139:14'), 'waqf', NULL, 'على الخطاب «أم تقولون» أيضًا', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s8'), NULL, '124', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:140:2', NULL, NULL))) v(w);

-- 2:165:23
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:165:23'), 'waqf', NULL, 'على كسر همزة «إن» في الموضعين', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s9'), NULL, '128', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:165:24', NULL, 'إِنَّ')), (wajh_at('2:165:28', NULL, 'وَإِنَّ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:165:23'), 'la_waqf', NULL, 'على فتح الهمزتين', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s9'), NULL, '128', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:165:24', NULL, NULL)), (wajh_at('2:165:28', NULL, NULL))) v(w);

-- 2:197:11
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:197:11'), 'waqf', NULL, 'على رفع «رفث» و«فسوق» ونصب «جدال»، بإعمال «لا» عمل «ليس»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s11'), NULL, '130-131', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:197:9', NULL, 'رَفَثٌ')), (wajh_at('2:197:11', NULL, 'فُسُوقٌ')), (wajh_at('2:197:13', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:197:11'), 'la_waqf', NULL, 'على نصب الثلاثة، فلا وقف قبل «في الحج»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s10'), NULL, '130', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:197:9', NULL, NULL)), (wajh_at('2:197:11', NULL, NULL)), (wajh_at('2:197:13', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:197:11'), 'la_waqf', NULL, 'على رفع الثلاثة، فلا وقف قبل «في الحج»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s10'), NULL, '130', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:197:9', NULL, 'رَفَثٌ')), (wajh_at('2:197:11', NULL, 'فُسُوقٌ')), (wajh_at('2:197:13', NULL, 'جِدَالٌ'))) v(w);

-- 2:210:10
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:210:10'), 'jaiz', NULL, 'على رفع «والملائكةُ» وخفضه', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s12'), NULL, '133', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:210:11', NULL, NULL)), (wajh_at('2:210:11', NULL, 'وَٱلۡمَلَٰٓئِكَةِ'))) v(w);

-- 2:222:14
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:222:14'), 'la_waqf', NULL, 'على القراءتين «يطهُرن» و«يطَّهَّرن»: لا وقف إلا عند «فأتوهن من حيث أمركم الله»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s13'), NULL, '136', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:222:14', NULL, NULL)), (wajh_at('2:222:14', NULL, 'يَطَّهَّرۡنَ'))) v(w);

-- 2:240:5
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:240:5'), 'jaiz', NULL, 'على نصب «وصيةً» ورفعها، والوصل أحسن فيهما', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s14'), NULL, '140', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:240:6', NULL, NULL)), (wajh_at('2:240:6', NULL, 'وَصِيَّةࣱ'))) v(w);

-- 2:269:4
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:269:4'), 'jaiz', NULL, 'على «ومن يؤتَ»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s15'), NULL, '142', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:269:6', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:269:4'), 'wasl_awla', NULL, 'على «ومن يؤتِ» (يعقوب)، والوقف جائز', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s15'), NULL, '142', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:269:6', NULL, 'يُؤۡتِ'))) v(w);

-- 2:271:12
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:271:12'), 'waqf', NULL, 'على رفع «ويكفرُ» بالياء أو بالنون', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s16'), NULL, '144-145', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:271:13', NULL, NULL)), (wajh_at('2:271:13', NULL, 'وَنُكَفِّرُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:271:12'), 'la_waqf', NULL, 'على جزم «ونكفرْ» عطفًا على جواب الشرط', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s16'), NULL, '144-145', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:271:13', NULL, 'وَنُكَفِّرۡ'))) v(w);

-- 2:284:17
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:284:17'), 'waqf', NULL, 'على رفع «فيغفر» و«يعذب»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s17'), NULL, '146-147', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:284:18', NULL, NULL)), (wajh_at('2:284:21', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:284:17'), 'la_waqf', NULL, 'على جزمهما، فلا وقف حتى «ويعذب من يشاء»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s17'), NULL, '146-147', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:284:18', NULL, 'فَيَغۡفِرۡ')), (wajh_at('2:284:21', NULL, 'وَيُعَذِّبۡ'))) v(w);

-- 2:285:14
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:285:14'), 'waqf', NULL, 'على «لا نفرق» بالنون، باتفاق', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s18'), NULL, '150', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:285:16', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:285:14'), 'la_waqf', NULL, 'على «لا يفرق» بالياء (يعقوب)، لتعلّقه بـ«كلٌّ آمن»', (SELECT id FROM sources WHERE short_title = 'أثر القراءات في الوقف والابتداء'), (SELECT id FROM source_texts WHERE notes = '710_shinqiti_baqarah:s18'), NULL, '150', 'قول الجعبري «صالح» عنده محلّ نظر') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:285:16', NULL, 'يُفَرِّقُ'))) v(w);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '710_shinqiti_baqarah:%';
