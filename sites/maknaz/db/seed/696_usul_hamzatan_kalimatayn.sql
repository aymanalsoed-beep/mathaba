-- مولَّد بـ scripts/gen_usul.py من data/usul/696_hamzatan_kalimatayn.json — لا يُحرَّر يدويًا
-- الأصول (٨): الهمزتان من كلمتين على الشاطبية والدرة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '92', 'وهو أبو عمرو البصري أسقط، أي: حذف في قراءته الهمزة الأولى من المتفقتين في الحركة', '696_hamzatan_kalimatayn:x1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '92', 'ثم ذكر الناظم: أن قالون والبزي وافقا أبا عمرو على إسقاط الهمزة الأولى أو الثانية على الخلاف السابق في المفتوحتين', '696_hamzatan_kalimatayn:x2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '92', 'وأما غير المفتوحتين من المكسورتين والمضمومتين؛ فإنهما يسهلان الأولى من كل منهما بين بين فتسهل المكسورة بينها وبين الياء، وتسهل المضمومة بينها وبين الواو', '696_hamzatan_kalimatayn:x3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '93', 'فيكون لورش وقنبل في الهمزة الثانية وجهان: التسهيل، والإبدال؛ فحينئذ لا يكون لهما في الأولى إلا التحقيق', '696_hamzatan_kalimatayn:x4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '94', 'بيان لوجه ثالث عن ورش خاصة في هذين الموضعين وهما هؤُلاءِ إِنْ كُنْتُمْ صادِقِينَ في البقرة: عَلَى الْبِغاءِ إِنْ أَرَدْنَ في النور وهو أن بعض أهل الأداء عن ورش قرأ في هذين الموضعين بياء مكسورة.', '696_hamzatan_kalimatayn:x5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '94', 'وباقي القراء يحققون في الهمزتين معا.', '696_hamzatan_kalimatayn:x6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '95', 'يعني: أن المشار إليهم بكلمة (سما) وهم: نافع، وابن كثير، وأبو عمرو يسهلون الهمزة الأخرى من الهمزتين المختلفتين في الحركة', '696_hamzatan_kalimatayn:x7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '96', 'تسهل كالياء، أي تكون بين الهمزة والياء، وإن الهمزة الثانية المضمومة في النوع الثاني تسهل كالواو أي تكون بين الهمزة والواو', '696_hamzatan_kalimatayn:x8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '96', 'فالهمزة الثانية المفتوحة في نحو: نَشاءُ أَصَبْناهُمْ أبدلت واوا، والهمزة الثانية المفتوحة في نحو: مِنَ السَّماءِ أَوِ ائْتِنا أبدلت ياء', '696_hamzatan_kalimatayn:x9');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '96', 'ثم بين كيفية تغيير النوع الخامس فذكر فيه وجهين: الأول: أن تسهل همزته بينها وبين الياء', '696_hamzatan_kalimatayn:x10');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '96', 'والوجه الثاني: أن تبدل الهمزة الثانية المكسورة واوا محضة', '696_hamzatan_kalimatayn:x11');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '25', 'يعنى أن مرموزى ألف إذا وطاء طرى وهما أبو جعفر ورويس قرآ بتسهيل الهمزة الثانية من همزتى القطع المتلاصقتين من كلمتين فى حال اتفاقهما فى الشكل فى جميع الباب، قولاً واحداً وبقيا على أصليهما فى حال الاختلاف.', '696_hamzatan_kalimatayn:y1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '25', 'يعنى أن مرموز ياء يعى وهو روح قرأ بتحقيق الهمزتين المذكورتين فى حالهما المذكور، كما حققهما فى حال اختلافهما فى الشكل', '696_hamzatan_kalimatayn:y2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '10-11', 'أى إن خالف واحد من هؤلاء الثلاثة أصله فى الحروف المختلف فيها ذكره مع ترجمته ورمزه أو صريحه، وإن لم يخالفه بأن اتفق معه فى الترجمة أهمل ذكره وأحال إلى ما ذكر لأصله فى الشاطبية مثلاً إن خالف أبو جعفر نافعاً ذكره، وإن اتفق معه أهمل ذكره.', '696_hamzatan_kalimatayn:bahja_asl');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 27, 'وَحَالَ اتِّفَاقٍ سَهِّلِ الثَّانِ إِذْ طَرَا', 'وَحَقِّقْهُمَا كَالاِخْتِلافِ يَعِيْ وِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 197, 'أَسْقَطَ الاُوْلَى فِى اتِّفَاَقٍ زِنْ غَدَا', 'خُلْفُهُمَا حُزْ وَبِفَتْحٍ بِنْ هُدَى', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 199, 'وَسَهَّلَ الأُخْرَى رُوَيْسٌ قُنْبُلُ', 'وَرْشٌ وَثَامِنٌ وَقِيلَ تُبْدَلُ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 200, 'مَدًّا زَكَا جُودًا وَعَنْهُ هَؤُلاَ', 'إِنْ وَالْبِغَا إِنْ كَسْرَ يَاءٍ أَبْدِلاَ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 202, 'وَأَسْقَطَ الأُولَى في اتِّفَاقِهِمَا مَعًا', 'إِذَا كَانَتَا مِنْ كِلْمَتَيْنِ فَتَى الْعُلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 204, 'وَقَالُونُ وَالْبَزِّيُّ في الْفَتْحِ وَافَقَا', 'وَفي غَيْرِهِ كَالْياَ وَكَالْوَاوِ سَهَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 206, 'وَالاُخْرَى كَمَدٍّ عِنْدَ وَرْشٍ وَقُنْبُلٍ', 'وَقَدْ قِيلَ مَحْضُ المَدِّ عَنْهَا تَبَدَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 198, 'وَسَهَّلًا فِى الكَسْرِ وَالضَّمِّ وَفِي', 'بِالسُّوءِ وَالنَّبِيءِ اِلادْغَامُ اصْطُفِي', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 207, 'وَفي هؤُلاَ إِنْ وَالْبِغَا إِنْ لِوَرْشِهِمْ', 'بِيَاءٍ خَفِيفِ الْكَسْرِ بَعْضُهُمُ تَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 201, 'وَعِنْدَ الاِخْتِلاَفِ الاُخْرَى سَهِّلَنْ', 'حِرْمٌ حَوَى غِنًا وَمِثْلُ السُّوءُ إِنْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 202, 'فَالْوَاوُ أَوْ كَالْيا وَكَالسَّمَاءِ أَوْ', 'تَشَاءُ أَنْتَ فَباِلاِبْدَالِ وَعَوْا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 209, 'وَتَسْهِيلُ الاُخْرَى في اخْتِلاَفِهِماَ سَمَا', 'تَفِيءَ إِلَى مَعْ جَاءَ أُمَّةً انْزِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 210, 'نَشَاءُ أَصَبْنَا والسَّماءِ أَوِ ائْتِنَا', 'فَنَوْعَانِ قُلْ كالْيَا وَكَالْوَاوِ سُهِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 211, 'وَنَوْعَانِ مِنْهَا أُبْدِلاَ مِنْهُمَا وَقُلْ', 'يَشَاءُ إِلى كالْيَاءِ أَقْيَسُ مَعْدِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 212, 'وَعَنْ أَكْثَرِ الْقُرَّاءِ تُبْدَلُ وَاوُهَا', 'وَكُلٌّ بِهَمْزِ الْكُلِّ يَبْدَا مُفَصِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- الهمزتان المفتوحتان من كلمتين: 29 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), 'الهمزتان المفتوحتان من كلمتين', 'المتفقتان المفتوحتان (جاء أمرنا): يسقط الأولى أبو عمرو وقالون والبزي، ويغير الثانية ورش وقنبل بالتسهيل أو الإبدال، وأبو جعفر ورويس بالتسهيل، ويحققهما الباقون.', '{"fn": "hamzatan2", "args": {"kind": "FF"}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x1'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('البزي'), riwaya('ابن كثير', 'البزي'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('4:5:3', '4:5:4', 'ٱلسُّفَهَآءَ أَمۡوَٰلَكُمُ'),
  ('4:43:27', '4:43:28', 'جَآءَ أَحَدࣱ'),
  ('5:6:29', '5:6:30', 'جَآءَ أَحَدࣱ'),
  ('6:61:10', '6:61:11', 'جَآءَ أَحَدَكُمُ'),
  ('7:34:5', '7:34:6', 'جَآءَ أَجَلُهُمۡ'),
  ('7:47:4', '7:47:5', 'تِلۡقَآءَ أَصۡحَٰبِ'),
  ('10:49:16', '10:49:17', 'جَآءَ أَجَلُهُمۡ'),
  ('11:40:3', '11:40:4', 'جَآءَ أَمۡرُنَا'),
  ('11:58:2', '11:58:3', 'جَآءَ أَمۡرُنَا'),
  ('11:66:2', '11:66:3', 'جَآءَ أَمۡرُنَا'),
  ('11:76:7', '11:76:8', 'جَآءَ أَمۡرُ'),
  ('11:82:2', '11:82:3', 'جَآءَ أَمۡرُنَا'),
  ('11:94:2', '11:94:3', 'جَآءَ أَمۡرُنَا'),
  ('11:101:18', '11:101:19', 'جَآءَ أَمۡرُ'),
  ('15:61:2', '15:61:3', 'جَآءَ ءَالَ'),
  ('15:67:1', '15:67:2', 'وَجَآءَ أَهۡلُ'),
  ('16:61:17', '16:61:18', 'جَآءَ أَجَلُهُمۡ'),
  ('22:65:16', '22:65:17', 'ٱلسَّمَآءَ أَن'),
  ('23:27:9', '23:27:10', 'جَآءَ أَمۡرُنَا'),
  ('23:99:3', '23:99:4', 'جَآءَ أَحَدَهُمُ'),
  ('25:57:9', '25:57:10', 'شَآءَ أَن'),
  ('33:24:8', '33:24:9', 'شَآءَ أَوۡ'),
  ('35:45:19', '35:45:20', 'جَآءَ أَجَلُهُمۡ'),
  ('40:78:25', '40:78:26', 'جَآءَ أَمۡرُ'),
  ('47:18:9', '47:18:10', 'جَآءَ أَشۡرَاطُهَاۚ'),
  ('54:41:2', '54:41:3', 'جَآءَ ءَالَ'),
  ('57:14:15', '57:14:16', 'جَآءَ أَمۡرُ'),
  ('63:11:6', '63:11:7', 'جَآءَ أَجَلُهَاۚ'),
  ('80:22:3', '80:22:4', 'شَآءَ أَنشَرَهُۥ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y2'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:bahja_asl'), NULL::text, '10-11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإسقاط الأولى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x1'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x2'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x2'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 202) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 204) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الثانية' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الثانية حرف مد' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان المفتوحتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهمزتان المكسورتان من كلمتين: 12 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), 'الهمزتان المكسورتان من كلمتين', 'المتفقتان المكسورتان (من السماء إن): يسقط الأولى أبو عمرو، ويسهلها قالون والبزي، ويغير الثانية ورش وقنبل بالتسهيل أو الإبدال، وأبو جعفر ورويس بالتسهيل، ويحققهما الباقون.', '{"fn": "hamzatan2", "args": {"kind": "KK", "exclude": ["12:53:7", "2:31:12", "24:33:32"]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x1'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('البزي'), riwaya('ابن كثير', 'البزي'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('4:22:7', '4:22:8', 'ٱلنِّسَآءِ إِلَّا'),
  ('4:24:3', '4:24:4', 'ٱلنِّسَآءِ إِلَّا'),
  ('11:71:7', '11:71:8', 'وَرَآءِ إِسۡحَٰقَ'),
  ('17:102:6', '17:102:7', 'هَٰٓؤُلَآءِ إِلَّا'),
  ('26:187:5', '26:187:6', 'ٱلسَّمَآءِ إِن'),
  ('32:5:4', '32:5:5', 'ٱلسَّمَآءِ إِلَى'),
  ('33:32:6', '33:32:7', 'ٱلنِّسَآءِ إِنِ'),
  ('33:55:11', '33:55:12', 'أَبۡنَآءِ إِخۡوَٰنِهِنَّ'),
  ('34:9:22', '34:9:23', 'ٱلسَّمَآءِۚ إِنَّ'),
  ('34:40:7', '34:40:8', 'أَهَٰٓؤُلَآءِ إِيَّاكُمۡ'),
  ('38:15:3', '38:15:4', 'هَٰٓؤُلَآءِ إِلَّا'),
  ('43:84:4', '43:84:5', 'ٱلسَّمَآءِ إِلَٰهࣱ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y2'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:bahja_asl'), NULL::text, '10-11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإسقاط الأولى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x1'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 202) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الأولى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x3'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x3'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 204) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الثانية' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الثانية حرف مد' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان المكسورتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «هؤلاء إن» و«البغاء إن»: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), '«هؤلاء إن» و«البغاء إن»', 'كالمكسورتين، ولورش فيهما وجه ثالث: إبدال الثانية ياء مكسورة.', '{"fn": "hamzatan2", "args": {"kind": "KK", "only": ["2:31:12", "24:33:32"]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x5'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('البزي'), riwaya('ابن كثير', 'البزي'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:31:12', '2:31:13', 'هَٰٓؤُلَآءِ إِن'),
  ('24:33:32', '24:33:33', 'ٱلۡبِغَآءِ إِنۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y2'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:bahja_asl'), NULL::text, '10-11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإسقاط الأولى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x1'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 202) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الأولى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x3'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x3'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 204) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الثانية' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الثانية حرف مد' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الثانية ياء مكسورة' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x5'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 207) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 200);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«هؤلاء إن» و«البغاء إن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهمزتان المضمومتان من كلمتين: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), 'الهمزتان المضمومتان من كلمتين', '«أولياء أولئك» (الأحقاف): يسقط الأولى أبو عمرو، ويسهلها قالون والبزي، ويغير الثانية ورش وقنبل بالتسهيل أو الإبدال، وأبو جعفر ورويس بالتسهيل، ويحققهما الباقون.', '{"fn": "hamzatan2", "args": {"kind": "DD"}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x1'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('البزي'), riwaya('ابن كثير', 'البزي'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('46:32:14', '46:32:15', 'أَوۡلِيَآءُۚ أُوْلَٰٓئِكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x6'), NULL::text, '94'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y2'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:bahja_asl'), NULL::text, '10-11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإسقاط الأولى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x1'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 202) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الأولى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x3'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x3'), NULL::text, '92'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 204) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الثانية' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الثانية حرف مد' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x4'), NULL::text, '93'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 197) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 198) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 199);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان المضمومتان من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهمزتان: المفتوحة ثم المكسورة من كلمتين: 17 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), 'الهمزتان: المفتوحة ثم المكسورة من كلمتين', 'المختلفتان (تفيء إلى): يغير الثانية نافع وابن كثير وأبو عمرو وأبو جعفر ورويس تسهيل الثانية كالياء، ويحققها الباقون.', '{"fn": "hamzatan2", "args": {"kind": "FK"}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('نافع'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:133:3', '2:133:4', 'شُهَدَآءَ إِذۡ'),
  ('5:14:16', '5:14:17', 'وَٱلۡبَغۡضَآءَ إِلَىٰ'),
  ('5:64:30', '5:64:31', 'وَٱلۡبَغۡضَآءَ إِلَىٰ'),
  ('5:101:7', '5:101:8', 'أَشۡيَآءَ إِن'),
  ('6:144:19', '6:144:20', 'شُهَدَآءَ إِذۡ'),
  ('9:23:8', '9:23:9', 'أَوۡلِيَآءَ إِنِ'),
  ('9:28:23', '9:28:24', 'شَآءَۚ إِنَّ'),
  ('10:66:17', '10:66:18', 'شُرَكَآءَۚ إِن'),
  ('12:24:15', '12:24:16', 'وَٱلۡفَحۡشَآءَۚ إِنَّهُۥ'),
  ('12:58:1', '12:58:2', 'وَجَآءَ إِخۡوَةُ'),
  ('18:102:9', '18:102:10', 'أَوۡلِيَآءَۚ إِنَّآ'),
  ('21:45:8', '21:45:9', 'ٱلدُّعَآءَ إِذَا'),
  ('26:69:3', '26:69:4', 'نَبَأَ إِبۡرَٰهِيمَ'),
  ('27:80:8', '27:80:9', 'ٱلدُّعَآءَ إِذَا'),
  ('30:52:8', '30:52:9', 'ٱلدُّعَآءَ إِذَا'),
  ('32:27:5', '32:27:6', 'ٱلۡمَآءَ إِلَى'),
  ('49:9:17', '49:9:18', 'تَفِيٓءَ إِلَىٰٓ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y2'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:bahja_asl'), NULL::text, '10-11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الثانية كالياء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x8'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x8'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x8'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 209) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 210) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 211) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهمزتان: المفتوحة ثم المضمومة من كلمتين: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), 'الهمزتان: المفتوحة ثم المضمومة من كلمتين', 'المختلفتان (جاء أمة): يغير الثانية نافع وابن كثير وأبو عمرو وأبو جعفر ورويس تسهيل الثانية كالواو، ويحققها الباقون.', '{"fn": "hamzatan2", "args": {"kind": "FD"}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المضمومة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('نافع'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المضمومة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المضمومة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المضمومة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المضمومة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('23:44:7', '23:44:8', 'جَآءَ أُمَّةࣰ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y2'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:bahja_asl'), NULL::text, '10-11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الثانية كالواو' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x8'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x8'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x8'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 209) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 210) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 211) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان: المفتوحة ثم المضمومة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهمزتان: المضمومة ثم المفتوحة من كلمتين: 11 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), 'الهمزتان: المضمومة ثم المفتوحة من كلمتين', 'المختلفتان (نشاء أصبنا): يغير الثانية نافع وابن كثير وأبو عمرو وأبو جعفر ورويس إبدال الثانية واوًا، ويحققها الباقون.', '{"fn": "hamzatan2", "args": {"kind": "DF"}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('نافع'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:13:12', '2:13:13', 'ٱلسُّفَهَآءُۗ أَلَآ'),
  ('7:100:11', '7:100:12', 'نَشَآءُ أَصَبۡنَٰهُم'),
  ('7:155:33', '7:155:34', 'تَشَآءُۖ أَنتَ'),
  ('9:37:25', '9:37:26', 'سُوٓءُ أَعۡمَٰلِهِمۡۗ'),
  ('11:44:5', '11:44:6', 'وَيَٰسَمَآءُ أَقۡلِعِي'),
  ('12:43:17', '12:43:18', 'ٱلۡمَلَأُ أَفۡتُونِي'),
  ('14:27:18', '14:28:1', 'يَشَآءُ أَلَمۡ'),
  ('27:32:3', '27:32:4', 'ٱلۡمَلَؤُاْ أَفۡتُونِي'),
  ('27:38:3', '27:38:4', 'ٱلۡمَلَؤُاْ أَيُّكُمۡ'),
  ('41:28:2', '41:28:3', 'جَزَآءُ أَعۡدَآءِ'),
  ('60:4:27', '60:4:28', 'وَٱلۡبَغۡضَآءُ أَبَدًا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y2'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:bahja_asl'), NULL::text, '10-11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الثانية واوًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x9'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x9'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x9'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 209) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 210) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 211) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهمزتان: المكسورة ثم المفتوحة من كلمتين: 16 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), 'الهمزتان: المكسورة ثم المفتوحة من كلمتين', 'المختلفتان (من السماء أو): يغير الثانية نافع وابن كثير وأبو عمرو وأبو جعفر ورويس إبدال الثانية ياءً، ويحققها الباقون.', '{"fn": "hamzatan2", "args": {"kind": "KF"}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المكسورة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('نافع'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المكسورة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المكسورة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المكسورة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المكسورة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:235:9', '2:235:10', 'ٱلنِّسَآءِ أَوۡ'),
  ('2:282:65', '2:282:66', 'ٱلشُّهَدَآءِ أَن'),
  ('4:51:15', '4:51:16', 'هَٰٓؤُلَآءِ أَهۡدَىٰ'),
  ('7:28:16', '7:28:17', 'بِٱلۡفَحۡشَآءِۖ أَتَقُولُونَ'),
  ('7:38:28', '7:38:29', 'هَٰٓؤُلَآءِ أَضَلُّونَا'),
  ('7:50:10', '7:50:11', 'ٱلۡمَآءِ أَوۡ'),
  ('8:32:15', '8:32:16', 'ٱلسَّمَآءِ أَوِ'),
  ('12:76:4', '12:76:5', 'وِعَآءِ أَخِيهِ'),
  ('12:76:9', '12:76:10', 'وِعَآءِ أَخِيهِۚ'),
  ('21:99:3', '21:99:4', 'هَٰٓؤُلَآءِ ءَالِهَةࣰ'),
  ('25:17:12', '25:17:13', 'هَٰٓؤُلَآءِ أَمۡ'),
  ('25:40:8', '25:40:9', 'ٱلسَّوۡءِۚ أَفَلَمۡ'),
  ('26:4:6', '26:4:7', 'ٱلسَّمَآءِ ءَايَةࣰ'),
  ('33:55:14', '33:55:15', 'أَبۡنَآءِ أَخَوَٰتِهِنَّ'),
  ('67:16:4', '67:16:5', 'ٱلسَّمَآءِ أَن'),
  ('67:17:5', '67:17:6', 'ٱلسَّمَآءِ أَن');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y2'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:bahja_asl'), NULL::text, '10-11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الثانية ياءً' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x9'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x9'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x9'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 209) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 210) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 211) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان: المكسورة ثم المفتوحة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهمزتان: المضمومة ثم المكسورة من كلمتين: 21 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), 'الهمزتان: المضمومة ثم المكسورة من كلمتين', 'المختلفتان (يشاء إلى): لنافع وابن كثير وأبي عمرو وأبي جعفر ورويس في الثانية وجهان: التسهيل كالياء، وإبدالها واوًا، ويحققها الباقون.', '{"fn": "hamzatan2", "args": {"kind": "DK"}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('نافع'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('نافع'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:142:18', '2:142:19', 'يَشَآءُ إِلَىٰ'),
  ('2:213:46', '2:213:47', 'يَشَآءُ إِلَىٰ'),
  ('2:282:74', '2:282:75', 'ٱلشُّهَدَآءُ إِذَا'),
  ('3:13:23', '3:13:24', 'يَشَآءُۚ إِنَّ'),
  ('3:47:15', '3:47:16', 'يَشَآءُۚ إِذَا'),
  ('6:83:10', '6:83:11', 'نَّشَآءُۗ إِنَّ'),
  ('7:188:21', '7:188:22', 'ٱلسُّوٓءُۚ إِنۡ'),
  ('10:25:8', '10:25:9', 'يَشَآءُ إِلَىٰ'),
  ('11:87:16', '11:87:17', 'نَشَٰٓؤُاْۖ إِنَّكَ'),
  ('12:100:42', '12:100:43', 'يَشَآءُۚ إِنَّهُۥ'),
  ('22:5:31', '22:5:32', 'نَشَآءُ إِلَىٰٓ'),
  ('24:6:7', '24:6:8', 'شُهَدَآءُ إِلَّآ'),
  ('24:45:25', '24:45:26', 'يَشَآءُۚ إِنَّ'),
  ('24:46:8', '24:46:9', 'يَشَآءُ إِلَىٰ'),
  ('27:29:3', '27:29:4', 'ٱلۡمَلَؤُاْ إِنِّيٓ'),
  ('35:1:18', '35:1:19', 'يَشَآءُۚ إِنَّ'),
  ('35:15:4', '35:15:5', 'ٱلۡفُقَرَآءُ إِلَى'),
  ('35:28:13', '35:28:14', 'ٱلۡعُلَمَٰٓؤُاْۗ إِنَّ'),
  ('42:27:13', '42:27:14', 'يَشَآءُۚ إِنَّهُۥ'),
  ('42:49:10', '42:49:11', 'يَشَآءُ إِنَٰثࣰا'),
  ('42:51:19', '42:51:20', 'يَشَآءُۚ إِنَّهُۥ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x7'), NULL::text, '95'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y2'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:bahja_asl'), NULL::text, '10-11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الثانية كالياء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x10'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x10'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x10'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), true, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 211) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الثانية واوًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x11'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x11'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:x11'), NULL::text, '96'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), true, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '696_hamzatan_kalimatayn:y1'), NULL::text, '25'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 212) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 201) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 202);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان: المضمومة ثم المكسورة من كلمتين' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '696_hamzatan_kalimatayn:%';
