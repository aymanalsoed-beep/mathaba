-- مولَّد بـ scripts/gen_usul.py من data/usul/041_ha_damir.json — لا يُحرَّر يدويًا
-- الأصول: ضم هاء ضمير الجمع والمثنى وكسرها، وميم الجمع قبل ساكن، على الشاطبية والدرة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO abwab (name, parent_id, sort_order) VALUES ('هاء ضمير الجمع والمثنى', (SELECT id FROM abwab WHERE name = 'سورة أم القرآن'), 2) ON CONFLICT (name) DO NOTHING;
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '51', 'قرأ حمزة هذه الكلمات عَلَيْهِمْ إِلَيْهِمْ لَدَيْهِمْ بضم الهاء في حالي الوقف والوصل في جميع القرآن الكريم، سواء كان بعد الكلمات متحرك', '041_ha_damir:hamza');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '51', 'وقرأ غير حمزة هذه الكلمات الثلاث في جميع القرآن بكسر الهاء، ويؤخذ كسر الهاء من اللفظ.', '041_ha_damir:ghayr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '52', 'ذكر هنا حكمها إذا وقعت قبل ساكن فأمر بضمها من غير صلة إذا وقعت قبل ساكن، لكل القراء نحو وَأَنْتُمُ الْأَعْلَوْنَ، مِنْهُمُ الْمُؤْمِنُونَ', '041_ha_damir:sakin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '52', 'ثم بين أن (فتى العلا) وهو أبو عمرو البصري قرأ بكسر الميم إذا وقعت بعد الهاء بشرط أن يكون قبل الهاء حرف مكسور نحو فِي قُلُوبِهِمُ الْعِجْلَ، وَقَتْلَهُمُ الْأَنْبِياءَ. أو ياء ساكنة نحو يَوْمَئِذٍ يُوَفِّيهِمُ اللَّهُ، يُرِيهِمُ اللَّهُ أَعْمالَهُمْ، عَلَيْهِمُ الْقِتالُ، إِلَيْهِمُ اثْنَيْنِ، ولا يخفى أنه يسكن الميم عند الوقف', '041_ha_damir:aa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '52', 'ثم ذكر أن المرموز لهما بالشين وهما: حمزة والكسائي قرآ بضم كسر الهاء، مع ضم الميم، في حال الوصل إذا وقعت الهاء بعد حرف مكسور أو ياء ساكنة كالأمثلة المذكورة وذلك في حال الوصل فقط، وأما في حال الوقف فيقرءون بكسر الهاء', '041_ha_damir:shin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '14', 'يعنى أن مرموز فاء فتى وهو خلف قرأ بكسر هاء الضمير الواقعة فى عليهم وإليهم ولديهم حيث وقعت، وهذا إذا لم يكن بعد الميم ساكن، وأما إذا كان بعدها ساكن فله حكم آخر يعلم من موافقته لأصله.', '041_ha_damir:khalaf');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '14', 'يعنى أن مرموز حاء حللا وهو يعقوب قرأ بضم كل هاء ضمير جمع مذكر أو مؤنث، أو مثنى إذا وقعت بعد ياء ساكنة.', '041_ha_damir:yaq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '15', 'يعنى أن مرموز طاء طاب وهو رويس قرأ بضم هاء ضمير الجمع إن زالت الياء قبله لعارض جزم أو بناء أمر: وذلك فى خمسة عشر موضعاً', '041_ha_damir:ruways');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '15', 'يعنى أن مرموز حاء حز وهو يعقوب قرأ بإتباع حركة ميم الجمع الواقعة قبل ساكن حركة الهاء وقد علم مما تقدم مذهبه فى الهاء، فإن كانت فى قراءته مضمومة ضم الميم نحو ﴿عليهم القتال، يؤتيهم الله﴾ وإن كانت مكسورة كسر الميم نحو: ﴿فى قلوبهم العجل، بهم الأسباب﴾', '041_ha_damir:yaq_s');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '15', 'يعنى أن غير يعقوب تبع أصله فى ميم الجمع الواقعة قبل ساكن، فقرأ أبو جعفر بضمها مع كسر الهاء كنافع، وخلف بضمها مع ضم الهاء كحمزة', '041_ha_damir:ghayr_y');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '10-11', 'أى إن خالف واحد من هؤلاء الثلاثة أصله فى الحروف المختلف فيها ذكره مع ترجمته ورمزه أو صريحه، وإن لم يخالفه بأن اتفق معه فى الترجمة أهمل ذكره وأحال إلى ما ذكر لأصله فى الشاطبية مثلاً إن خالف أبو جعفر نافعاً ذكره، وإن اتفق معه أهمل ذكره.', '041_ha_damir:asl');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 110, 'عَلَيْهِمْ إِلَيْهِمْ حَمْزَةٌ وَلَدَيْهِمُو', 'جَمِيعاً بِضَمِّ الْهاءِ وَقْفاً وَمَوْصِلاَ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 11, 'وَبِالسِّيْنِ طِبْ وَاكْسِرْ عَلَيْهِمْ إِلَيْهِمُ', 'لَدَيْهِمْ فَتَىً وَالضَّمُّ فِي الْهَاءِ حُلَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 12, 'عَنِ الْيَاءِ إِنْ تَسْكُنْ سِوَى الْفَرْدِ وَاضْمُمِ اِنْ', 'تَزُلْ طَابَ إِلاَّ مَنْ يُوَلِّهِمُ فَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 113, 'وَمِنْ دُونِ وَصْلٍ ضَمُّهَا قَبْلَ سَاكِنٍ', 'لِكُلٍّ وَبَعْدَ الْهَاءِ كَسْرُ فَتَى الْعَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 13, 'وَصِلْ ضَمَّ مِيْمِ الْجَمْعِ أَصْلٌ وَقَبْلَ سَا', 'كِنٍ أَتْبِعًا حُزْ غَيْرُهُ أَصْلَهُ تَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 114, 'مَعَ الْكَسْرِ قَبْلَ الْهَا أَوِ الْيَاءِ سَاكِناً', 'وَفي الْوَصْلِ كَسْرُ الْهَاءِ بالضَّمِّ شَمْلَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 115, 'كَمَا بِهِمُ الأَسْبَابُ ثُمَّ عَلَيْهِمُ الْـ', 'ـقِتَالُ وَقِفْ لِلْكُلِّ بِالْكَسْرِ مُكْمِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- ضم هاء عليهم وإليهم ولديهم: 229 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'هاء ضمير الجمع والمثنى'), 'ضم هاء عليهم وإليهم ولديهم', 'يضم حمزة ويعقوب هاء «عليهم» و«إليهم» و«لديهم» حيث وقعت، وصلًا ووقفًا، ويكسرها الباقون. وما كان منها قبل ساكن (عليهم القتال) فحكم وصله في «ميم الجمع قبل ساكن».', '{"fn": "ha_damir", "args": {"kind": "thalath"}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:hamza'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ضم هاء عليهم وإليهم ولديهم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ضم هاء عليهم وإليهم ولديهم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('1:7:4', '1:7:4', 'عَلَيۡهُمۡ'),
  ('1:7:7', '1:7:7', 'عَلَيۡهُمۡ'),
  ('2:6:5', '2:6:5', 'عَلَيۡهُمۡ'),
  ('2:20:12', '2:20:12', 'عَلَيۡهُمۡ'),
  ('2:38:14', '2:38:14', 'عَلَيۡهُمۡ'),
  ('2:62:21', '2:62:21', 'عَلَيۡهُمۡ'),
  ('2:85:12', '2:85:12', 'عَلَيۡهُم'),
  ('2:112:14', '2:112:14', 'عَلَيۡهُمۡ'),
  ('2:129:7', '2:129:7', 'عَلَيۡهُمۡ'),
  ('2:157:2', '2:157:2', 'عَلَيۡهُمۡ'),
  ('2:160:8', '2:160:8', 'عَلَيۡهُمۡ'),
  ('2:161:8', '2:161:8', 'عَلَيۡهُمۡ'),
  ('2:167:18', '2:167:18', 'عَلَيۡهُمۡۖ'),
  ('2:262:21', '2:262:21', 'عَلَيۡهُمۡ'),
  ('2:274:14', '2:274:14', 'عَلَيۡهُمۡ'),
  ('2:277:16', '2:277:16', 'عَلَيۡهُمۡ'),
  ('3:44:9', '3:44:9', 'لَدَيۡهُمۡ'),
  ('3:44:18', '3:44:18', 'لَدَيۡهُمۡ'),
  ('3:77:20', '3:77:20', 'إِلَيۡهُمۡ'),
  ('3:87:4', '3:87:4', 'عَلَيۡهُمۡ'),
  ('3:128:8', '3:128:8', 'عَلَيۡهُمۡ'),
  ('3:164:13', '3:164:13', 'عَلَيۡهُمۡ'),
  ('3:170:16', '3:170:16', 'عَلَيۡهُمۡ'),
  ('3:199:13', '3:199:13', 'إِلَيۡهُمۡ'),
  ('4:6:12', '4:6:12', 'إِلَيۡهُمۡ'),
  ('4:6:31', '4:6:31', 'إِلَيۡهُمۡ'),
  ('4:6:34', '4:6:34', 'عَلَيۡهُمۡۚ'),
  ('4:9:10', '4:9:10', 'عَلَيۡهُمۡ'),
  ('4:17:16', '4:17:16', 'عَلَيۡهُمۡۗ'),
  ('4:39:2', '4:39:2', 'عَلَيۡهُمۡ'),
  ('4:66:4', '4:66:4', 'عَلَيۡهُمۡ'),
  ('4:69:10', '4:69:10', 'عَلَيۡهُم'),
  ('4:80:11', '4:80:11', 'عَلَيۡهُمۡ'),
  ('4:90:35', '4:90:35', 'عَلَيۡهُمۡ'),
  ('4:91:30', '4:91:30', 'عَلَيۡهُمۡ'),
  ('4:109:17', '4:109:17', 'عَلَيۡهُمۡ'),
  ('4:153:6', '4:153:6', 'عَلَيۡهُمۡ'),
  ('4:159:13', '4:159:13', 'عَلَيۡهُمۡ'),
  ('4:160:6', '4:160:6', 'عَلَيۡهُمۡ'),
  ('5:26:4', '5:26:4', 'عَلَيۡهُمۡۛ'),
  ('5:27:2', '5:27:2', 'عَلَيۡهُمۡ'),
  ('5:34:8', '5:34:8', 'عَلَيۡهُمۡۖ'),
  ('5:45:2', '5:45:2', 'عَلَيۡهُمۡ'),
  ('5:66:8', '5:66:8', 'إِلَيۡهُم'),
  ('5:69:17', '5:69:17', 'عَلَيۡهُمۡ'),
  ('5:70:7', '5:70:7', 'إِلَيۡهُمۡ'),
  ('5:71:10', '5:71:10', 'عَلَيۡهُمۡ'),
  ('5:80:15', '5:80:15', 'عَلَيۡهُمۡ'),
  ('5:117:14', '5:117:14', 'عَلَيۡهُمۡ'),
  ('5:117:24', '5:117:24', 'عَلَيۡهُمۡۚ'),
  ('6:6:18', '6:6:18', 'عَلَيۡهُم'),
  ('6:9:7', '6:9:7', 'عَلَيۡهُم'),
  ('6:44:7', '6:44:7', 'عَلَيۡهُمۡ'),
  ('6:48:12', '6:48:12', 'عَلَيۡهُمۡ'),
  ('6:52:19', '6:52:19', 'عَلَيۡهُم'),
  ('6:53:9', '6:53:9', 'عَلَيۡهُم'),
  ('6:107:8', '6:107:8', 'عَلَيۡهُمۡ'),
  ('6:107:12', '6:107:12', 'عَلَيۡهُم'),
  ('6:111:9', '6:111:9', 'عَلَيۡهُمۡ'),
  ('6:137:11', '6:137:11', 'عَلَيۡهُمۡ'),
  ('6:146:12', '6:146:12', 'عَلَيۡهُمۡ'),
  ('7:6:4', '7:6:4', 'إِلَيۡهُمۡ'),
  ('7:7:2', '7:7:2', 'عَلَيۡهُم'),
  ('7:35:15', '7:35:15', 'عَلَيۡهُمۡ'),
  ('7:84:2', '7:84:2', 'عَلَيۡهُم'),
  ('7:96:8', '7:96:8', 'عَلَيۡهُم'),
  ('7:157:30', '7:157:30', 'عَلَيۡهُمۡۚ'),
  ('7:162:11', '7:162:11', 'عَلَيۡهُمۡ'),
  ('7:167:5', '7:167:5', 'عَلَيۡهُمۡ'),
  ('7:169:21', '7:169:21', 'عَلَيۡهُم'),
  ('7:175:2', '7:175:2', 'عَلَيۡهُمۡ'),
  ('8:2:11', '8:2:11', 'عَلَيۡهُمۡ'),
  ('8:31:3', '8:31:3', 'عَلَيۡهُمۡ'),
  ('8:36:13', '8:36:13', 'عَلَيۡهُمۡ'),
  ('8:58:7', '8:58:7', 'إِلَيۡهُمۡ'),
  ('9:4:15', '9:4:15', 'إِلَيۡهُمۡ'),
  ('9:14:7', '9:14:7', 'عَلَيۡهُمۡ'),
  ('9:64:5', '9:64:5', 'عَلَيۡهُمۡ'),
  ('9:73:7', '9:73:7', 'عَلَيۡهُمۡۚ'),
  ('9:94:5', '9:94:5', 'إِلَيۡهُمۡۚ'),
  ('9:95:6', '9:95:6', 'إِلَيۡهُمۡ'),
  ('9:98:11', '9:98:11', 'عَلَيۡهُمۡ'),
  ('9:102:13', '9:102:13', 'عَلَيۡهُمۡۚ'),
  ('9:103:9', '9:103:9', 'عَلَيۡهُمۡۖ'),
  ('9:106:9', '9:106:9', 'عَلَيۡهُمۡۗ'),
  ('9:117:23', '9:117:23', 'عَلَيۡهُمۡۚ'),
  ('9:118:13', '9:118:13', 'عَلَيۡهُمۡ'),
  ('9:118:25', '9:118:25', 'عَلَيۡهُمۡ'),
  ('9:122:20', '9:122:20', 'إِلَيۡهُمۡ'),
  ('10:11:9', '10:11:9', 'إِلَيۡهُمۡ'),
  ('10:15:3', '10:15:3', 'عَلَيۡهُمۡ'),
  ('10:62:7', '10:62:7', 'عَلَيۡهُمۡ'),
  ('10:71:2', '10:71:2', 'عَلَيۡهُمۡ'),
  ('10:96:4', '10:96:4', 'عَلَيۡهُمۡ'),
  ('11:15:8', '11:15:8', 'إِلَيۡهُمۡ'),
  ('12:65:7', '12:65:7', 'إِلَيۡهُمۡۖ'),
  ('12:71:3', '12:71:3', 'عَلَيۡهُم'),
  ('12:102:9', '12:102:9', 'لَدَيۡهُمۡ'),
  ('12:109:8', '12:109:8', 'إِلَيۡهُم'),
  ('13:16:37', '13:16:37', 'عَلَيۡهُمۡۚ'),
  ('13:23:12', '13:23:12', 'عَلَيۡهُم'),
  ('14:13:13', '14:13:13', 'إِلَيۡهُمۡ'),
  ('14:37:21', '14:37:21', 'إِلَيۡهُمۡ'),
  ('14:43:6', '14:43:6', 'إِلَيۡهُمۡ'),
  ('15:14:3', '15:14:3', 'عَلَيۡهُم'),
  ('15:42:5', '15:42:5', 'عَلَيۡهُمۡ'),
  ('15:74:5', '15:74:5', 'عَلَيۡهُمۡ'),
  ('15:88:12', '15:88:12', 'عَلَيۡهُمۡ'),
  ('16:43:8', '16:43:8', 'إِلَيۡهُمۡۖ'),
  ('16:44:10', '16:44:10', 'إِلَيۡهُمۡ'),
  ('16:89:7', '16:89:7', 'عَلَيۡهُم'),
  ('16:106:18', '16:106:18', 'فَعَلَيۡهُمۡ'),
  ('16:127:8', '16:127:8', 'عَلَيۡهُمۡ'),
  ('17:6:5', '17:6:5', 'عَلَيۡهُمۡ'),
  ('17:54:13', '17:54:13', 'عَلَيۡهُمۡ'),
  ('17:64:7', '17:64:7', 'عَلَيۡهُم'),
  ('17:65:5', '17:65:5', 'عَلَيۡهُمۡ'),
  ('17:74:7', '17:74:7', 'إِلَيۡهُمۡ'),
  ('17:95:10', '17:95:10', 'عَلَيۡهُم'),
  ('17:107:15', '17:107:15', 'عَلَيۡهُمۡ'),
  ('18:15:9', '18:15:9', 'عَلَيۡهُم'),
  ('18:18:16', '18:18:16', 'عَلَيۡهُمۡ'),
  ('18:21:3', '18:21:3', 'عَلَيۡهُمۡ'),
  ('18:21:20', '18:21:20', 'عَلَيۡهُم'),
  ('18:21:31', '18:21:31', 'عَلَيۡهُم'),
  ('19:11:7', '19:11:7', 'إِلَيۡهُمۡ'),
  ('19:58:5', '19:58:5', 'عَلَيۡهُم'),
  ('19:58:24', '19:58:24', 'عَلَيۡهُمۡ'),
  ('19:73:3', '19:73:3', 'عَلَيۡهُمۡ'),
  ('19:82:5', '19:82:5', 'عَلَيۡهُمۡ'),
  ('19:84:3', '19:84:3', 'عَلَيۡهُمۡۖ'),
  ('20:89:5', '20:89:5', 'إِلَيۡهُمۡ'),
  ('21:7:7', '21:7:7', 'إِلَيۡهُمۡۖ'),
  ('21:73:6', '21:73:6', 'إِلَيۡهُمۡ'),
  ('22:72:3', '22:72:3', 'عَلَيۡهُمۡ'),
  ('22:72:16', '22:72:16', 'عَلَيۡهُمۡ'),
  ('23:53:8', '23:53:8', 'لَدَيۡهُمۡ'),
  ('23:77:4', '23:77:4', 'عَلَيۡهُم'),
  ('24:24:3', '24:24:3', 'عَلَيۡهُمۡ'),
  ('24:50:11', '24:50:11', 'عَلَيۡهُمۡ'),
  ('24:58:34', '24:58:34', 'عَلَيۡهُمۡ'),
  ('26:4:4', '26:4:4', 'عَلَيۡهُم'),
  ('26:69:2', '26:69:2', 'عَلَيۡهُمۡ'),
  ('26:173:2', '26:173:2', 'عَلَيۡهُم'),
  ('26:199:2', '26:199:2', 'عَلَيۡهُم'),
  ('27:28:5', '27:28:5', 'إِلَيۡهُمۡ'),
  ('27:35:3', '27:35:3', 'إِلَيۡهُم'),
  ('27:37:2', '27:37:2', 'إِلَيۡهُمۡ'),
  ('27:58:2', '27:58:2', 'عَلَيۡهُم'),
  ('27:70:3', '27:70:3', 'عَلَيۡهُمۡ'),
  ('27:82:4', '27:82:4', 'عَلَيۡهُمۡ'),
  ('27:85:3', '27:85:3', 'عَلَيۡهُم'),
  ('28:45:14', '28:45:14', 'عَلَيۡهُمۡ'),
  ('28:53:3', '28:53:3', 'عَلَيۡهُمۡ'),
  ('28:59:12', '28:59:12', 'عَلَيۡهُمۡ'),
  ('28:76:8', '28:76:8', 'عَلَيۡهُمۡۖ'),
  ('29:51:8', '29:51:8', 'عَلَيۡهُمۡۚ'),
  ('30:32:10', '30:32:10', 'لَدَيۡهُمۡ'),
  ('30:35:3', '30:35:3', 'عَلَيۡهُمۡ'),
  ('30:49:7', '30:49:7', 'عَلَيۡهُم'),
  ('33:9:12', '33:9:12', 'عَلَيۡهُمۡ'),
  ('33:14:3', '33:14:3', 'عَلَيۡهُم'),
  ('33:24:11', '33:24:11', 'عَلَيۡهُمۡۚ'),
  ('33:50:48', '33:50:48', 'عَلَيۡهُمۡ'),
  ('34:9:19', '34:9:19', 'عَلَيۡهُمۡ'),
  ('34:16:3', '34:16:3', 'عَلَيۡهُمۡ'),
  ('34:20:3', '34:20:3', 'عَلَيۡهُمۡ'),
  ('34:21:4', '34:21:4', 'عَلَيۡهُم'),
  ('34:43:3', '34:43:3', 'عَلَيۡهُمۡ'),
  ('34:44:8', '34:44:8', 'إِلَيۡهُمۡ'),
  ('35:8:19', '35:8:19', 'عَلَيۡهُمۡ'),
  ('35:36:8', '35:36:8', 'عَلَيۡهُمۡ'),
  ('36:10:2', '36:10:2', 'عَلَيۡهُمۡ'),
  ('36:31:9', '36:31:9', 'إِلَيۡهُمۡ'),
  ('37:45:2', '37:45:2', 'عَلَيۡهُم'),
  ('37:93:2', '37:93:2', 'عَلَيۡهُمۡ'),
  ('37:137:3', '37:137:3', 'عَلَيۡهُم'),
  ('39:41:17', '39:41:17', 'عَلَيۡهُم'),
  ('41:16:2', '41:16:2', 'عَلَيۡهُمۡ'),
  ('41:20:6', '41:20:6', 'عَلَيۡهُمۡ'),
  ('41:44:24', '41:44:24', 'عَلَيۡهُمۡ'),
  ('42:6:8', '42:6:8', 'عَلَيۡهُمۡ'),
  ('42:6:11', '42:6:11', 'عَلَيۡهُم'),
  ('42:16:14', '42:16:14', 'وَعَلَيۡهُمۡ'),
  ('42:41:7', '42:41:7', 'عَلَيۡهُم'),
  ('42:48:5', '42:48:5', 'عَلَيۡهُمۡ'),
  ('43:42:6', '43:42:6', 'عَلَيۡهُم'),
  ('43:71:2', '43:71:2', 'عَلَيۡهُم'),
  ('43:80:10', '43:80:10', 'لَدَيۡهُمۡ'),
  ('45:25:3', '45:25:3', 'عَلَيۡهُمۡ'),
  ('46:7:3', '46:7:3', 'عَلَيۡهُمۡ'),
  ('46:13:10', '46:13:10', 'عَلَيۡهُمۡ'),
  ('47:10:14', '47:10:14', 'عَلَيۡهُمۡۖ'),
  ('48:6:10', '48:6:10', 'عَلَيۡهُمۡ'),
  ('48:6:15', '48:6:15', 'عَلَيۡهُمۡ'),
  ('48:18:16', '48:18:16', 'عَلَيۡهُمۡ'),
  ('48:24:14', '48:24:14', 'عَلَيۡهُمۡۚ'),
  ('49:5:6', '49:5:6', 'إِلَيۡهُمۡ'),
  ('50:45:7', '50:45:7', 'عَلَيۡهُم'),
  ('51:27:2', '51:27:2', 'إِلَيۡهُمۡ'),
  ('51:33:2', '51:33:2', 'عَلَيۡهُمۡ'),
  ('52:24:2', '52:24:2', 'عَلَيۡهُمۡ'),
  ('54:19:3', '54:19:3', 'عَلَيۡهُمۡ'),
  ('54:31:3', '54:31:3', 'عَلَيۡهُمۡ'),
  ('54:34:3', '54:34:3', 'عَلَيۡهُمۡ'),
  ('56:17:2', '56:17:2', 'عَلَيۡهُمۡ'),
  ('57:27:23', '57:27:23', 'عَلَيۡهُمۡ'),
  ('58:14:9', '58:14:9', 'عَلَيۡهُم'),
  ('59:9:10', '59:9:10', 'إِلَيۡهُمۡ'),
  ('60:1:10', '60:1:10', 'إِلَيۡهُم'),
  ('60:1:34', '60:1:34', 'إِلَيۡهُم'),
  ('60:8:17', '60:8:17', 'إِلَيۡهُمۡۚ'),
  ('60:13:9', '60:13:9', 'عَلَيۡهُمۡ'),
  ('62:2:9', '62:2:9', 'عَلَيۡهُمۡ'),
  ('63:4:15', '63:4:15', 'عَلَيۡهُمۡۚ'),
  ('63:6:2', '63:6:2', 'عَلَيۡهُمۡ'),
  ('66:9:7', '66:9:7', 'عَلَيۡهُمۡۚ'),
  ('69:7:2', '69:7:2', 'عَلَيۡهُمۡ'),
  ('72:28:9', '72:28:9', 'لَدَيۡهُمۡ'),
  ('76:14:2', '76:14:2', 'عَلَيۡهُمۡ'),
  ('76:15:2', '76:15:2', 'عَلَيۡهُم'),
  ('76:19:2', '76:19:2', 'عَلَيۡهُمۡ'),
  ('83:33:3', '83:33:3', 'عَلَيۡهُمۡ'),
  ('88:22:2', '88:22:2', 'عَلَيۡهُم'),
  ('89:13:2', '89:13:2', 'عَلَيۡهُمۡ'),
  ('90:20:1', '90:20:1', 'عَلَيۡهُمۡ'),
  ('91:14:4', '91:14:4', 'عَلَيۡهُمۡ'),
  ('104:8:2', '104:8:2', 'عَلَيۡهُم'),
  ('105:3:2', '105:3:2', 'عَلَيۡهُمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'هاء ضمير الجمع والمثنى', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'هاء ضمير الجمع والمثنى'), true, 'بكسر الهاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ghayr'), NULL::text, '51'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ghayr'), NULL::text, '51'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ghayr'), NULL::text, '51'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ghayr'), NULL::text, '51'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ghayr'), NULL::text, '51'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ghayr'), NULL::text, '51'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:asl'), NULL::text, '10-11'::text, 'لم يذكره الناظم فهو على أصله (نافع)'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:khalaf'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 110) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 11);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'هاء ضمير الجمع والمثنى'), false, 'بضم الهاء وصلًا ووقفًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:hamza'), NULL::text, '51'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 110) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 11) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 12);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'ضم هاء عليهم وإليهم ولديهم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- ضم يعقوب هاء ضمير الجمع والمثنى بعد الياء الساكنة: 137 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'هاء ضمير الجمع والمثنى'), 'ضم يعقوب هاء ضمير الجمع والمثنى بعد الياء الساكنة', 'يضم يعقوب هاء ضمير الجمع والمثنى إذا وقعت بعد ياء ساكنة (فيهم، يزكيهم، عليهما، فيهن، أيديهن)، ويكسرها الباقون.', '{"fn": "ha_damir", "args": {"kind": "ya"}}', (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ضم يعقوب هاء ضمير الجمع والمثنى بعد الياء الساكنة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:79:5', '2:79:5', 'بِأَيۡدِيهُمۡ'),
  ('2:79:20', '2:79:20', 'أَيۡدِيهُمۡ'),
  ('2:95:6', '2:95:6', 'أَيۡدِيهُمۡۚ'),
  ('2:129:3', '2:129:3', 'فِيهُمۡ'),
  ('2:129:12', '2:129:12', 'وَيُزَكِّيهُمۡۖ'),
  ('2:174:26', '2:174:26', 'يُزَكِّيهُمۡ'),
  ('2:197:6', '2:197:6', 'فِيهُنَّ'),
  ('2:219:6', '2:219:6', 'فِيهُمَآ'),
  ('2:228:33', '2:228:33', 'عَلَيۡهُنَّ'),
  ('2:228:36', '2:228:36', 'عَلَيۡهُنَّ'),
  ('2:229:31', '2:229:31', 'عَلَيۡهُمَا'),
  ('2:230:16', '2:230:16', 'عَلَيۡهُمَآ'),
  ('2:233:43', '2:233:43', 'عَلَيۡهُمَاۗ'),
  ('2:255:30', '2:255:30', 'أَيۡدِيهُمۡ'),
  ('3:13:16', '3:13:16', 'مِّثۡلَيۡهُمۡ'),
  ('3:57:6', '3:57:6', 'فَيُوَفِّيهُمۡ'),
  ('3:77:24', '3:77:24', 'يُزَكِّيهُمۡ'),
  ('3:164:8', '3:164:8', 'فِيهُمۡ'),
  ('3:164:15', '3:164:15', 'وَيُزَكِّيهُمۡ'),
  ('4:15:7', '4:15:7', 'عَلَيۡهُنَّ'),
  ('4:25:40', '4:25:40', 'فَعَلَيۡهُنَّ'),
  ('4:34:34', '4:34:34', 'عَلَيۡهُنَّ'),
  ('4:56:6', '4:56:6', 'نُصۡلِيهُمۡ'),
  ('4:62:7', '4:62:7', 'أَيۡدِيهُمۡ'),
  ('4:102:3', '4:102:3', 'فِيهُمۡ'),
  ('4:120:2', '4:120:2', 'وَيُمَنِّيهُمۡۖ'),
  ('4:127:7', '4:127:7', 'فِيهُنَّ'),
  ('4:128:11', '4:128:11', 'عَلَيۡهُمَآ'),
  ('4:152:12', '4:152:12', 'يُؤۡتِيهُمۡ'),
  ('4:162:24', '4:162:24', 'سَنُؤۡتِيهُمۡ'),
  ('4:173:6', '4:173:6', 'فَيُوَفِّيهُمۡ'),
  ('4:175:12', '4:175:12', 'وَيَهۡدِيهُمۡ'),
  ('5:16:15', '5:16:15', 'وَيَهۡدِيهُمۡ'),
  ('5:23:8', '5:23:8', 'عَلَيۡهُمَا'),
  ('5:33:17', '5:33:17', 'أَيۡدِيهُمۡ'),
  ('5:52:7', '5:52:7', 'فِيهُمۡ'),
  ('5:64:7', '5:64:7', 'أَيۡدِيهُمۡ'),
  ('5:117:18', '5:117:18', 'فِيهُمۡۖ'),
  ('5:120:6', '5:120:6', 'فِيهُنَّۚ'),
  ('6:4:2', '6:4:2', 'تَأۡتِيهُم'),
  ('6:5:7', '6:5:7', 'يَأۡتِيهُمۡ'),
  ('6:7:8', '6:7:8', 'بِأَيۡدِيهُمۡ'),
  ('6:93:32', '6:93:32', 'أَيۡدِيهُمۡ'),
  ('6:138:23', '6:138:23', 'سَيَجۡزِيهُم'),
  ('6:139:18', '6:139:18', 'سَيَجۡزِيهُمۡ'),
  ('7:17:5', '7:17:5', 'أَيۡدِيهُمۡ'),
  ('7:22:11', '7:22:11', 'عَلَيۡهُمَا'),
  ('7:148:18', '7:148:18', 'يَهۡدِيهُمۡ'),
  ('7:149:4', '7:149:4', 'أَيۡدِيهُمۡ'),
  ('7:163:13', '7:163:13', 'تَأۡتِيهُمۡ'),
  ('7:163:22', '7:163:22', 'تَأۡتِيهُمۡۚ'),
  ('8:23:4', '8:23:4', 'فِيهُمۡ'),
  ('8:33:6', '8:33:6', 'فِيهُمۡۚ'),
  ('9:36:24', '9:36:24', 'فِيهُنَّ'),
  ('9:103:6', '9:103:6', 'وَتُزَكِّيهُم'),
  ('10:9:6', '10:9:6', 'يَهۡدِيهُمۡ'),
  ('11:8:13', '11:8:13', 'يَأۡتِيهُمۡ'),
  ('11:76:11', '11:76:11', 'ءَاتِيهُمۡ'),
  ('12:31:5', '12:31:5', 'إِلَيۡهُنَّ'),
  ('12:31:16', '12:31:16', 'عَلَيۡهُنَّۖ'),
  ('12:33:14', '12:33:14', 'إِلَيۡهُنَّ'),
  ('12:63:4', '12:63:4', 'أَبِيهُمۡ'),
  ('15:11:2', '15:11:2', 'يَأۡتِيهُم'),
  ('16:27:4', '16:27:4', 'يُخۡزِيهُمۡ'),
  ('16:27:11', '16:27:11', 'فِيهُمۡۚ'),
  ('17:44:7', '17:44:7', 'فِيهُنَّۚ'),
  ('18:22:25', '18:22:25', 'فِيهُمۡ'),
  ('18:22:31', '18:22:31', 'فِيهُم'),
  ('18:86:23', '18:86:23', 'فِيهُمۡ'),
  ('20:110:4', '20:110:4', 'أَيۡدِيهُمۡ'),
  ('20:121:8', '20:121:8', 'عَلَيۡهُمَا'),
  ('21:2:2', '21:2:2', 'يَأۡتِيهُم'),
  ('21:22:3', '21:22:3', 'فِيهُمَآ'),
  ('21:28:4', '21:28:4', 'أَيۡدِيهُمۡ'),
  ('21:40:2', '21:40:2', 'تَأۡتِيهُم'),
  ('22:76:4', '22:76:4', 'أَيۡدِيهُمۡ'),
  ('23:32:2', '23:32:2', 'فِيهُمۡ'),
  ('23:64:4', '23:64:4', 'مُتۡرَفِيهُم'),
  ('23:71:9', '23:71:9', 'فِيهُنَّۚ'),
  ('24:24:5', '24:24:5', 'وَأَيۡدِيهُمۡ'),
  ('24:33:20', '24:33:20', 'فِيهُمۡ'),
  ('24:37:3', '24:37:3', 'تُلۡهِيهُمۡ'),
  ('24:60:9', '24:60:9', 'عَلَيۡهُنَّ'),
  ('26:5:2', '26:5:2', 'يَأۡتِيهُم'),
  ('26:6:3', '26:6:3', 'فَسَيَأۡتِيهُمۡ'),
  ('28:47:7', '28:47:7', 'أَيۡدِيهُمۡ'),
  ('28:62:2', '28:62:2', 'يُنَادِيهُمۡ'),
  ('28:65:2', '28:65:2', 'يُنَادِيهُمۡ'),
  ('28:74:2', '28:74:2', 'يُنَادِيهُمۡ'),
  ('29:14:7', '29:14:7', 'فِيهُمۡ'),
  ('30:36:12', '30:36:12', 'أَيۡدِيهُمۡ'),
  ('33:26:8', '33:26:8', 'صَيَاصِيهُمۡ'),
  ('33:49:15', '33:49:15', 'عَلَيۡهُنَّ'),
  ('33:55:3', '33:55:3', 'عَلَيۡهُنَّ'),
  ('33:59:9', '33:59:9', 'عَلَيۡهُنَّ'),
  ('34:9:6', '34:9:6', 'أَيۡدِيهُمۡ'),
  ('34:16:7', '34:16:7', 'بِجَنَّتَيۡهُمۡ'),
  ('34:22:19', '34:22:19', 'فِيهُمَا'),
  ('36:9:4', '36:9:4', 'أَيۡدِيهُمۡ'),
  ('36:30:5', '36:30:5', 'يَأۡتِيهُم'),
  ('36:35:6', '36:35:6', 'أَيۡدِيهُمۡۚ'),
  ('36:46:2', '36:46:2', 'تَأۡتِيهُم'),
  ('36:65:6', '36:65:6', 'أَيۡدِيهُمۡ'),
  ('37:72:3', '37:72:3', 'فِيهُم'),
  ('37:119:2', '37:119:2', 'عَلَيۡهُمَا'),
  ('39:15:12', '39:15:12', 'وَأَهۡلِيهُمۡ'),
  ('40:22:4', '40:22:4', 'تَّأۡتِيهُمۡ'),
  ('41:14:6', '41:14:6', 'أَيۡدِيهُمۡ'),
  ('41:25:8', '41:25:8', 'أَيۡدِيهُمۡ'),
  ('41:47:20', '41:47:20', 'يُنَادِيهُمۡ'),
  ('41:53:1', '41:53:1', 'سَنُرِيهُمۡ'),
  ('42:29:8', '42:29:8', 'فِيهُمَا'),
  ('42:45:19', '42:45:19', 'وَأَهۡلِيهُمۡ'),
  ('42:48:24', '42:48:24', 'أَيۡدِيهُمۡ'),
  ('43:7:2', '43:7:2', 'يَأۡتِيهُم'),
  ('43:48:2', '43:48:2', 'نُرِيهُم'),
  ('47:5:1', '47:5:1', 'سَيَهۡدِيهُمۡ'),
  ('48:10:10', '48:10:10', 'أَيۡدِيهُمۡۚ'),
  ('48:12:9', '48:12:9', 'أَهۡلِيهُمۡ'),
  ('55:50:1', '55:50:1', 'فِيهُمَا'),
  ('55:52:1', '55:52:1', 'فِيهُمَا'),
  ('55:56:1', '55:56:1', 'فِيهُنَّ'),
  ('55:66:1', '55:66:1', 'فِيهُمَا'),
  ('55:68:1', '55:68:1', 'فِيهُمَا'),
  ('55:70:1', '55:70:1', 'فِيهُنَّ'),
  ('57:12:8', '57:12:8', 'أَيۡدِيهُمۡ'),
  ('59:2:35', '59:2:35', 'بِأَيۡدِيهُمۡ'),
  ('60:6:4', '60:6:4', 'فِيهُمۡ'),
  ('60:12:25', '60:12:25', 'أَيۡدِيهُنَّ'),
  ('62:2:11', '62:2:11', 'وَيُزَكِّيهُمۡ'),
  ('62:7:6', '62:7:6', 'أَيۡدِيهُمۡۚ'),
  ('64:6:4', '64:6:4', 'تَّأۡتِيهُمۡ'),
  ('65:6:10', '65:6:10', 'عَلَيۡهُنَّۚ'),
  ('65:6:16', '65:6:16', 'عَلَيۡهُنَّ'),
  ('66:8:32', '66:8:32', 'أَيۡدِيهُمۡ'),
  ('71:16:3', '71:16:3', 'فِيهُنَّ'),
  ('105:4:1', '105:4:1', 'تَرۡمِيهُم');
