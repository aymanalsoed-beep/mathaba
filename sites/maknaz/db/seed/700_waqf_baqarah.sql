-- مولَّد بـ scripts/gen_waqf.py من data/waqf/700_baqarah.json — لا يُحرَّر يدويًا
-- أثر القراءات في الوقف والابتداء (١): البقرة — لطائف الإشارات للقسطلاني والمكتفى للداني
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, edition, muhaqqiq, publisher, khizana_book_id) VALUES ('لطائف الإشارات لفنون القراءات', 'لطائف الإشارات', 'شهاب الدين أحمد بن محمد القسطلاني', 923, 'kitab', 'qiraat', 'الأولى', 'خالد حسن أبو الجود', 'مكتبة أولاد الشيخ للتراث، الجيزة', '30041') ON CONFLICT (short_title) WHERE short_title IS NOT NULL DO NOTHING;
INSERT INTO sources (title, short_title, author, author_death_hijri, kind, science, edition, muhaqqiq, publisher, khizana_book_id) VALUES ('المكتفى في الوقف والابتدا', 'المكتفى', 'أبو عمرو عثمان بن سعيد الداني', 444, 'kitab', 'waqf', NULL, NULL, NULL, '26461') ON CONFLICT (short_title) WHERE short_title IS NOT NULL DO NOTHING;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), '3', '253', '﴿الْأَنْهارُ﴾: (ك)، و ﴿مِنْهُ الْماءُ﴾، و ﴿خَشْيَةِ اللهِ﴾ على خطاب ﴿تَعْمَلُونَ﴾ لاتصاله بالخطاب السّابق في ﴿قَسَتْ قُلُوبُكُمْ،﴾ أو (ت) على قراءة الغيب لأنّ تاليه استئناف إخبار من الله - تعالى - فهو بذلك منقطع ممّا قبله (ك).', '700_baqarah:q74');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), '3', '268', '﴿وَأَمْناً﴾: (ك) على قراءة كسر خاء اللاحق، أو (ت) وفاقا لابن الجزري، (ك) على قراءة الفتح وفاقا له، أو (ن) وفاقا للعماني (ك) على الفتح.', '700_baqarah:q125');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), '3', '280', '﴿إِذْ يَرَوْنَ الْعَذابَ﴾: (ك) على قراءة كسر همزة إنّ في الموضعين على الاستئناف، / (ن) على فتحهما.', '700_baqarah:q165');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), '3', '318', '﴿خَيْرٌ لَكُمْ﴾: على قراءة الرفع في «ونكفّر» (ن) على الجزم لعطفه على جواب الشرط.', '700_baqarah:q271');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), '3', '322', '﴿مِنَ الشُّهَداءِ﴾: (ك) على قراءة كسر همزة التّالي على أنّ «(إن)» للشرط وجوابه ﴿فَتُذَكِّرَ،﴾ (ن) على الفتح لتعلق السابقة.', '700_baqarah:q282');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), '3', '324', '﴿يُحاسِبْكُمْ بِهِ اللهُ﴾: (ك) على رفع ﴿فَيَغْفِرُ﴾ و ﴿يُعَذِّبُ﴾ (ح) على قراءة الجزم.', '700_baqarah:q284');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), '3', '324', '﴿وَالْمُؤْمِنُونَ﴾: (ك). ﴿وَرُسُلِهِ﴾: (ك).', '700_baqarah:q285');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'المكتفى'), NULL, '23', '﴿من خشية الله﴾ كاف على قراءة من قرأ: ﴿وما الله بغافل عما تعملون﴾ بالتاء، لأنه متصل بالخطاب المتقدم في قوله ﴿ثم قست قلوبكم﴾ . ومن قرأ ذلك بالياء فالوقف على ﴿من خشية الله﴾ تام لأن ما بعده استئناف إخبار من الله ﷿ بذلك فهو منقطع مما قبله.', '700_baqarah:d74');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'المكتفى'), NULL, '26', '﴿وأمناً﴾ تام على قراءة من قرأ ﴿واتخذوا﴾ بكسر الخاء على الأمر بالاتخاذ.', '700_baqarah:d125');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'المكتفى'), NULL, '28', '﴿إذ يرون العذاب﴾ وقف [حسن] على قراءة من قرأ ﴿ولو ترى الذين ظلموا﴾ بالتاء لأن ((أن)) منصوبة على التكرير بتقدير: ولو ترى الذين ظلموا إذ يرون العذاب ترى أن ترون أن القوة لله. ومن قرأ بالياء لم يقف على ((العذاب)) لأن ((أن)) منصوبة بـ ((يرى)) ، وهي كافية من الاسم والخبر، فلا يكفي الوقف قبلها ولا يحسن.', '700_baqarah:d165');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'المكتفى'), NULL, '35', 'ومن قرأ ﴿ويكفر عنكم﴾ [بالرفع] سواء قرأ بالنون أو بالياء وقف على قوله ﴿فهو خيرٌ لكم﴾ وكان كافياً، لأنه قطعه مما قبله، وعطف جمله على جملة. ومن قرأ ((ويكفر)) بالجزم لم يقف على ((فهو خير لكم)) لأن ((ويكفر)) معطوف على موضع الفاء من ((فهو)) فلا يقطع من ذلك.', '700_baqarah:d271');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'المكتفى'), NULL, '36', 'ومن قرأ ﴿فيغفر لمن يشاء ويعذب من يشاء﴾ بالرفع جميعاً حسن له أن يقف على قوله ﴿به الله﴾ لأنهما مستأنفان. ومن جزمهما لم يقف على ذلك لأنهما معطوفان على جواب الشرط في قوله ((يحاسبكم به)) فلا يقطعان منه.', '700_baqarah:d284');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'المكتفى'), NULL, '36', '﴿والمؤمنون﴾ كاف. ومثله ﴿ورسله﴾ على قراءة من قرأ ﴿لا نفرق﴾ بالنون لأن ذلك منقطع مما قبله. وقرأ يعقوب الحضرمي وغيره: ﴿لا يفرق﴾ بالياء، فعلى هذه القراءة لا يوقف على ((رسله)) لأن ((لا يفرق)) راجع إلى ((كل)) في قوله ﴿كل آمن بالله﴾ ولا يقطع منه.', '700_baqarah:d285');

-- 2:74:32
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:74:32'), 'kafi', NULL, 'على الخطاب في «تعملون»', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q74'), '3', '253', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:74:37', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:74:32'), 'tam', NULL, 'على قراءة الغيب «يعملون»', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q74'), '3', '253', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:74:37', NULL, 'يَعۡمَلُونَ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:74:32'), 'kafi', NULL, 'على «تعملون» بالتاء', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d74'), NULL, '23', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:74:37', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:74:32'), 'tam', NULL, 'على «يعملون» بالياء', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d74'), NULL, '23', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:74:37', NULL, 'يَعۡمَلُونَ'))) v(w);

-- 2:125:6
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:125:6'), 'kafi', 'tam', 'على كسر خاء «واتخذوا»، والتمام وفاقًا لابن الجزري', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q125'), '3', '268', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:125:7', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:125:6'), 'kafi', 'naqis', 'على فتح الخاء وفاقًا لابن الجزري، والنقص وفاقًا للعماني', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q125'), '3', '268', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:125:7', NULL, 'وَٱتَّخَذُواْ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:125:6'), 'tam', NULL, 'على كسر الخاء (الأمر بالاتخاذ)', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d125'), NULL, '26', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:125:7', NULL, NULL))) v(w);

-- 2:165:23
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:165:23'), 'kafi', NULL, 'على كسر همزة «إن» في الموضعين، استئنافًا', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q165'), '3', '280', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:165:24', NULL, 'إِنَّ')), (wajh_at('2:165:28', NULL, 'وَإِنَّ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:165:23'), 'naqis', NULL, 'على فتح الهمزتين', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q165'), '3', '280', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:165:24', NULL, NULL)), (wajh_at('2:165:28', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:165:23'), 'waqf', NULL, 'على «ولو ترى» بالتاء', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d165'), NULL, '28', '«حسن» بين معقوفين زيادة المحقق') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:165:18', NULL, 'تَرَى'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:165:23'), 'la_waqf', NULL, 'على «ولو يرى» بالياء', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d165'), NULL, '28', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:165:18', NULL, NULL))) v(w);