UPDATE occ SET sid = span_for_bab(k1, k2, 'هاء ضمير الجمع والمثنى', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'هاء ضمير الجمع والمثنى'), true, 'بكسر الهاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, 'لم يذكر الناظم لغير يعقوب في هذا الموضع ضمًّا، فهو على الكسر'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 11) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 12);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'هاء ضمير الجمع والمثنى'), false, 'بضم الهاء وصلًا ووقفًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq'), NULL::text, '14'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 11) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 12);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'ضم يعقوب هاء ضمير الجمع والمثنى بعد الياء الساكنة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- ضم رويس الهاء إذا زالت الياء قبلها: 12 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'هاء ضمير الجمع والمثنى'), 'ضم رويس الهاء إذا زالت الياء قبلها', 'إذا زالت الياء قبل هاء ضمير الجمع لجزم أو بناء أمر (فآتهم، يأتهم، يخزهم، يكفهم، فاستفتهم، قهم) ضمها رويس وحده، إلا «ومن يولهم» في الأنفال فيكسرها كالجماعة. وما كان منها قبل ساكن (يلههم الأمل، يغنهم الله، قهم السيئات) ففي «ميم الجمع قبل ساكن».', '{"fn": "ha_damir", "args": {"kind": "keys", "keys": ["7:38:30", "7:169:15", "7:203:3", "9:14:5", "9:70:2", "10:39:8", "20:133:8", "29:51:2", "33:68:2", "37:11:1", "37:149:1", "40:7:25"]}}', (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ضم رويس الهاء إذا زالت الياء قبلها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('7:38:30', '7:38:30', 'فَـَٔاتِهُمۡ'),
  ('7:169:15', '7:169:15', 'يَأۡتِهُمۡ'),
  ('7:203:3', '7:203:3', 'تَأۡتِهُم'),
  ('9:14:5', '9:14:5', 'وَيُخۡزِهُمۡ'),
  ('9:70:2', '9:70:2', 'يَأۡتِهُمۡ'),
  ('10:39:8', '10:39:8', 'يَأۡتِهُمۡ'),
  ('20:133:8', '20:133:8', 'تَأۡتِهُم'),
  ('29:51:2', '29:51:2', 'يَكۡفِهُمۡ'),
  ('33:68:2', '33:68:2', 'ءَاتِهُمۡ'),
  ('37:11:1', '37:11:1', 'فَٱسۡتَفۡتِهُمۡ'),
  ('37:149:1', '37:149:1', 'فَٱسۡتَفۡتِهُمۡ'),
  ('40:7:25', '40:7:25', 'وَقِهُمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'هاء ضمير الجمع والمثنى', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'هاء ضمير الجمع والمثنى'), true, 'بكسر الهاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, 'لم يذكر الناظم لغير رويس في هذا الموضع ضمًّا، فهو على الكسر'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 12);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'هاء ضمير الجمع والمثنى'), false, 'بضم الهاء وصلًا ووقفًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 12);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'ضم رويس الهاء إذا زالت الياء قبلها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- ميم الجمع قبل ساكن بعد هاء مكسورة: 71 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'ميم الجمع'), 'ميم الجمع قبل ساكن بعد هاء مكسورة', 'إذا وقعت ميم الجمع قبل ساكن، وقبل هائها كسر أو ياء ساكنة (بهم الأسباب، عليهم القتال)، ففي الوصل: يكسر أبو عمرو الهاء والميم، ويضمهما حمزة والكسائي وخلف العاشر، ويُتبع يعقوب الميم الهاء فيضمهما بعد الياء ويكسرهما بعد الكسر (ويضم رويس يلههم ويغنهم وقهم)، والباقون بكسر الهاء وضم الميم. وفي الوقف تسكن الميم للجميع، وتُكسر الهاء إلا لحمزة في عليهم وإليهم ولديهم، ويعقوب فيما ضمه.', '{"fn": "mim_sakin"}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:aa'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('روح'), riwaya('يعقوب', 'روح'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:61:38', '2:61:39', 'عَلَيۡهِمِ ٱلذِّلَّةُ'),
  ('2:93:17', '2:93:18', 'قُلُوبِهِمِ ٱلۡعِجۡلَ'),
  ('2:142:8', '2:142:9', 'قِبۡلَتِهِمِ ٱلَّتِي'),
  ('2:166:11', '2:166:12', 'بِهِمِ ٱلۡأَسۡبَابُ'),
  ('2:167:14', '2:167:15', 'يُرِيهِمِ ٱللَّهُ'),
  ('2:246:46', '2:246:47', 'عَلَيۡهِمِ ٱلۡقِتَالُ'),
  ('3:112:2', '3:112:3', 'عَلَيۡهِمِ ٱلذِّلَّةُ'),
  ('3:112:19', '3:112:20', 'عَلَيۡهِمِ ٱلۡمَسۡكَنَةُۚ'),
  ('3:154:59', '3:154:60', 'عَلَيۡهِمِ ٱلۡقَتۡلُ'),
  ('4:42:9', '4:42:10', 'بِهِمِ ٱلۡأَرۡضُ'),
  ('4:77:15', '4:77:16', 'عَلَيۡهِمِ ٱلۡقِتَالُ'),
  ('4:155:7', '4:155:8', 'وَقَتۡلِهِمِ ٱلۡأَنۢبِيَآءَ'),
  ('4:161:1', '4:161:2', 'وَأَخۡذِهِمِ ٱلرِّبَوٰاْ'),
  ('5:23:10', '5:23:11', 'عَلَيۡهِمِ ٱلۡبَابَ'),
  ('5:62:8', '5:62:9', 'وَأَكۡلِهِمِ ٱلسُّحۡتَۚ'),
  ('5:63:6', '5:63:7', 'قَوۡلِهِمِ ٱلۡإِثۡمَ'),
  ('5:63:8', '5:63:9', 'وَأَكۡلِهِمِ ٱلسُّحۡتَۚ'),
  ('5:107:13', '5:107:14', 'عَلَيۡهِمِ ٱلۡأَوۡلَيَٰنِ'),
  ('6:111:4', '6:111:5', 'إِلَيۡهِمِ ٱلۡمَلَٰٓئِكَةَ'),
  ('7:30:5', '7:30:6', 'عَلَيۡهِمِ ٱلضَّلَٰلَةُۚ'),
  ('7:43:9', '7:43:10', 'تَحۡتِهِمِ ٱلۡأَنۡهَٰرُۖ'),
  ('7:133:2', '7:133:3', 'عَلَيۡهِمِ ٱلطُّوفَانَ'),
  ('7:134:3', '7:134:4', 'عَلَيۡهِمِ ٱلرِّجۡزُ'),
  ('7:157:22', '7:157:23', 'عَلَيۡهِمِ ٱلۡخَبَٰٓئِثَ'),
  ('7:160:27', '7:160:28', 'عَلَيۡهِمِ ٱلۡغَمَٰمَ'),
  ('7:160:30', '7:160:31', 'عَلَيۡهِمِ ٱلۡمَنَّ'),
  ('9:42:10', '9:42:11', 'عَلَيۡهِمِ ٱلشُّقَّةُۚ'),
  ('9:118:8', '9:118:9', 'عَلَيۡهِمِ ٱلۡأَرۡضُ'),
  ('10:9:11', '10:9:12', 'تَحۡتِهِمِ ٱلۡأَنۡهَٰرُ'),
  ('13:6:8', '13:6:9', 'قَبۡلِهِمِ ٱلۡمَثُلَٰتُۗ'),
  ('13:18:3', '13:18:4', 'لِرَبِّهِمِ ٱلۡحُسۡنَىٰۚ'),
  ('13:30:11', '13:30:12', 'عَلَيۡهِمِ ٱلَّذِيٓ'),
  ('14:44:4', '14:44:5', 'يَأۡتِيهِمِ ٱلۡعَذَابُ'),
  ('15:3:4', '15:3:5', 'وَيُلۡهِهِمِ ٱلۡأَمَلُۖ'),
  ('16:26:12', '16:26:13', 'عَلَيۡهِمِ ٱلسَّقۡفُ'),
  ('16:45:8', '16:45:9', 'بِهِمِ ٱلۡأَرۡضَ'),
  ('16:86:16', '16:86:17', 'إِلَيۡهِمِ ٱلۡقَوۡلَ'),
  ('16:104:8', '16:104:9', 'يَهۡدِيهِمِ ٱللَّهُ'),
  ('17:57:6', '17:57:7', 'رَبِّهِمِ ٱلۡوَسِيلَةَ'),
  ('18:31:7', '18:31:8', 'تَحۡتِهِمِ ٱلۡأَنۡهَٰرُ'),
  ('21:39:9', '21:39:10', 'وُجُوهِهِمِ ٱلنَّارَ'),
  ('21:44:7', '21:44:8', 'عَلَيۡهِمِ ٱلۡعُمُرُۗ'),
  ('22:19:16', '22:19:17', 'رُءُوسِهِمِ ٱلۡحَمِيمُ'),
  ('24:25:2', '24:25:3', 'يُوَفِّيهِمِ ٱللَّهُ'),
  ('24:32:11', '24:32:12', 'يُغۡنِهِمِ ٱللَّهُ'),
  ('28:23:13', '28:23:14', 'دُونِهِمِ ٱمۡرَأَتَيۡنِ'),
  ('28:45:5', '28:45:6', 'عَلَيۡهِمِ ٱلۡعُمُرُۚ'),
  ('28:63:4', '28:63:5', 'عَلَيۡهِمِ ٱلۡقَوۡلُ'),
  ('28:66:2', '28:66:3', 'عَلَيۡهِمِ ٱلۡأَنۢبَآءُ'),
  ('28:78:27', '28:78:28', 'ذُنُوبِهِمِ ٱلۡمُجۡرِمُونَ'),
  ('33:26:11', '33:26:12', 'قُلُوبِهِمِ ٱلرُّعۡبَ'),
  ('34:9:15', '34:9:16', 'بِهِمِ ٱلۡأَرۡضَ'),
  ('36:14:3', '36:14:4', 'إِلَيۡهِمِ ٱثۡنَيۡنِ'),
  ('40:9:1', '40:9:2', 'وَقِهِمِ ٱلسَّيِّـَٔاتِۚ'),
  ('41:25:12', '41:25:13', 'عَلَيۡهِمِ ٱلۡقَوۡلُ'),
  ('41:30:9', '41:30:10', 'عَلَيۡهِمِ ٱلۡمَلَٰٓئِكَةُ'),
  ('44:29:3', '44:29:4', 'عَلَيۡهِمِ ٱلسَّمَآءُ'),
  ('46:18:4', '46:18:5', 'عَلَيۡهِمِ ٱلۡقَوۡلُ'),
  ('48:26:6', '48:26:7', 'قُلُوبِهِمِ ٱلۡحَمِيَّةَ'),
  ('48:29:43', '48:29:44', 'بِهِمِ ٱلۡكُفَّارَۗ'),
  ('51:41:5', '51:41:6', 'عَلَيۡهِمِ ٱلرِّيحَ'),
  ('51:60:5', '51:60:6', 'يَوۡمِهِمِ ٱلَّذِي'),
  ('53:23:24', '53:23:25', 'رَّبِّهِمِ ٱلۡهُدَىٰٓ'),
  ('57:16:22', '57:16:23', 'عَلَيۡهِمِ ٱلۡأَمَدُ'),
  ('58:19:2', '58:19:3', 'عَلَيۡهِمِ ٱلشَّيۡطَٰنُ'),
  ('58:22:25', '58:22:26', 'قُلُوبِهِمِ ٱلۡإِيمَٰنَ'),
  ('59:2:31', '59:2:32', 'قُلُوبِهِمِ ٱلرُّعۡبَۚ'),
  ('59:3:5', '59:3:6', 'عَلَيۡهِمِ ٱلۡجَلَآءَ'),
  ('59:11:7', '59:11:8', 'لِإِخۡوَٰنِهِمِ ٱلَّذِينَ'),
  ('83:31:4', '83:31:5', 'أَهۡلِهِمِ ٱنقَلَبُواْ'),
  ('84:21:3', '84:21:4', 'عَلَيۡهِمِ ٱلۡقُرۡءَانُ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'ميم الجمع', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'ميم الجمع'), true, 'بكسر الهاء وضم الميم وصلًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:sakin'), NULL::text, '52'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:sakin'), NULL::text, '52'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:sakin'), NULL::text, '52'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:sakin'), NULL::text, '52'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ghayr_y'), NULL::text, '15'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 113) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 13);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'ميم الجمع'), false, 'بكسر الهاء والميم وصلًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:aa'), NULL::text, '52'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq_s'), NULL::text, '15'::text, NULL::text, NULL::text[], ARRAY['2:61:38', '2:167:14', '2:246:46', '3:112:2', '3:112:19', '3:154:59', '4:77:15', '5:23:10', '5:107:13', '6:111:4', '7:30:5', '7:133:2', '7:134:3', '7:157:22', '7:160:27', '7:160:30', '9:42:10', '9:118:8', '13:30:11', '14:44:4', '16:26:12', '16:86:16', '16:104:8', '21:44:7', '24:25:2', '28:45:5', '28:63:4', '28:66:2', '36:14:3', '41:25:12', '41:30:9', '44:29:3', '46:18:4', '51:41:5', '57:16:22', '58:19:2', '59:3:5', '84:21:3', '15:3:4', '24:32:11', '40:9:1']::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq_s'), NULL::text, '15'::text, NULL::text, ARRAY['15:3:4', '24:32:11', '40:9:1']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 113) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 114) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 13);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('2:61:38', 'عَلَيۡهُمُ ٱلذِّلَّةُ'), ('2:93:17', 'قُلُوبِهُمُ ٱلۡعِجۡلَ'), ('2:142:8', 'قِبۡلَتِهُمُ ٱلَّتِي'), ('2:166:11', 'بِهُمُ ٱلۡأَسۡبَابُ'), ('2:167:14', 'يُرِيهُمُ ٱللَّهُ'), ('2:246:46', 'عَلَيۡهُمُ ٱلۡقِتَالُ'), ('3:112:2', 'عَلَيۡهُمُ ٱلذِّلَّةُ'), ('3:112:19', 'عَلَيۡهُمُ ٱلۡمَسۡكَنَةُۚ'), ('3:154:59', 'عَلَيۡهُمُ ٱلۡقَتۡلُ'), ('4:42:9', 'بِهُمُ ٱلۡأَرۡضُ'), ('4:77:15', 'عَلَيۡهُمُ ٱلۡقِتَالُ'), ('4:155:7', 'وَقَتۡلِهُمُ ٱلۡأَنۢبِيَآءَ'), ('4:161:1', 'وَأَخۡذِهُمُ ٱلرِّبَوٰاْ'), ('5:23:10', 'عَلَيۡهُمُ ٱلۡبَابَ'), ('5:62:8', 'وَأَكۡلِهُمُ ٱلسُّحۡتَۚ'), ('5:63:6', 'قَوۡلِهُمُ ٱلۡإِثۡمَ'), ('5:63:8', 'وَأَكۡلِهُمُ ٱلسُّحۡتَۚ'), ('5:107:13', 'عَلَيۡهُمُ ٱلۡأَوۡلَيَٰنِ'), ('6:111:4', 'إِلَيۡهُمُ ٱلۡمَلَٰٓئِكَةَ'), ('7:30:5', 'عَلَيۡهُمُ ٱلضَّلَٰلَةُۚ'), ('7:43:9', 'تَحۡتِهُمُ ٱلۡأَنۡهَٰرُۖ'), ('7:133:2', 'عَلَيۡهُمُ ٱلطُّوفَانَ'), ('7:134:3', 'عَلَيۡهُمُ ٱلرِّجۡزُ'), ('7:157:22', 'عَلَيۡهُمُ ٱلۡخَبَٰٓئِثَ'), ('7:160:27', 'عَلَيۡهُمُ ٱلۡغَمَٰمَ'), ('7:160:30', 'عَلَيۡهُمُ ٱلۡمَنَّ'), ('9:42:10', 'عَلَيۡهُمُ ٱلشُّقَّةُۚ'), ('9:118:8', 'عَلَيۡهُمُ ٱلۡأَرۡضُ'), ('10:9:11', 'تَحۡتِهُمُ ٱلۡأَنۡهَٰرُ'), ('13:6:8', 'قَبۡلِهُمُ ٱلۡمَثُلَٰتُۗ'), ('13:18:3', 'لِرَبِّهُمُ ٱلۡحُسۡنَىٰۚ'), ('13:30:11', 'عَلَيۡهُمُ ٱلَّذِيٓ'), ('14:44:4', 'يَأۡتِيهُمُ ٱلۡعَذَابُ'), ('15:3:4', 'وَيُلۡهِهُمُ ٱلۡأَمَلُۖ'), ('16:26:12', 'عَلَيۡهُمُ ٱلسَّقۡفُ'), ('16:45:8', 'بِهُمُ ٱلۡأَرۡضَ'), ('16:86:16', 'إِلَيۡهُمُ ٱلۡقَوۡلَ'), ('16:104:8', 'يَهۡدِيهُمُ ٱللَّهُ'), ('17:57:6', 'رَبِّهُمُ ٱلۡوَسِيلَةَ'), ('18:31:7', 'تَحۡتِهُمُ ٱلۡأَنۡهَٰرُ'), ('21:39:9', 'وُجُوهِهُمُ ٱلنَّارَ'), ('21:44:7', 'عَلَيۡهُمُ ٱلۡعُمُرُۗ'), ('22:19:16', 'رُءُوسِهُمُ ٱلۡحَمِيمُ'), ('24:25:2', 'يُوَفِّيهُمُ ٱللَّهُ'), ('24:32:11', 'يُغۡنِهُمُ ٱللَّهُ'), ('28:23:13', 'دُونِهُمُ ٱمۡرَأَتَيۡنِ'), ('28:45:5', 'عَلَيۡهُمُ ٱلۡعُمُرُۚ'), ('28:63:4', 'عَلَيۡهُمُ ٱلۡقَوۡلُ'), ('28:66:2', 'عَلَيۡهُمُ ٱلۡأَنۢبَآءُ'), ('28:78:27', 'ذُنُوبِهُمُ ٱلۡمُجۡرِمُونَ'), ('33:26:11', 'قُلُوبِهُمُ ٱلرُّعۡبَ'), ('34:9:15', 'بِهُمُ ٱلۡأَرۡضَ'), ('36:14:3', 'إِلَيۡهُمُ ٱثۡنَيۡنِ'), ('40:9:1', 'وَقِهُمُ ٱلسَّيِّـَٔاتِۚ'), ('41:25:12', 'عَلَيۡهُمُ ٱلۡقَوۡلُ'), ('41:30:9', 'عَلَيۡهُمُ ٱلۡمَلَٰٓئِكَةُ'), ('44:29:3', 'عَلَيۡهُمُ ٱلسَّمَآءُ'), ('46:18:4', 'عَلَيۡهُمُ ٱلۡقَوۡلُ'), ('48:26:6', 'قُلُوبِهُمُ ٱلۡحَمِيَّةَ'), ('48:29:43', 'بِهُمُ ٱلۡكُفَّارَۗ'), ('51:41:5', 'عَلَيۡهُمُ ٱلرِّيحَ'), ('51:60:5', 'يَوۡمِهُمُ ٱلَّذِي'), ('53:23:24', 'رَّبِّهُمُ ٱلۡهُدَىٰٓ'), ('57:16:22', 'عَلَيۡهُمُ ٱلۡأَمَدُ'), ('58:19:2', 'عَلَيۡهُمُ ٱلشَّيۡطَٰنُ'), ('58:22:25', 'قُلُوبِهُمُ ٱلۡإِيمَٰنَ'), ('59:2:31', 'قُلُوبِهُمُ ٱلرُّعۡبَۚ'), ('59:3:5', 'عَلَيۡهُمُ ٱلۡجَلَآءَ'), ('59:11:7', 'لِإِخۡوَٰنِهُمُ ٱلَّذِينَ'), ('83:31:4', 'أَهۡلِهُمُ ٱنقَلَبُواْ'), ('84:21:3', 'عَلَيۡهُمُ ٱلۡقُرۡءَانُ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'ميم الجمع'), false, 'بضم الهاء والميم وصلًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:shin'), NULL::text, '52'::text, 'ويقف بكسر الهاء'::text, NULL::text[], ARRAY['2:61:38', '2:246:46', '3:112:2', '3:112:19', '3:154:59', '4:77:15', '5:23:10', '5:107:13', '6:111:4', '7:30:5', '7:133:2', '7:134:3', '7:157:22', '7:160:27', '7:160:30', '9:42:10', '9:118:8', '13:30:11', '16:26:12', '16:86:16', '21:44:7', '28:45:5', '28:63:4', '28:66:2', '36:14:3', '41:25:12', '41:30:9', '44:29:3', '46:18:4', '51:41:5', '57:16:22', '58:19:2', '59:3:5', '84:21:3']::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:hamza'), NULL::text, '51'::text, 'ويقف بضم الهاء وسكون الميم'::text, ARRAY['2:61:38', '2:246:46', '3:112:2', '3:112:19', '3:154:59', '4:77:15', '5:23:10', '5:107:13', '6:111:4', '7:30:5', '7:133:2', '7:134:3', '7:157:22', '7:160:27', '7:160:30', '9:42:10', '9:118:8', '13:30:11', '16:26:12', '16:86:16', '21:44:7', '28:45:5', '28:63:4', '28:66:2', '36:14:3', '41:25:12', '41:30:9', '44:29:3', '46:18:4', '51:41:5', '57:16:22', '58:19:2', '59:3:5', '84:21:3']::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:shin'), NULL::text, '52'::text, 'ويقف بكسر الهاء'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ghayr_y'), NULL::text, '15'::text, 'ويقف بكسر الهاء'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:yaq_s'), NULL::text, '15'::text, 'ويقف بضم الهاء وسكون الميم'::text, ARRAY['2:61:38', '2:167:14', '2:246:46', '3:112:2', '3:112:19', '3:154:59', '4:77:15', '5:23:10', '5:107:13', '6:111:4', '7:30:5', '7:133:2', '7:134:3', '7:157:22', '7:160:27', '7:160:30', '9:42:10', '9:118:8', '13:30:11', '14:44:4', '16:26:12', '16:86:16', '16:104:8', '21:44:7', '24:25:2', '28:45:5', '28:63:4', '28:66:2', '36:14:3', '41:25:12', '41:30:9', '44:29:3', '46:18:4', '51:41:5', '57:16:22', '58:19:2', '59:3:5', '84:21:3']::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '041_ha_damir:ruways'), NULL::text, '15'::text, 'ويقف بضم الهاء وسكون الميم'::text, ARRAY['15:3:4', '24:32:11', '40:9:1']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 114) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 115) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 13);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'ميم الجمع قبل ساكن بعد هاء مكسورة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '041_ha_damir:%';