-- 2:271:12
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:271:12'), 'naqis', NULL, 'على جزم «ونكفر» عطفًا على جواب الشرط', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q271'), '3', '318', 'لم يذكر درجته على الرفع') RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:271:13', NULL, 'وَنُكَفِّرۡ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:271:12'), 'kafi', NULL, 'على رفع «ويكفر» بالنون أو بالياء', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d271'), NULL, '35', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:271:13', NULL, NULL)), (wajh_at('2:271:13', NULL, 'وَنُكَفِّرُ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:271:12'), 'la_waqf', NULL, 'على الجزم', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d271'), NULL, '35', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:271:13', NULL, 'وَنُكَفِّرۡ'))) v(w);

-- 2:282:65
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:282:65'), 'kafi', NULL, 'على كسر همزة «إن تضل» شرطًا', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q282'), '3', '322', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:282:66', NULL, 'إِن'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:282:65'), 'naqis', NULL, 'على الفتح', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q282'), '3', '322', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:282:66', NULL, NULL))) v(w);

-- 2:284:17
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:284:17'), 'kafi', NULL, 'على رفع «فيغفر» و«يعذب»', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q284'), '3', '324', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:284:18', NULL, NULL)), (wajh_at('2:284:21', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:284:17'), 'hasan', NULL, 'على جزمهما', (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q284'), '3', '324', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:284:18', NULL, 'فَيَغۡفِرۡ')), (wajh_at('2:284:21', NULL, 'وَيُعَذِّبۡ'))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:284:17'), 'waqf', NULL, 'على رفعهما: «حسن له أن يقف»، لأنهما مستأنفان', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d284'), NULL, '36', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:284:18', NULL, NULL)), (wajh_at('2:284:21', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:284:17'), 'la_waqf', NULL, 'على جزمهما، عطفًا على جواب الشرط', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d284'), NULL, '36', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:284:18', NULL, 'فَيَغۡفِرۡ')), (wajh_at('2:284:21', NULL, 'وَيُعَذِّبۡ'))) v(w);

-- 2:285:14
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:285:14'), 'kafi', NULL, NULL, (SELECT id FROM sources WHERE short_title = 'لطائف الإشارات'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:q285'), '3', '324', 'لم يقيده بقراءة') RETURNING id)
SELECT 1 FROM j;
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:285:14'), 'kafi', NULL, 'على «لا نفرق» بالنون', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d285'), NULL, '36', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:285:16', NULL, NULL))) v(w);
WITH j AS (INSERT INTO waqf_judgments (point_id, grade, grade_alt, condition, source_id, source_text_id, volume, page, notes)
  VALUES (waqf_point('2:285:14'), 'la_waqf', NULL, 'على «لا يفرق» بالياء، لرجوعه إلى «كل»', (SELECT id FROM sources WHERE short_title = 'المكتفى'), (SELECT id FROM source_texts WHERE notes = '700_baqarah:d285'), NULL, '36', NULL) RETURNING id)
INSERT INTO waqf_judgment_wujuh (judgment_id, wajh_id) SELECT j.id, v.w FROM j CROSS JOIN (VALUES (wajh_at('2:285:16', NULL, 'يُفَرِّقُ'))) v(w);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '700_baqarah:%';
