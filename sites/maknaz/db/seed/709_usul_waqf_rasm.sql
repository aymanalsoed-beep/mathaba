-- مولَّد بـ scripts/gen_usul.py من data/usul/709_waqf_rasm.json — لا يُحرَّر يدويًا
-- الوقف على مرسوم الخط على الشاطبية والدرة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '180', 'فوقف عليه بالهاء ابن كثير وأبو عمرو والكسائي مخالفين في ذلك أصلهم وهو اتباع رسم المصحف، ووقف الباقون على هذا القسم بالتاء متابعين أصولهم في ذلك وهي مسايرة خط المصحف.', '709_waqf_rasm:w1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '180', 'المعنى: وقف الكسائي على هذه الكلمات بالهاء اللَّاتَ في أَفَرَأَيْتُمُ اللَّاتَ وَالْعُزَّى في النجم، (مرضات) حيث وقع القرآن، ذاتَ في حَدائِقَ ذاتَ بَهْجَةٍ بالنمل، وَلاتَ في وَلاتَ حِينَ مَناصٍ في ص', '709_waqf_rasm:w2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '181', 'ووقف البزي والكسائي على كلمة هَيْهاتَ* في موضعيها بالمؤمنين بالهاء، ووقف غيرهما بالتاء.', '709_waqf_rasm:w3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '181', 'أمر بالوقف على كلمة يا أبت بالهاء حيث وردت في القرآن الكريم لابن عامر وابن كثير', '709_waqf_rasm:w4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '181', 'ثم أخبر أن كلمة وَكَأَيِّنْ* في جميع القرآن الوقف عليها بالنون لكل القراء اتباعا للرسم ما عدا أبا عمرو فيقف عليها بالياء', '709_waqf_rasm:w5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '181', 'وقف أبو عمرو على ما في المواضع الأربعة، واختلف عن الكسائي فروي عنه الوقف على ما، وروي عنه الوقف على (اللام)، ووقف باقي القراء على (اللام)', '709_waqf_rasm:w6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '182', 'المعنى: وقف الكسائي وأبو عمرو على لفظ (أيه) بالألف على ما لفظ به في وَقالُوا يا أَيُّهَا السَّاحِرُ بالزخرف وهي فوق الدخان، وأَيُّهَا الْمُؤْمِنُونَ بالنور، وأَيُّهَ الثَّقَلانِ بالرحمن، فإذا وصلوا حذفوها.', '709_waqf_rasm:w7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '182', 'كما هو مرسوم في المصاحف لجميع القراء ما عدا الكسائي وأبا عمرو؛ فإن الكسائي يقف على الياء ويصح عنده أن يبدأ بالكاف. وإن أبا عمرو يقف على الكاف', '709_waqf_rasm:w8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '183', 'المعنى: بين أن الوقف على أيّا من أَيًّا ما تَدْعُوا فَلَهُ الْأَسْماءُ الْحُسْنى بالإسراء. لحمزة والكسائي مع إبدال التنوين ألفا. ومعنى (وسواهما) بما أن الباقين من القراء وقفوا على (ما)', '709_waqf_rasm:w9');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '183', 'أمر بالوقف بهاء السكت على الكلمات المذكورة للبزى بخلف عنه، فتكون قراءة الباقين بحذف الهاء على الرسم، وهو الوجه الثاني للبزى.', '709_waqf_rasm:w10');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '35', 'يعنى أن مرموزى همزة ألا وحاء حم وهما أبو جعفر ويعقوب، وقفا على - ياأبت - حيث نزل وهو فى يوسف ومريم والقصص والصافات بالهاء كالابنين', '709_waqf_rasm:b1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '36', 'يعنى أن مرموز حاء حلا وهو يعقوب وقف بهاء السكت على ما الاستفهامية المحذوفة ألفها، وذلك فى لم وأخواتها وهى ﴿فيم ومم وعم وبم﴾ كأحد وجهى البزى.', '709_waqf_rasm:b2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '36', 'ووقف يعقوب بهاء السكت أيضاً على الضمير المفرد الغائب مذكراً كان أو مؤنثاً نحو ﴿هو وهى﴾ حيث وقعا', '709_waqf_rasm:b3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '36', 'يعنى أنه ورد عنه الوقف بإلحاق هاء السكت للنون المشددة فى ضمير جمع الإناث الغائبات سواء اتصل باسم أو فعل أو حرف أو لم يتصل.', '709_waqf_rasm:b4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '36', 'وورد عنه أيضاً الوقف بإلحاقها لياء المتكلم المشددة نحو - يوحى إلى - وتعلو علىّ - وبمصرخىّ - وخلقت بيدىّ - والقول لدىّ.', '709_waqf_rasm:b5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '36', 'يعنى أن مرموز طاء طب وهو رويس قرأ بزيادة هاء السكت وقفاً فى قوله تعالى ﴿ياأسفى وياويلتى وياحسرتى﴾ وهى المشار إليها بقوله: وذوندبة - ويلزم من زيادتها إشباع مد الألف قبلها. وكذا وقف بزيادتها فى الظرف المفتوح نحو - فثم وجه الله', '709_waqf_rasm:b6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '37', 'يعنى أن مرموز طاء طوى وهو رويس وقف على الألف المبدلة من التنوين فى أيا من ﴿أياما﴾ كالأخوين.', '709_waqf_rasm:b7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '37', 'يعنى أن مرموز فاء فدا وهو خلف وقف على ما من ﴿أيا ما﴾ كبقية القراء', '709_waqf_rasm:b8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '37', 'يعنى أن مرموز حاء حلا وهو يعقوب وقف بالياء على ما حذف منه الياء الساكن غير تنوين، وذلك أحد عشر حرفاً فى سبعة عشر موضعاً', '709_waqf_rasm:b9');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '38', 'يعنى أن يعقوب وقف أيضاً على لام مال فى المواضع الأربعة: بالنساء، والكهف، والفرقان، وسأل', '709_waqf_rasm:b10');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '38', 'ووقف يعقوب أيضاً على ﴿ويكأن الله، ويكأنه﴾ بالقصص. على الكلمة برأسها أى على ﴿ويكأن﴾ بالنون، ﴿ويكأنه﴾ بالهاء، كرسمهما', '709_waqf_rasm:b11');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '10-11', 'أى إن خالف واحد من هؤلاء الثلاثة أصله فى الحروف المختلف فيها ذكره مع ترجمته ورمزه أو صريحه، وإن لم يخالفه بأن اتفق معه فى الترجمة أهمل ذكره وأحال إلى ما ذكر لأصله فى الشاطبية مثلاً إن خالف أبو جعفر نافعاً ذكره، وإن اتفق معه أهمل ذكره.', '709_waqf_rasm:bahja_asl');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 378, 'إِذَا كُتِبَتْ بِالتَّاءِ هَاءُ مُؤَنَّثٍ', 'فَبِالْهَاءِ قِفْ حَقًّا رِضًى وَمُعَوِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 357, 'وَقِفْ لِكُلٍّ باِتّبَاعِ مَا رُسِمْ', 'حَذْفًا ثُبُوتَا اتِصَّالًا فِى الْكَلِمْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 358, 'لَكِنْ حُروفٌ عَنْهُمُو فِيهَا اخْتُلِفْ', 'كَهَاءِ أُنْثى كُتِبَتْ تَاءً فَقِفْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 359, 'بِالْهَا رَجَا حَقٍّ وَذَاتَ بَهْجَه', 'والَّلاتَ مَرْضَاتِ وَلاَتَ رَجَّهْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 379, 'وَفي اللاَّتَ مَعْ مَرْضَاتِ مَعْ ذَاتَ بَهْجَةٍ', 'وَلاَتَ رِضًى هَيْهَاتَ هَادِيهِ رُفِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 360, 'هَيْهَاتَ هُدْ زِنْ خُلْفَ رَاضٍ يَا أَبَهْ', 'دُمْ كَمْ ثَوىَ فِيمَهْ لِمَهْ عَمَّهُ بِمَهْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 380, 'وَقِفْ يَا أَبَهْ كُفْؤًا دَنَا وَكَأَيِّنِ الْـ', 'ـوُقُوفُ بِنُونٍ وَهْوَ بِالْيَاءِ حُصِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 46, 'كَقَالُونَ رَاءَاتٍ وَلاَمَاتٍ اتْلُهَا', 'وَقِفْ يَا أَبَهْ بِالْهَا أَلاَ حُمْ وَلِمْ حَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 370, 'كَأَيِّنِ النُّونُ وَبِالْيَاءِ حِمَا', 'وَالْيَاءُ إِنْ تُحْذَفْ لِسَاكِنٍ ظَمَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 381, 'وَمَالِ لَدَى الْفُرْقَانِ وَالْكَهْفِ وَالنِّسَا', 'وَسَالَ عَلَى مَا حَجَّ وَالْخُلْفُ رُتِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 51, 'كَتُغْنِ النُّذُرْ مَنْ يُؤْتَ وَاكْسِرْ وَلامَ مَا', 'لِ مَعْ وَيْكَأَنَّهْ وَيْكَأَنَّ كَذَا تَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 368, 'وَمَالِ سَالَ الْكَهْفِ فُرْقَانِ النِّسَا', 'قِيلَ عَلَى مَا حَسْبُ حِفْظُهُ رَسَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 382, 'وَيَا أَيُّهَا فَوْقَ الدُّخَانِ وَأَيُّهَا', 'لَدَى النُّورِ وَالرَّحْمنِ رَافَقْنَ حُمَّلاَ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 383, 'وَفي الْهَا عَلَى الإِتْبَاعِ ضَمَّ ابْنُ عَامِرٍ', 'لَدَى الْوَصْلِ وَالْمَرْسُومِ فِيهِنَّ أَخْيَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 369, 'هَا أَيُّهَ الرحَّمْنِ نُورِ الزُّخْرُفِ', 'كَمْ ضَمَّ قِفْ رَجَا حِمًا بِاْلأَلِفِ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 384, 'وَقِفْ وَيْكَأَنَّهْ وَيْكَأَنَّ بِرَسْمِهِ', 'وَبِالْيَاءِ قِفْ رِفْقًا وَبِالْكَافِ حُلِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 367, 'كَذَاكَ وَيْكَأَنَّهُ وَوَيْكَأَنْ', 'وَقِيْلَ بِالْكَافِ حَوَى وَالْيَاءِ رَنْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 385, 'وَأَيًّا بأَيًّا مَا شَفَا وَسِوَاهُمَا', 'بِمَا وَبِوَادِي النَّمْلِ بِالْيَا سَناً تَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 50, 'وَأَيًّا بِأَيًّا مَّا طَوَى وَبِمَا فِدَا', 'وَبِالْيَاءِ إِنْ تُحْذَفْ لِسَاكِنِهِ حَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 366, 'مِنْ خُلْفِهِ أَيًّا بِأَيًّا مَا غَفَلْ', 'رِضىً وَعَنْ كُلٍّ كَمَا الرَّسْمُ أَجَلْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 386, 'وَفِي مَهْ وَمِمَّهْ قِفْ وَعَمَّهْ لِمَهْ بِمَهْ', 'بِخُلْفٍ عَنِ الْبَزِّيِّ وَادْفَعْ مُجَهِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 361, 'مِمَّهْ خِلاَفٌ هَبْ ظُبىً وَهْيَ وَهُو', 'ظِلٌّ وَفى مُشَدَّدِ اسْمٍ خُلْفُهُ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 47, 'وَسَائِرُهَا كَالْبَزِّ مَعْ هُوْ وَهِيْ وَعَنْـ', 'ـهُ نَحْوُ عَلَيْهُنَّهْ إِلَيَّهْ رَوَى الْمَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 48, 'وَذُوْ نُدْبَةٍ مَعْ ثَمَّ طِبْ وَلِهَا احْذِفَنْ', 'بِسُلْطَانِيَهْ مَالِي وَمَا هِيَ مُوْصِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 363, 'وَوَيْلَتىَ وَحَسْرَتَى وَأَسَفَى', 'وَثَمَّ غَرْ خُلْفًا وَوَصْلًا حَذَفَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- هاء التأنيث المرسومة تاءً (رحمت، نعمت، امرأت...): 45 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'هاء التأنيث المرسومة تاءً (رحمت، نعمت، امرأت...)', 'ما رُسم من هاء التأنيث بالتاء المفتوحة يقف عليه ابن كثير وأبو عمرو والكسائي ويعقوب بالهاء، والباقون بالتاء اتباعًا للرسم. (وقف اختبار أو اضطرار)', '{"fn": "fixed", "args": {"occ": [["2:218:12", "2:218:12", "رَحۡمَتَ"], ["2:231:27", "2:231:27", "نِعۡمَتَ"], ["3:35:3", "3:35:3", "ٱمۡرَأَتُ"], ["3:61:22", "3:61:22", "لَّعۡنَتَ"], ["3:103:8", "3:103:8", "نِعۡمَتَ"], ["5:11:5", "5:11:5", "نِعۡمَتَ"], ["6:115:2", "6:115:2", "كَلِمَتُ"], ["7:56:11", "7:56:11", "رَحۡمَتَ"], ["7:137:13", "7:137:13", "كَلِمَتُ"], ["8:38:15", "8:38:15", "سُنَّتُ"], ["10:33:3", "10:33:3", "كَلِمَتُ"], ["10:96:5", "10:96:5", "كَلِمَتُ"], ["11:73:6", "11:73:6", "رَحۡمَتُ"], ["11:86:1", "11:86:1", "بَقِيَّتُ"], ["12:30:5", "12:30:5", "ٱمۡرَأَتُ"], ["12:51:18", "12:51:18", "ٱمۡرَأَتُ"], ["14:28:6", "14:28:6", "نِعۡمَتَ"], ["14:34:8", "14:34:8", "نِعۡمَتَ"], ["16:72:18", "16:72:18", "وَبِنِعۡمَتِ"], ["16:83:2", "16:83:2", "نِعۡمَتَ"], ["16:114:8", "16:114:8", "نِعۡمَتَ"], ["19:2:2", "19:2:2", "رَحۡمَتِ"], ["24:7:3", "24:7:3", "لَعۡنَتَ"], ["28:9:2", "28:9:2", "ٱمۡرَأَتُ"], ["28:9:4", "28:9:4", "قُرَّتُ"], ["30:30:5", "30:30:5", "فِطۡرَتَ"], ["30:50:4", "30:50:4", "رَحۡمَتِ"], ["31:31:8", "31:31:8", "بِنِعۡمَتِ"], ["35:3:4", "35:3:4", "نِعۡمَتَ"], ["35:43:15", "35:43:15", "سُنَّتَ"], ["35:43:19", "35:43:19", "لِسُنَّتِ"], ["35:43:24", "35:43:24", "لِسُنَّتِ"], ["40:6:3", "40:6:3", "كَلِمَتُ"], ["40:85:8", "40:85:8", "سُنَّتَ"], ["43:32:3", "43:32:3", "رَحۡمَتَ"], ["43:32:21", "43:32:21", "وَرَحۡمَتُ"], ["44:43:2", "44:43:2", "شَجَرَتَ"], ["52:29:4", "52:29:4", "بِنِعۡمَتِ"], ["56:89:3", "56:89:3", "وَجَنَّتُ"], ["58:8:16", "58:8:16", "وَمَعۡصِيَتِ"], ["58:9:10", "58:9:10", "وَمَعۡصِيَتِ"], ["66:10:6", "66:10:6", "ٱمۡرَأَتَ"], ["66:10:8", "66:10:8", "وَٱمۡرَأَتَ"], ["66:11:6", "66:11:6", "ٱمۡرَأَتَ"], ["66:12:2", "66:12:2", "ٱبۡنَتَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w1'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'هاء التأنيث المرسومة تاءً (رحمت، نعمت، امرأت...)'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'هاء التأنيث المرسومة تاءً (رحمت، نعمت، امرأت...)'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'هاء التأنيث المرسومة تاءً (رحمت، نعمت، امرأت...)'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'هاء التأنيث المرسومة تاءً (رحمت، نعمت، امرأت...)'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:218:12', '2:218:12', 'رَحۡمَتَ'),
  ('2:231:27', '2:231:27', 'نِعۡمَتَ'),
  ('3:35:3', '3:35:3', 'ٱمۡرَأَتُ'),
  ('3:61:22', '3:61:22', 'لَّعۡنَتَ'),
  ('3:103:8', '3:103:8', 'نِعۡمَتَ'),
  ('5:11:5', '5:11:5', 'نِعۡمَتَ'),
  ('6:115:2', '6:115:2', 'كَلِمَتُ'),
  ('7:56:11', '7:56:11', 'رَحۡمَتَ'),
  ('7:137:13', '7:137:13', 'كَلِمَتُ'),
  ('8:38:15', '8:38:15', 'سُنَّتُ'),
  ('10:33:3', '10:33:3', 'كَلِمَتُ'),
  ('10:96:5', '10:96:5', 'كَلِمَتُ'),
  ('11:73:6', '11:73:6', 'رَحۡمَتُ'),
  ('11:86:1', '11:86:1', 'بَقِيَّتُ'),
  ('12:30:5', '12:30:5', 'ٱمۡرَأَتُ'),
  ('12:51:18', '12:51:18', 'ٱمۡرَأَتُ'),
  ('14:28:6', '14:28:6', 'نِعۡمَتَ'),
  ('14:34:8', '14:34:8', 'نِعۡمَتَ'),
  ('16:72:18', '16:72:18', 'وَبِنِعۡمَتِ'),
  ('16:83:2', '16:83:2', 'نِعۡمَتَ'),
  ('16:114:8', '16:114:8', 'نِعۡمَتَ'),
  ('19:2:2', '19:2:2', 'رَحۡمَتِ'),
  ('24:7:3', '24:7:3', 'لَعۡنَتَ'),
  ('28:9:2', '28:9:2', 'ٱمۡرَأَتُ'),
  ('28:9:4', '28:9:4', 'قُرَّتُ'),
  ('30:30:5', '30:30:5', 'فِطۡرَتَ'),
  ('30:50:4', '30:50:4', 'رَحۡمَتِ'),
  ('31:31:8', '31:31:8', 'بِنِعۡمَتِ'),
  ('35:3:4', '35:3:4', 'نِعۡمَتَ'),
  ('35:43:15', '35:43:15', 'سُنَّتَ'),
  ('35:43:19', '35:43:19', 'لِسُنَّتِ'),
  ('35:43:24', '35:43:24', 'لِسُنَّتِ'),
  ('40:6:3', '40:6:3', 'كَلِمَتُ'),
  ('40:85:8', '40:85:8', 'سُنَّتَ'),
  ('43:32:3', '43:32:3', 'رَحۡمَتَ'),
  ('43:32:21', '43:32:21', 'وَرَحۡمَتُ'),
  ('44:43:2', '44:43:2', 'شَجَرَتَ'),
  ('52:29:4', '52:29:4', 'بِنِعۡمَتِ'),
  ('56:89:3', '56:89:3', 'وَجَنَّتُ'),
  ('58:8:16', '58:8:16', 'وَمَعۡصِيَتِ'),
  ('58:9:10', '58:9:10', 'وَمَعۡصِيَتِ'),
  ('66:10:6', '66:10:6', 'ٱمۡرَأَتَ'),
  ('66:10:8', '66:10:8', 'وَٱمۡرَأَتَ'),
  ('66:11:6', '66:11:6', 'ٱمۡرَأَتَ'),
  ('66:12:2', '66:12:2', 'ٱبۡنَتَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف بالتاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w1'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w1'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w1'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w1'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف بالتاء'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف بالتاء'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 378) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 357) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 358) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 359);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('2:218:12', 'رَحۡمَهۡ'), ('2:231:27', 'نِعۡمَهۡ'), ('3:35:3', 'ٱمۡرَأَهۡ'), ('3:61:22', 'لَّعۡنَهۡ'), ('3:103:8', 'نِعۡمَهۡ'), ('5:11:5', 'نِعۡمَهۡ'), ('6:115:2', 'كَلِمَهۡ'), ('7:56:11', 'رَحۡمَهۡ'), ('7:137:13', 'كَلِمَهۡ'), ('8:38:15', 'سُنَّهۡ'), ('10:33:3', 'كَلِمَهۡ'), ('10:96:5', 'كَلِمَهۡ'), ('11:73:6', 'رَحۡمَهۡ'), ('11:86:1', 'بَقِيَّهۡ'), ('12:30:5', 'ٱمۡرَأَهۡ'), ('12:51:18', 'ٱمۡرَأَهۡ'), ('14:28:6', 'نِعۡمَهۡ'), ('14:34:8', 'نِعۡمَهۡ'), ('16:72:18', 'وَبِنِعۡمَهۡ'), ('16:83:2', 'نِعۡمَهۡ'), ('16:114:8', 'نِعۡمَهۡ'), ('19:2:2', 'رَحۡمَهۡ'), ('24:7:3', 'لَعۡنَهۡ'), ('28:9:2', 'ٱمۡرَأَهۡ'), ('28:9:4', 'قُرَّهۡ'), ('30:30:5', 'فِطۡرَهۡ'), ('30:50:4', 'رَحۡمَهۡ'), ('31:31:8', 'بِنِعۡمَهۡ'), ('35:3:4', 'نِعۡمَهۡ'), ('35:43:15', 'سُنَّهۡ'), ('35:43:19', 'لِسُنَّهۡ'), ('35:43:24', 'لِسُنَّهۡ'), ('40:6:3', 'كَلِمَهۡ'), ('40:85:8', 'سُنَّهۡ'), ('43:32:3', 'رَحۡمَهۡ'), ('43:32:21', 'وَرَحۡمَهۡ'), ('44:43:2', 'شَجَرَهۡ'), ('52:29:4', 'بِنِعۡمَهۡ'), ('56:89:3', 'وَجَنَّهۡ'), ('58:8:16', 'وَمَعۡصِيَهۡ'), ('58:9:10', 'وَمَعۡصِيَهۡ'), ('66:10:6', 'ٱمۡرَأَهۡ'), ('66:10:8', 'وَٱمۡرَأَهۡ'), ('66:11:6', 'ٱمۡرَأَهۡ'), ('66:12:2', 'ٱبۡنَهۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف بالهاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w1'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w1'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w1'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الوقف بالهاء'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 378) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 357) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 358) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 359);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'هاء التأنيث المرسومة تاءً (رحمت، نعمت، امرأت...)'), sid FROM occ;

-- اللات، مرضات، ذات بهجة، ولات: 7 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'اللات، مرضات، ذات بهجة، ولات', 'وقف الكسائي على اللات ومرضات وذات بهجة ولات بالهاء، والباقون بالتاء.', '{"fn": "fixed", "args": {"occ": [["2:207:7", "2:207:7", "مَرۡضَاتِ"], ["2:265:6", "2:265:6", "مَرۡضَاتِ"], ["4:114:21", "4:114:21", "مَرۡضَاتِ"], ["27:60:13", "27:60:13", "ذَاتَ"], ["38:3:8", "38:3:8", "وَّلَاتَ"], ["53:19:2", "53:19:2", "ٱللَّٰتَ"], ["66:1:10", "66:1:10", "مَرۡضَاتَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w2'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'اللات، مرضات، ذات بهجة، ولات'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:207:7', '2:207:7', 'مَرۡضَاتِ'),
  ('2:265:6', '2:265:6', 'مَرۡضَاتِ'),
  ('4:114:21', '4:114:21', 'مَرۡضَاتِ'),
  ('27:60:13', '27:60:13', 'ذَاتَ'),
  ('38:3:8', '38:3:8', 'وَّلَاتَ'),
  ('53:19:2', '53:19:2', 'ٱللَّٰتَ'),
  ('66:1:10', '66:1:10', 'مَرۡضَاتَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف بالتاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w2'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w2'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w2'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w2'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w2'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w2'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف بالتاء'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الوقف بالتاء'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف بالتاء'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 379) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 359);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('2:207:7', 'مَرۡضَاهۡ'), ('2:265:6', 'مَرۡضَاهۡ'), ('4:114:21', 'مَرۡضَاهۡ'), ('27:60:13', 'ذَاهۡ'), ('38:3:8', 'وَّلَاهۡ'), ('53:19:2', 'ٱللَّٰهۡ'), ('66:1:10', 'مَرۡضَاهۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف بالهاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w2'), NULL::text, '180'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 379) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 359);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'اللات، مرضات، ذات بهجة، ولات'), sid FROM occ;

-- هيهات: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'هيهات', 'وقف البزي والكسائي على هيهات بالهاء، والباقون بالتاء.', '{"fn": "fixed", "args": {"occ": [["23:36:1", "23:36:1", "هَيۡهَاتَ"], ["23:36:2", "23:36:2", "هَيۡهَاتَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w3'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'هيهات'), person('البزي'), riwaya('ابن كثير', 'البزي'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'هيهات'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('23:36:1', '23:36:1', 'هَيۡهَاتَ'),
  ('23:36:2', '23:36:2', 'هَيۡهَاتَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف بالتاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w3'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w3'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w3'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w3'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w3'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w3'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف بالتاء'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الوقف بالتاء'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف بالتاء'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 379) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 360);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('23:36:1', 'هَيۡهَاهۡ'), ('23:36:2', 'هَيۡهَاهۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف بالهاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('البزي'), riwaya('ابن كثير', 'البزي'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w3'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w3'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 379) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 360);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'هيهات'), sid FROM occ;

-- يا أبت: 8 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'يا أبت', 'وقف ابن كثير وابن عامر وأبو جعفر ويعقوب على «يا أبت» بالهاء، والباقون بالتاء.', '{"fn": "fixed", "args": {"occ": [["12:4:5", "12:4:5", "يَٰٓأَبَتِ"], ["12:100:9", "12:100:9", "يَٰٓأَبَتِ"], ["19:42:4", "19:42:4", "يَٰٓأَبَتِ"], ["19:43:1", "19:43:1", "يَٰٓأَبَتِ"], ["19:44:1", "19:44:1", "يَٰٓأَبَتِ"], ["19:45:1", "19:45:1", "يَٰٓأَبَتِ"], ["28:26:3", "28:26:3", "يَٰٓأَبَتِ"], ["37:102:17", "37:102:17", "يَٰٓأَبَتِ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w4'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'يا أبت'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'يا أبت'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'يا أبت'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'يا أبت'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('12:4:5', '12:4:5', 'يَٰٓأَبَتِ'),
  ('12:100:9', '12:100:9', 'يَٰٓأَبَتِ'),
  ('19:42:4', '19:42:4', 'يَٰٓأَبَتِ'),
  ('19:43:1', '19:43:1', 'يَٰٓأَبَتِ'),
  ('19:44:1', '19:44:1', 'يَٰٓأَبَتِ'),
  ('19:45:1', '19:45:1', 'يَٰٓأَبَتِ'),
  ('28:26:3', '28:26:3', 'يَٰٓأَبَتِ'),
  ('37:102:17', '37:102:17', 'يَٰٓأَبَتِ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف بالتاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w4'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w4'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w4'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w4'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w4'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف بالتاء'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 380) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 360);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:4:5', 'يَٰٓأَبَهۡ'), ('12:100:9', 'يَٰٓأَبَهۡ'), ('19:42:4', 'يَٰٓأَبَهۡ'), ('19:43:1', 'يَٰٓأَبَهۡ'), ('19:44:1', 'يَٰٓأَبَهۡ'), ('19:45:1', 'يَٰٓأَبَهۡ'), ('28:26:3', 'يَٰٓأَبَهۡ'), ('37:102:17', 'يَٰٓأَبَهۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف بالهاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w4'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w4'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 380) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 46) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 360);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'يا أبت'), sid FROM occ;

-- وكأيّن: 7 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'وكأيّن', 'وقف أبو عمرو على «وكأين» بالياء (وكأيْ)، والباقون بالنون اتباعًا للرسم.', '{"fn": "fixed", "args": {"occ": [["3:146:1", "3:146:1", "وَكَأَيِّن"], ["12:105:1", "12:105:1", "وَكَأَيِّن"], ["22:45:1", "22:45:1", "فَكَأَيِّن"], ["22:48:1", "22:48:1", "وَكَأَيِّن"], ["29:60:1", "29:60:1", "وَكَأَيِّن"], ["47:13:1", "47:13:1", "وَكَأَيِّن"], ["65:8:1", "65:8:1", "وَكَأَيِّن"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w5'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'وكأيّن'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'وكأيّن'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('3:146:1', '3:146:1', 'وَكَأَيِّن'),
  ('12:105:1', '12:105:1', 'وَكَأَيِّن'),
  ('22:45:1', '22:45:1', 'فَكَأَيِّن'),
  ('22:48:1', '22:48:1', 'وَكَأَيِّن'),
  ('29:60:1', '29:60:1', 'وَكَأَيِّن'),
  ('47:13:1', '47:13:1', 'وَكَأَيِّن'),
  ('65:8:1', '65:8:1', 'وَكَأَيِّن');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف بالنون' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w5'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w5'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w5'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w5'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w5'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w5'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف بالنون'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف بالنون'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 380) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 370);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('3:146:1', 'وَكَأَيّۡ'), ('12:105:1', 'وَكَأَيّۡ'), ('22:45:1', 'فَكَأَيّۡ'), ('22:48:1', 'وَكَأَيّۡ'), ('29:60:1', 'وَكَأَيّۡ'), ('47:13:1', 'وَكَأَيّۡ'), ('65:8:1', 'وَكَأَيّۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف بالياء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w5'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الوقف بالياء'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 380) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 370);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'وكأيّن'), sid FROM occ;

-- مالِ هذا (النساء، الكهف، الفرقان، المعارج): 4 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'مالِ هذا (النساء، الكهف، الفرقان، المعارج)', 'رُسمت اللام مفصولة عما بعدها؛ فوقف أبو عمرو على «ما»، واختُلف عن الكسائي فروي عنه الوقف على «ما» وعلى اللام، ووقف الباقون ويعقوب على اللام. وصوّب في النشر جواز الوجهين للجميع، وهو وقف اختبار لا يُبتدأ بما بعده.', '{"fn": "fixed", "args": {"occ": [["4:78:30", "4:78:30", "فَمَالِ"], ["18:49:10", "18:49:10", "مَالِ"], ["25:7:2", "25:7:2", "مَالِ"], ["70:36:1", "70:36:1", "فَمَالِ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w6'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'مالِ هذا (النساء، الكهف، الفرقان، المعارج)'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'مالِ هذا (النساء، الكهف، الفرقان، المعارج)'), person('الكسائي'), NULL, true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('4:78:30', '4:78:30', 'فَمَالِ'),
  ('18:49:10', '18:49:10', 'مَالِ'),
  ('25:7:2', '25:7:2', 'مَالِ'),
  ('70:36:1', '70:36:1', 'فَمَالِ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف على اللام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w6'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w6'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w6'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w6'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w6'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w6'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b10'), NULL::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف على اللام'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف على اللام'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 381) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 51) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 368);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('4:78:30', 'فَمَا'), ('18:49:10', 'مَا'), ('25:7:2', 'مَا'), ('70:36:1', 'فَمَا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف على «ما»' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w6'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w6'), NULL::text, '181'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 381) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 368);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'مالِ هذا (النساء، الكهف، الفرقان، المعارج)'), sid FROM occ;

-- أيّهَ (الزخرف، النور، الرحمن): 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'أيّهَ (الزخرف، النور، الرحمن)', 'وقف أبو عمرو والكسائي على «أيه» في المواضع الثلاثة بالألف، والباقون بغير ألف اتباعًا للرسم.', '{"fn": "fixed", "args": {"occ": [["24:31:75", "24:31:75", "أَيُّهَ"], ["43:49:2", "43:49:2", "يَٰٓأَيُّهَ"], ["55:31:3", "55:31:3", "أَيُّهَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w7'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'أيّهَ (الزخرف، النور، الرحمن)'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'أيّهَ (الزخرف، النور، الرحمن)'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'أيّهَ (الزخرف، النور، الرحمن)'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('24:31:75', '24:31:75', 'أَيُّهَ'),
  ('43:49:2', '43:49:2', 'يَٰٓأَيُّهَ'),
  ('55:31:3', '55:31:3', 'أَيُّهَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف بغير ألف' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w7'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w7'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w7'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w7'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w7'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف بغير ألف'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف بغير ألف'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 382) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 383) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 369);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('24:31:75', 'أَيُّهَا'), ('43:49:2', 'يَٰٓأَيُّهَا'), ('55:31:3', 'أَيُّهَا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف بالألف' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w7'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w7'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الوقف بالألف'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 382) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 369);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'أيّهَ (الزخرف، النور، الرحمن)'), sid FROM occ;

-- ويكأنّ، ويكأنّه (القصص): 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'ويكأنّ، ويكأنّه (القصص)', 'وقف الكسائي على الياء (وَيْ) وأبو عمرو على الكاف (وَيْكَ)، والباقون ويعقوب على الكلمة كلها كرسمها، وهو الصحيح.', '{"fn": "fixed", "args": {"occ": [["28:82:7", "28:82:7", "وَيۡكَأَنَّ"], ["28:82:23", "28:82:23", "وَيۡكَأَنَّهُۥ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w8'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ويكأنّ، ويكأنّه (القصص)'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'ويكأنّ، ويكأنّه (القصص)'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('28:82:7', '28:82:7', 'وَيۡكَأَنَّ'),
  ('28:82:23', '28:82:23', 'وَيۡكَأَنَّهُۥ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف على الكلمة كلها' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w8'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w8'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w8'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w8'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w8'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b11'), NULL::text, '38'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف على الكلمة كلها'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف على الكلمة كلها'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 384) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 51) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 367);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('28:82:7', 'وَيۡ'), ('28:82:23', 'وَيۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف على الياء (وَيْ)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w8'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 384) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 367);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('28:82:7', 'وَيۡكۡ'), ('28:82:23', 'وَيۡكۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف على الكاف (وَيْكَ)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w8'), NULL::text, '182'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 384) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 367);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'ويكأنّ، ويكأنّه (القصص)'), sid FROM occ;

-- أيًّا ما (الإسراء): 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'أيًّا ما (الإسراء)', 'وقف حمزة والكسائي ورويس على «أيًّا» بإبدال التنوين ألفًا، والباقون وخلف على «ما». والأرجح في النشر جواز الوقف على كلٍّ منهما للجميع.', '{"fn": "fixed", "args": {"occ": [["17:110:7", "17:110:7", "أَيࣰّا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w9'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'أيًّا ما (الإسراء)'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'أيًّا ما (الإسراء)'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'أيًّا ما (الإسراء)'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('17:110:7', '17:110:7', 'أَيࣰّا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف على «ما»' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w9'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w9'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w9'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w9'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w9'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b8'), NULL::text, '37'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف على «ما»'::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الوقف على «ما»'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 385) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 50) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 366);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('17:110:7', 'أَيَّا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف على «أيًّا»' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w9'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w9'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b7'), NULL::text, '37'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 385) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 50) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 366);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'أيًّا ما (الإسراء)'), sid FROM occ;

-- فيمَ، مِمَّ، عَمَّ، لِمَ، بِمَ: 25 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'فيمَ، مِمَّ، عَمَّ، لِمَ، بِمَ', 'وقف البزي بخلف عنه ويعقوب على «ما» الاستفهامية المحذوفة الألف بهاء السكت (فيمه، لمه...)، والباقون بغير هاء.', '{"fn": "fixed", "args": {"occ": [["2:91:22", "2:91:22", "فَلِمَ"], ["3:65:3", "3:65:3", "لِمَ"], ["3:66:8", "3:66:8", "فَلِمَ"], ["3:70:3", "3:70:3", "لِمَ"], ["3:71:3", "3:71:3", "لِمَ"], ["3:98:4", "3:98:4", "لِمَ"], ["3:99:4", "3:99:4", "لِمَ"], ["3:183:24", "3:183:24", "فَلِمَ"], ["4:77:29", "4:77:29", "لِمَ"], ["4:97:8", "4:97:8", "فِيمَ"], ["5:18:9", "5:18:9", "فَلِمَ"], ["7:164:5", "7:164:5", "لِمَ"], ["9:43:4", "9:43:4", "لِمَ"], ["15:54:7", "15:54:7", "فَبِمَ"], ["19:42:5", "19:42:5", "لِمَ"], ["20:125:3", "20:125:3", "لِمَ"], ["27:35:6", "27:35:6", "بِمَ"], ["27:46:3", "27:46:3", "لِمَ"], ["41:21:3", "41:21:3", "لِمَ"], ["61:2:4", "61:2:4", "لِمَ"], ["61:5:6", "61:5:6", "لِمَ"], ["66:1:3", "66:1:3", "لِمَ"], ["78:1:1", "78:1:1", "عَمَّ"], ["79:43:1", "79:43:1", "فِيمَ"], ["86:5:3", "86:5:3", "مِمَّ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'فيمَ، مِمَّ، عَمَّ، لِمَ، بِمَ'), person('البزي'), riwaya('ابن كثير', 'البزي'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'فيمَ، مِمَّ، عَمَّ، لِمَ، بِمَ'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:91:22', '2:91:22', 'فَلِمَ'),
  ('3:65:3', '3:65:3', 'لِمَ'),
  ('3:66:8', '3:66:8', 'فَلِمَ'),
  ('3:70:3', '3:70:3', 'لِمَ'),
  ('3:71:3', '3:71:3', 'لِمَ'),
  ('3:98:4', '3:98:4', 'لِمَ'),
  ('3:99:4', '3:99:4', 'لِمَ'),
  ('3:183:24', '3:183:24', 'فَلِمَ'),
  ('4:77:29', '4:77:29', 'لِمَ'),
  ('4:97:8', '4:97:8', 'فِيمَ'),
  ('5:18:9', '5:18:9', 'فَلِمَ'),
  ('7:164:5', '7:164:5', 'لِمَ'),
  ('9:43:4', '9:43:4', 'لِمَ'),
  ('15:54:7', '15:54:7', 'فَبِمَ'),
  ('19:42:5', '19:42:5', 'لِمَ'),
  ('20:125:3', '20:125:3', 'لِمَ'),
  ('27:35:6', '27:35:6', 'بِمَ'),
  ('27:46:3', '27:46:3', 'لِمَ'),
  ('41:21:3', '41:21:3', 'لِمَ'),
  ('61:2:4', '61:2:4', 'لِمَ'),
  ('61:5:6', '61:5:6', 'لِمَ'),
  ('66:1:3', '66:1:3', 'لِمَ'),
  ('78:1:1', '78:1:1', 'عَمَّ'),
  ('79:43:1', '79:43:1', 'فِيمَ'),
  ('86:5:3', '86:5:3', 'مِمَّ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف بغير هاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف بغير هاء'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 386) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 360) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 361);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('2:91:22', 'فَلِمَهۡ'), ('3:65:3', 'لِمَهۡ'), ('3:66:8', 'فَلِمَهۡ'), ('3:70:3', 'لِمَهۡ'), ('3:71:3', 'لِمَهۡ'), ('3:98:4', 'لِمَهۡ'), ('3:99:4', 'لِمَهۡ'), ('3:183:24', 'فَلِمَهۡ'), ('4:77:29', 'لِمَهۡ'), ('4:97:8', 'فِيمَهۡ'), ('5:18:9', 'فَلِمَهۡ'), ('7:164:5', 'لِمَهۡ'), ('9:43:4', 'لِمَهۡ'), ('15:54:7', 'فَبِمَهۡ'), ('19:42:5', 'لِمَهۡ'), ('20:125:3', 'لِمَهۡ'), ('27:35:6', 'بِمَهۡ'), ('27:46:3', 'لِمَهۡ'), ('41:21:3', 'لِمَهۡ'), ('61:2:4', 'لِمَهۡ'), ('61:5:6', 'لِمَهۡ'), ('66:1:3', 'لِمَهۡ'), ('78:1:1', 'عَمَّهۡ'), ('79:43:1', 'فِيمَهۡ'), ('86:5:3', 'مِمَّهۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف بهاء السكت' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:w10'), NULL::text, '183'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b2'), NULL::text, '36'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 386) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 46) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 47) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 360) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 361);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'فيمَ، مِمَّ، عَمَّ، لِمَ، بِمَ'), sid FROM occ;

-- هاء السكت في «هو» و«هي» ليعقوب: 544 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'هاء السكت في «هو» و«هي» ليعقوب', 'وقف يعقوب على «هو» و«هي» حيث وقعا بهاء السكت (هُوَهْ، هِيَهْ)، والباقون بغير هاء.', '{"fn": "fixed", "args": {"occ": [["2:29:1", "2:29:1", "هُوَ"], ["2:29:16", "2:29:16", "وَهُوَ"], ["2:37:9", "2:37:9", "هُوَ"], ["2:54:24", "2:54:24", "هُوَ"], ["2:61:26", "2:61:26", "هُوَ"], ["2:61:29", "2:61:29", "هُوَ"], ["2:68:8", "2:68:8", "هِيَ"], ["2:70:8", "2:70:8", "هِيَ"], ["2:74:7", "2:74:7", "فَهِيَ"], ["2:85:19", "2:85:19", "وَهُوَ"], ["2:91:16", "2:91:16", "وَهُوَ"], ["2:96:16", "2:96:16", "هُوَ"], ["2:112:6", "2:112:6", "وَهُوَ"], ["2:120:14", "2:120:14", "هُوَ"], ["2:137:17", "2:137:17", "وَهُوَ"], ["2:139:5", "2:139:5", "وَهُوَ"], ["2:148:3", "2:148:3", "هُوَ"], ["2:163:7", "2:163:7", "هُوَ"], ["2:184:23", "2:184:23", "فَهُوَ"], ["2:189:5", "2:189:5", "هِيَ"], ["2:204:15", "2:204:15", "وَهُوَ"], ["2:216:4", "2:216:4", "وَهُوَ"], ["2:216:11", "2:216:11", "وَهُوَ"], ["2:216:18", "2:216:18", "وَهُوَ"], ["2:217:44", "2:217:44", "وَهُوَ"], ["2:222:5", "2:222:5", "هُوَ"], ["2:249:32", "2:249:32", "هُوَ"], ["2:255:5", "2:255:5", "هُوَ"], ["2:255:48", "2:255:48", "وَهُوَ"], ["2:259:6", "2:259:6", "وَهِيَ"], ["2:271:5", "2:271:5", "هِيَ"], ["2:271:10", "2:271:10", "فَهُوَ"], ["2:282:48", "2:282:48", "هُوَ"], ["3:2:5", "3:2:5", "هُوَ"], ["3:6:1", "3:6:1", "هُوَ"], ["3:6:11", "3:6:11", "هُوَ"], ["3:7:1", "3:7:1", "هُوَ"], ["3:18:7", "3:18:7", "هُوَ"], ["3:18:16", "3:18:16", "هُوَ"], ["3:37:24", "3:37:24", "هُوَ"], ["3:39:3", "3:39:3", "وَهُوَ"], ["3:62:3", "3:62:3", "لَهُوَ"], ["3:62:13", "3:62:13", "لَهُوَ"], ["3:78:11", "3:78:11", "هُوَ"], ["3:78:15", "3:78:15", "هُوَ"], ["3:78:20", "3:78:20", "هُوَ"], ["3:85:9", "3:85:9", "وَهُوَ"], ["3:150:4", "3:150:4", "وَهُوَ"], ["3:165:11", "3:165:11", "هُوَ"], ["3:180:10", "3:180:10", "هُوَ"], ["3:180:14", "3:180:14", "هُوَ"], ["4:87:5", "4:87:5", "هُوَ"], ["4:92:29", "4:92:29", "وَهُوَ"], ["4:108:8", "4:108:8", "وَهُوَ"], ["4:124:9", "4:124:9", "وَهُوَ"], ["4:125:8", "4:125:8", "وَهُوَ"], ["4:142:5", "4:142:5", "وَهُوَ"], ["4:176:19", "4:176:19", "وَهُوَ"], ["5:5:39", "5:5:39", "وَهُوَ"], ["5:8:17", "5:8:17", "هُوَ"], ["5:17:7", "5:17:7", "هُوَ"], ["5:45:20", "5:45:20", "فَهُوَ"], ["5:72:7", "5:72:7", "هُوَ"], ["5:76:14", "5:76:14", "هُوَ"], ["5:120:7", "5:120:7", "وَهُوَ"], ["6:2:1", "6:2:1", "هُوَ"], ["6:3:1", "6:3:1", "وَهُوَ"], ["6:13:7", "6:13:7", "وَهُوَ"], ["6:14:9", "6:14:9", "وَهُوَ"], ["6:17:9", "6:17:9", "هُوَ"], ["6:17:13", "6:17:13", "فَهُوَ"], ["6:18:1", "6:18:1", "وَهُوَ"], ["6:18:5", "6:18:5", "وَهُوَ"], ["6:19:31", "6:19:31", "هُوَ"], ["6:29:3", "6:29:3", "هِيَ"], ["6:57:20", "6:57:20", "وَهُوَ"], ["6:59:7", "6:59:7", "هُوَ"], ["6:60:1", "6:60:1", "وَهُوَ"], ["6:61:1", "6:61:1", "وَهُوَ"], ["6:62:10", "6:62:10", "وَهُوَ"], ["6:65:2", "6:65:2", "هُوَ"], ["6:66:4", "6:66:4", "وَهُوَ"], ["6:71:34", "6:71:34", "هُوَ"], ["6:72:5", "6:72:5", "وَهُوَ"], ["6:73:1", "6:73:1", "وَهُوَ"], ["6:73:22", "6:73:22", "وَهُوَ"], ["6:90:13", "6:90:13", "هُوَ"], ["6:97:1", "6:97:1", "وَهُوَ"], ["6:98:1", "6:98:1", "وَهُوَ"], ["6:99:1", "6:99:1", "وَهُوَ"], ["6:101:15", "6:101:15", "وَهُوَ"], ["6:102:7", "6:102:7", "هُوَ"], ["6:102:12", "6:102:12", "وَهُوَ"], ["6:103:4", "6:103:4", "وَهُوَ"], ["6:103:7", "6:103:7", "وَهُوَ"], ["6:106:10", "6:106:10", "هُوَ"], ["6:114:5", "6:114:5", "وَهُوَ"], ["6:115:9", "6:115:9", "وَهُوَ"], ["6:117:3", "6:117:3", "هُوَ"], ["6:117:9", "6:117:9", "وَهُوَ"], ["6:119:28", "6:119:28", "هُوَ"], ["6:127:6", "6:127:6", "وَهُوَ"], ["6:136:25", "6:136:25", "فَهُوَ"], ["6:141:1", "6:141:1", "وَهُوَ"], ["6:152:7", "6:152:7", "هِيَ"], ["6:164:6", "6:164:6", "وَهُوَ"], ["6:165:1", "6:165:1", "وَهُوَ"], ["7:27:18", "7:27:18", "هُوَ"], ["7:32:13", "7:32:13", "هِيَ"], ["7:57:1", "7:57:1", "وَهُوَ"], ["7:87:17", "7:87:17", "وَهُوَ"], ["7:107:4", "7:107:4", "هِيَ"], ["7:108:4", "7:108:4", "هِيَ"], ["7:117:8", "7:117:8", "هِيَ"], ["7:140:6", "7:140:6", "وَهُوَ"], ["7:155:24", "7:155:24", "هِيَ"], ["7:158:17", "7:158:17", "هُوَ"], ["7:178:4", "7:178:4", "فَهُوَ"], ["7:184:8", "7:184:8", "هُوَ"], ["7:187:15", "7:187:15", "هُوَ"], ["7:189:1", "7:189:1", "هُوَ"], ["7:196:7", "7:196:7", "وَهُوَ"], ["8:19:8", "8:19:8", "فَهُوَ"], ["8:32:7", "8:32:7", "هُوَ"], ["8:61:10", "8:61:10", "هُوَ"], ["8:62:8", "8:62:8", "هُوَ"], ["9:3:18", "9:3:18", "فَهُوَ"], ["9:31:20", "9:31:20", "هُوَ"], ["9:33:1", "9:33:1", "هُوَ"], ["9:40:39", "9:40:39", "هِيَ"], ["9:51:9", "9:51:9", "هُوَ"], ["9:61:6", "9:61:6", "هُوَ"], ["9:68:10", "9:68:10", "هِيَ"], ["9:72:22", "9:72:22", "هُوَ"], ["9:104:5", "9:104:5", "هُوَ"], ["9:104:14", "9:104:14", "هُوَ"], ["9:111:35", "9:111:35", "هُوَ"], ["9:118:29", "9:118:29", "هُوَ"], ["9:129:9", "9:129:9", "هُوَ"], ["9:129:12", "9:129:12", "وَهُوَ"], ["10:5:1", "10:5:1", "هُوَ"], ["10:22:1", "10:22:1", "هُوَ"], ["10:53:3", "10:53:3", "هُوَ"], ["10:56:1", "10:56:1", "هُوَ"], ["10:58:7", "10:58:7", "هُوَ"], ["10:64:13", "10:64:13", "هُوَ"], ["10:65:8", "10:65:8", "هُوَ"], ["10:67:1", "10:67:1", "هُوَ"], ["10:68:6", "10:68:6", "هُوَ"], ["10:107:9", "10:107:9", "هُوَ"], ["10:107:22", "10:107:22", "وَهُوَ"], ["10:109:9", "10:109:9", "وَهُوَ"], ["11:4:4", "11:4:4", "وَهُوَ"], ["11:7:1", "11:7:1", "وَهُوَ"], ["11:14:13", "11:14:13", "هُوَ"], ["11:34:15", "11:34:15", "هُوَ"], ["11:42:1", "11:42:1", "وَهِيَ"], ["11:56:11", "11:56:11", "هُوَ"], ["11:61:14", "11:61:14", "هُوَ"], ["11:66:16", "11:66:16", "هُوَ"], ["11:83:5", "11:83:5", "هِيَ"], ["11:93:14", "11:93:14", "هُوَ"], ["11:102:7", "11:102:7", "وَهِيَ"], ["12:23:3", "12:23:3", "هُوَ"], ["12:26:2", "12:26:2", "هِيَ"], ["12:26:17", "12:26:17", "وَهُوَ"], ["12:27:8", "12:27:8", "وَهُوَ"], ["12:34:8", "12:34:8", "هُوَ"], ["12:64:15", "12:64:15", "وَهُوَ"], ["12:75:7", "12:75:7", "فَهُوَ"], ["12:80:35", "12:80:35", "وَهُوَ"], ["12:83:16", "12:83:16", "هُوَ"], ["12:84:11", "12:84:11", "فَهُوَ"], ["12:92:9", "12:92:9", "وَهُوَ"], ["12:98:7", "12:98:7", "هُوَ"], ["12:100:44", "12:100:44", "هُوَ"], ["12:104:7", "12:104:7", "هُوَ"], ["13:3:1", "13:3:1", "وَهُوَ"], ["13:10:10", "13:10:10", "هُوَ"], ["13:12:1", "13:12:1", "هُوَ"], ["13:13:17", "13:13:17", "وَهُوَ"], ["13:14:20", "13:14:20", "هُوَ"], ["13:16:43", "13:16:43", "وَهُوَ"], ["13:19:10", "13:19:10", "هُوَ"], ["13:30:19", "13:30:19", "هُوَ"], ["13:30:24", "13:30:24", "هُوَ"], ["13:33:2", "13:33:2", "هُوَ"], ["13:41:14", "13:41:14", "وَهُوَ"], ["14:4:17", "14:4:17", "وَهُوَ"], ["14:17:11", "14:17:11", "هُوَ"], ["14:18:20", "14:18:20", "هُوَ"], ["14:52:8", "14:52:8", "هُوَ"], ["15:25:3", "15:25:3", "هُوَ"], ["15:50:3", "15:50:3", "هُوَ"], ["15:86:3", "15:86:3", "هُوَ"], ["16:4:6", "16:4:6", "هُوَ"], ["16:10:1", "16:10:1", "هُوَ"], ["16:14:1", "16:14:1", "وَهُوَ"], ["16:51:8", "16:51:8", "هُوَ"], ["16:58:8", "16:58:8", "وَهُوَ"], ["16:60:10", "16:60:10", "وَهُوَ"], ["16:63:12", "16:63:12", "فَهُوَ"], ["16:75:15", "16:75:15", "فَهُوَ"], ["16:76:11", "16:76:11", "وَهُوَ"], ["16:76:22", "16:76:22", "هُوَ"], ["16:76:26", "16:76:26", "وَهُوَ"], ["16:77:12", "16:77:12", "هُوَ"], ["16:92:17", "16:92:17", "هِيَ"], ["16:95:10", "16:95:10", "هُوَ"], ["16:97:8", "16:97:8", "وَهُوَ"], ["16:125:10", "16:125:10", "هِيَ"], ["16:125:14", "16:125:14", "هُوَ"], ["16:125:20", "16:125:20", "وَهُوَ"], ["16:126:10", "16:126:10", "لَهُوَ"], ["17:1:19", "17:1:19", "هُوَ"], ["17:9:6", "17:9:6", "هِيَ"], ["17:19:7", "17:19:7", "وَهُوَ"], ["17:34:7", "17:34:7", "هِيَ"], ["17:51:20", "17:51:20", "هُوَ"], ["17:53:5", "17:53:5", "هِيَ"], ["17:72:6", "17:72:6", "فَهُوَ"], ["17:82:5", "17:82:5", "هُوَ"], ["17:84:9", "17:84:9", "هُوَ"], ["17:97:4", "17:97:4", "فَهُوَ"], ["18:17:26", "18:17:26", "فَهُوَ"], ["18:34:6", "18:34:6", "وَهُوَ"], ["18:35:3", "18:35:3", "وَهُوَ"], ["18:37:4", "18:37:4", "وَهُوَ"], ["18:38:2", "18:38:2", "هُوَ"], ["18:42:10", "18:42:10", "وَهِيَ"], ["18:44:5", "18:44:5", "هُوَ"], ["19:9:5", "19:9:5", "هُوَ"], ["19:21:5", "19:21:5", "هُوَ"], ["19:75:21", "19:75:21", "هُوَ"], ["20:8:5", "20:8:5", "هُوَ"], ["20:18:2", "20:18:2", "هِيَ"], ["20:20:3", "20:20:3", "هِيَ"], ["20:98:8", "20:98:8", "هُوَ"], ["20:112:5", "20:112:5", "وَهُوَ"], ["21:4:8", "21:4:8", "وَهُوَ"], ["21:5:8", "21:5:8", "هُوَ"], ["21:18:8", "21:18:8", "هُوَ"], ["21:33:1", "21:33:1", "وَهُوَ"], ["21:94:5", "21:94:5", "وَهُوَ"], ["21:97:5", "21:97:5", "هِيَ"], ["22:6:4", "22:6:4", "هُوَ"], ["22:11:23", "22:11:23", "هُوَ"], ["22:12:12", "22:12:12", "هُوَ"], ["22:30:6", "22:30:6", "فَهُوَ"], ["22:45:5", "22:45:5", "وَهِيَ"], ["22:45:7", "22:45:7", "فَهِيَ"], ["22:48:6", "22:48:6", "وَهِيَ"], ["22:58:16", "22:58:16", "لَهُوَ"], ["22:62:4", "22:62:4", "هُوَ"], ["22:62:11", "22:62:11", "هُوَ"], ["22:62:15", "22:62:15", "هُوَ"], ["22:64:10", "22:64:10", "لَهُوَ"], ["22:66:1", "22:66:1", "وَهُوَ"], ["22:78:6", "22:78:6", "هُوَ"], ["22:78:18", "22:78:18", "هُوَ"], ["22:78:39", "22:78:39", "هُوَ"], ["23:25:2", "23:25:2", "هُوَ"], ["23:37:2", "23:37:2", "هِيَ"], ["23:38:2", "23:38:2", "هُوَ"], ["23:72:7", "23:72:7", "وَهُوَ"], ["23:78:1", "23:78:1", "وَهُوَ"], ["23:79:1", "23:79:1", "وَهُوَ"], ["23:80:1", "23:80:1", "وَهُوَ"], ["23:88:7", "23:88:7", "وَهُوَ"], ["23:96:3", "23:96:3", "هِيَ"], ["23:100:9", "23:100:9", "هُوَ"], ["23:116:8", "23:116:8", "هُوَ"], ["24:11:12", "24:11:12", "هُوَ"], ["24:15:13", "24:15:13", "وَهُوَ"], ["24:25:9", "24:25:9", "هُوَ"], ["24:28:16", "24:28:16", "هُوَ"], ["25:5:5", "25:5:5", "فَهِيَ"], ["25:47:1", "25:47:1", "وَهُوَ"], ["25:48:1", "25:48:1", "وَهُوَ"], ["25:53:1", "25:53:1", "وَهُوَ"], ["25:54:1", "25:54:1", "وَهُوَ"], ["25:62:1", "25:62:1", "وَهُوَ"], ["26:9:3", "26:9:3", "لَهُوَ"], ["26:32:4", "26:32:4", "هِيَ"], ["26:33:4", "26:33:4", "هِيَ"], ["26:45:5", "26:45:5", "هِيَ"], ["26:68:3", "26:68:3", "لَهُوَ"], ["26:78:3", "26:78:3", "فَهُوَ"], ["26:79:2", "26:79:2", "هُوَ"], ["26:80:3", "26:80:3", "فَهُوَ"], ["26:104:3", "26:104:3", "لَهُوَ"], ["26:122:3", "26:122:3", "لَهُوَ"], ["26:140:3", "26:140:3", "لَهُوَ"], ["26:159:3", "26:159:3", "لَهُوَ"], ["26:175:3", "26:175:3", "لَهُوَ"], ["26:191:3", "26:191:3", "لَهُوَ"], ["26:220:2", "26:220:2", "هُوَ"], ["27:16:16", "27:16:16", "لَهُوَ"], ["27:26:5", "27:26:5", "هُوَ"], ["27:42:8", "27:42:8", "هُوَ"], ["27:78:6", "27:78:6", "وَهُوَ"], ["27:88:5", "27:88:5", "وَهِيَ"], ["28:16:11", "28:16:11", "هُوَ"], ["28:19:7", "28:19:7", "هُوَ"], ["28:34:3", "28:34:3", "هُوَ"], ["28:39:2", "28:39:2", "هُوَ"], ["28:49:7", "28:49:7", "هُوَ"], ["28:56:11", "28:56:11", "وَهُوَ"], ["28:61:5", "28:61:5", "فَهُوَ"], ["28:61:13", "28:61:13", "هُوَ"], ["28:70:1", "28:70:1", "وَهُوَ"], ["28:70:6", "28:70:6", "هُوَ"], ["28:78:18", "28:78:18", "هُوَ"], ["28:85:16", "28:85:16", "هُوَ"], ["28:88:10", "28:88:10", "هُوَ"], ["29:5:10", "29:5:10", "وَهُوَ"], ["29:26:10", "29:26:10", "هُوَ"], ["29:42:10", "29:42:10", "وَهُوَ"], ["29:46:7", "29:46:7", "هِيَ"], ["29:49:2", "29:49:2", "هُوَ"], ["29:60:10", "29:60:10", "وَهُوَ"], ["29:64:11", "29:64:11", "لَهِيَ"], ["30:5:6", "30:5:6", "وَهُوَ"], ["30:27:1", "30:27:1", "وَهُوَ"], ["30:27:7", "30:27:7", "وَهُوَ"], ["30:27:16", "30:27:16", "وَهُوَ"], ["30:35:5", "30:35:5", "فَهُوَ"], ["30:50:15", "30:50:15", "وَهُوَ"], ["30:54:22", "30:54:22", "وَهُوَ"], ["31:9:6", "31:9:6", "وَهُوَ"], ["31:13:5", "31:13:5", "وَهُوَ"], ["31:22:6", "31:22:6", "وَهُوَ"], ["31:26:8", "31:26:8", "هُوَ"], ["31:30:4", "31:30:4", "هُوَ"], ["31:30:14", "31:30:14", "هُوَ"], ["31:33:14", "31:33:14", "هُوَ"], ["32:3:5", "32:3:5", "هُوَ"], ["32:25:3", "32:25:3", "هُوَ"], ["33:4:26", "33:4:26", "وَهُوَ"], ["33:5:3", "33:5:3", "هُوَ"], ["33:13:20", "33:13:20", "هِيَ"], ["33:43:1", "33:43:1", "هُوَ"], ["34:1:15", "34:1:15", "وَهُوَ"], ["34:2:16", "34:2:16", "وَهُوَ"], ["34:6:10", "34:6:10", "هُوَ"], ["34:21:13", "34:21:13", "هُوَ"], ["34:23:20", "34:23:20", "وَهُوَ"], ["34:26:9", "34:26:9", "وَهُوَ"], ["34:27:9", "34:27:9", "هُوَ"], ["34:39:16", "34:39:16", "فَهُوَ"], ["34:39:18", "34:39:18", "وَهُوَ"], ["34:46:17", "34:46:17", "هُوَ"], ["34:47:6", "34:47:6", "فَهُوَ"], ["34:47:13", "34:47:13", "وَهُوَ"], ["35:2:17", "35:2:17", "وَهُوَ"], ["35:3:19", "35:3:19", "هُوَ"], ["35:10:23", "35:10:23", "هُوَ"], ["35:15:8", "35:15:8", "هُوَ"], ["35:31:6", "35:31:6", "هُوَ"], ["35:32:19", "35:32:19", "هُوَ"], ["35:39:1", "35:39:1", "هُوَ"], ["36:8:6", "36:8:6", "فَهِيَ"], ["36:69:8", "36:69:8", "هُوَ"], ["36:77:9", "36:77:9", "هُوَ"], ["36:78:10", "36:78:10", "وَهِيَ"], ["36:79:7", "36:79:7", "وَهُوَ"], ["36:81:12", "36:81:12", "وَهُوَ"], ["37:19:2", "37:19:2", "هِيَ"], ["37:60:3", "37:60:3", "لَهُوَ"], ["37:106:3", "37:106:3", "لَهُوَ"], ["37:142:3", "37:142:3", "وَهُوَ"], ["37:145:3", "37:145:3", "وَهُوَ"], ["37:163:3", "37:163:3", "هُوَ"], ["38:67:2", "38:67:2", "هُوَ"], ["38:87:2", "38:87:2", "هُوَ"], ["39:3:31", "39:3:31", "هُوَ"], ["39:4:13", "39:4:13", "هُوَ"], ["39:5:21", "39:5:21", "هُوَ"], ["39:6:34", "39:6:34", "هُوَ"], ["39:9:2", "39:9:2", "هُوَ"], ["39:15:17", "39:15:17", "هُوَ"], ["39:22:6", "39:22:6", "فَهُوَ"], ["39:49:17", "39:49:17", "هِيَ"], ["39:53:18", "39:53:18", "هُوَ"], ["39:62:5", "39:62:5", "وَهُوَ"], ["39:70:6", "39:70:6", "وَهُوَ"], ["40:3:12", "40:3:12", "هُوَ"], ["40:9:10", "40:9:10", "هُوَ"], ["40:13:1", "40:13:1", "هُوَ"], ["40:20:13", "40:20:13", "هُوَ"], ["40:28:37", "40:28:37", "هُوَ"], ["40:34:28", "40:34:28", "هُوَ"], ["40:39:9", "40:39:9", "هِيَ"], ["40:40:15", "40:40:15", "وَهُوَ"], ["40:56:21", "40:56:21", "هُوَ"], ["40:62:10", "40:62:10", "هُوَ"], ["40:65:1", "40:65:1", "هُوَ"], ["40:65:6", "40:65:6", "هُوَ"], ["40:67:1", "40:67:1", "هُوَ"], ["40:68:1", "40:68:1", "هُوَ"], ["41:11:5", "41:11:5", "وَهِيَ"], ["41:15:19", "41:15:19", "هُوَ"], ["41:21:13", "41:21:13", "وَهُوَ"], ["41:34:8", "41:34:8", "هِيَ"], ["41:36:9", "41:36:9", "هُوَ"], ["41:44:12", "41:44:12", "هُوَ"], ["41:44:23", "41:44:23", "وَهُوَ"], ["41:52:14", "41:52:14", "هُوَ"], ["42:4:8", "42:4:8", "وَهُوَ"], ["42:5:17", "42:5:17", "هُوَ"], ["42:9:7", "42:9:7", "هُوَ"], ["42:9:9", "42:9:9", "وَهُوَ"], ["42:9:12", "42:9:12", "وَهُوَ"], ["42:11:17", "42:11:17", "وَهُوَ"], ["42:19:7", "42:19:7", "وَهُوَ"], ["42:22:6", "42:22:6", "وَهُوَ"], ["42:22:22", "42:22:22", "هُوَ"], ["42:25:1", "42:25:1", "وَهُوَ"], ["42:28:1", "42:28:1", "وَهُوَ"], ["42:28:11", "42:28:11", "وَهُوَ"], ["42:29:11", "42:29:11", "وَهُوَ"], ["43:17:11", "43:17:11", "وَهُوَ"], ["43:18:5", "43:18:5", "وَهُوَ"], ["43:36:9", "43:36:9", "فَهُوَ"], ["43:48:6", "43:48:6", "هِيَ"], ["43:52:7", "43:52:7", "هُوَ"], ["43:58:5", "43:58:5", "هُوَ"], ["43:59:2", "43:59:2", "هُوَ"], ["43:64:3", "43:64:3", "هُوَ"], ["43:84:1", "43:84:1", "وَهُوَ"], ["43:84:9", "43:84:9", "وَهُوَ"], ["44:6:5", "44:6:5", "هُوَ"], ["44:8:4", "44:8:4", "هُوَ"], ["44:35:2", "44:35:2", "هِيَ"], ["44:42:6", "44:42:6", "هُوَ"], ["44:57:5", "44:57:5", "هُوَ"], ["45:24:3", "45:24:3", "هِيَ"], ["45:30:11", "45:30:11", "هُوَ"], ["45:37:6", "45:37:6", "وَهُوَ"], ["46:8:13", "46:8:13", "هُوَ"], ["46:8:23", "46:8:23", "وَهُوَ"], ["46:24:11", "46:24:11", "هُوَ"], ["47:2:10", "47:2:10", "وَهُوَ"], ["47:13:4", "47:13:4", "هِيَ"], ["47:15:36", "47:15:36", "هُوَ"], ["48:4:1", "48:4:1", "هُوَ"], ["48:24:1", "48:24:1", "وَهُوَ"], ["48:28:1", "48:28:1", "هُوَ"], ["50:37:12", "50:37:12", "وَهُوَ"], ["51:30:6", "51:30:6", "هُوَ"], ["51:40:6", "51:40:6", "وَهُوَ"], ["51:58:3", "51:58:3", "هُوَ"], ["52:28:7", "52:28:7", "هُوَ"], ["53:4:2", "53:4:2", "هُوَ"], ["53:7:1", "53:7:1", "وَهُوَ"], ["53:23:2", "53:23:2", "هِيَ"], ["53:30:7", "53:30:7", "هُوَ"], ["53:30:13", "53:30:13", "وَهُوَ"], ["53:32:12", "53:32:12", "هُوَ"], ["53:32:28", "53:32:28", "هُوَ"], ["53:35:4", "53:35:4", "فَهُوَ"], ["53:43:2", "53:43:2", "هُوَ"], ["53:44:2", "53:44:2", "هُوَ"], ["53:48:2", "53:48:2", "هُوَ"], ["53:49:2", "53:49:2", "هُوَ"], ["54:25:7", "54:25:7", "هُوَ"], ["55:29:8", "55:29:8", "هُوَ"], ["56:95:3", "56:95:3", "لَهُوَ"], ["57:1:7", "57:1:7", "وَهُوَ"], ["57:2:7", "57:2:7", "وَهُوَ"], ["57:3:1", "57:3:1", "هُوَ"], ["57:3:6", "57:3:6", "وَهُوَ"], ["57:4:1", "57:4:1", "هُوَ"], ["57:4:28", "57:4:28", "وَهُوَ"], ["57:6:9", "57:6:9", "وَهُوَ"], ["57:9:1", "57:9:1", "هُوَ"], ["57:12:20", "57:12:20", "هُوَ"], ["57:15:12", "57:15:12", "هِيَ"], ["57:24:10", "57:24:10", "هُوَ"], ["58:7:18", "58:7:18", "هُوَ"], ["58:7:23", "58:7:23", "هُوَ"], ["58:7:32", "58:7:32", "هُوَ"], ["59:1:9", "59:1:9", "وَهُوَ"], ["59:2:1", "59:2:1", "هُوَ"], ["59:22:1", "59:22:1", "هُوَ"], ["59:22:7", "59:22:7", "هُوَ"], ["59:22:11", "59:22:11", "هُوَ"], ["59:23:1", "59:23:1", "هُوَ"], ["59:23:7", "59:23:7", "هُوَ"], ["59:24:1", "59:24:1", "هُوَ"], ["59:24:15", "59:24:15", "وَهُوَ"], ["60:6:17", "60:6:17", "هُوَ"], ["61:1:9", "61:1:9", "وَهُوَ"], ["61:7:8", "61:7:8", "وَهُوَ"], ["61:9:1", "61:9:1", "هُوَ"], ["62:2:1", "62:2:1", "هُوَ"], ["62:3:6", "62:3:6", "وَهُوَ"], ["64:1:13", "64:1:13", "وَهُوَ"], ["64:2:1", "64:2:1", "هُوَ"], ["64:13:5", "64:13:5", "هُوَ"], ["65:3:10", "65:3:10", "فَهُوَ"], ["66:2:9", "66:2:9", "وَهُوَ"], ["66:4:13", "66:4:13", "هُوَ"], ["67:1:5", "67:1:5", "وَهُوَ"], ["67:2:9", "67:2:9", "وَهُوَ"], ["67:4:9", "67:4:9", "وَهُوَ"], ["67:7:7", "67:7:7", "وَهِيَ"], ["67:14:5", "67:14:5", "وَهُوَ"], ["67:15:1", "67:15:1", "هُوَ"], ["67:16:10", "67:16:10", "هِيَ"], ["67:20:4", "67:20:4", "هُوَ"], ["67:23:2", "67:23:2", "هُوَ"], ["67:24:2", "67:24:2", "هُوَ"], ["67:29:2", "67:29:2", "هُوَ"], ["67:29:10", "67:29:10", "هُوَ"], ["68:7:3", "68:7:3", "هُوَ"], ["68:7:9", "68:7:9", "وَهُوَ"], ["68:48:10", "68:48:10", "وَهُوَ"], ["68:49:9", "68:49:9", "وَهُوَ"], ["68:52:2", "68:52:2", "هُوَ"], ["69:16:3", "69:16:3", "فَهِيَ"], ["69:21:1", "69:21:1", "فَهُوَ"], ["69:41:2", "69:41:2", "هُوَ"], ["73:6:4", "73:6:4", "هِيَ"], ["73:9:7", "73:9:7", "هُوَ"], ["73:20:69", "73:20:69", "هُوَ"], ["74:31:52", "74:31:52", "هُوَ"], ["74:31:54", "74:31:54", "هِيَ"], ["74:56:7", "74:56:7", "هُوَ"], ["79:13:2", "79:13:2", "هِيَ"], ["79:39:3", "79:39:3", "هِيَ"], ["79:41:3", "79:41:3", "هِيَ"], ["80:9:1", "80:9:1", "وَهُوَ"], ["81:24:2", "81:24:2", "هُوَ"], ["81:25:2", "81:25:2", "هُوَ"], ["81:27:2", "81:27:2", "هُوَ"], ["85:13:2", "85:13:2", "هُوَ"], ["85:14:1", "85:14:1", "وَهُوَ"], ["85:21:2", "85:21:2", "هُوَ"], ["86:14:2", "86:14:2", "هُوَ"], ["97:5:2", "97:5:2", "هِيَ"], ["101:7:1", "101:7:1", "فَهُوَ"], ["108:3:3", "108:3:3", "هُوَ"], ["112:1:2", "112:1:2", "هُوَ"]]}}', (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b3'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'هاء السكت في «هو» و«هي» ليعقوب'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:29:1', '2:29:1', 'هُوَ'),
  ('2:29:16', '2:29:16', 'وَهُوَ'),
  ('2:37:9', '2:37:9', 'هُوَ'),
  ('2:54:24', '2:54:24', 'هُوَ'),
  ('2:61:26', '2:61:26', 'هُوَ'),
  ('2:61:29', '2:61:29', 'هُوَ'),
  ('2:68:8', '2:68:8', 'هِيَ'),
  ('2:70:8', '2:70:8', 'هِيَ'),
  ('2:74:7', '2:74:7', 'فَهِيَ'),
  ('2:85:19', '2:85:19', 'وَهُوَ'),
  ('2:91:16', '2:91:16', 'وَهُوَ'),
  ('2:96:16', '2:96:16', 'هُوَ'),
  ('2:112:6', '2:112:6', 'وَهُوَ'),
  ('2:120:14', '2:120:14', 'هُوَ'),
  ('2:137:17', '2:137:17', 'وَهُوَ'),
  ('2:139:5', '2:139:5', 'وَهُوَ'),
  ('2:148:3', '2:148:3', 'هُوَ'),
  ('2:163:7', '2:163:7', 'هُوَ'),
  ('2:184:23', '2:184:23', 'فَهُوَ'),
  ('2:189:5', '2:189:5', 'هِيَ'),
  ('2:204:15', '2:204:15', 'وَهُوَ'),
  ('2:216:4', '2:216:4', 'وَهُوَ'),
  ('2:216:11', '2:216:11', 'وَهُوَ'),
  ('2:216:18', '2:216:18', 'وَهُوَ'),
  ('2:217:44', '2:217:44', 'وَهُوَ'),
  ('2:222:5', '2:222:5', 'هُوَ'),
  ('2:249:32', '2:249:32', 'هُوَ'),
  ('2:255:5', '2:255:5', 'هُوَ'),
  ('2:255:48', '2:255:48', 'وَهُوَ'),
  ('2:259:6', '2:259:6', 'وَهِيَ'),
  ('2:271:5', '2:271:5', 'هِيَ'),
  ('2:271:10', '2:271:10', 'فَهُوَ'),
  ('2:282:48', '2:282:48', 'هُوَ'),
  ('3:2:5', '3:2:5', 'هُوَ'),
  ('3:6:1', '3:6:1', 'هُوَ'),
  ('3:6:11', '3:6:11', 'هُوَ'),
  ('3:7:1', '3:7:1', 'هُوَ'),
  ('3:18:7', '3:18:7', 'هُوَ'),
  ('3:18:16', '3:18:16', 'هُوَ'),
  ('3:37:24', '3:37:24', 'هُوَ'),
  ('3:39:3', '3:39:3', 'وَهُوَ'),
  ('3:62:3', '3:62:3', 'لَهُوَ'),
  ('3:62:13', '3:62:13', 'لَهُوَ'),
  ('3:78:11', '3:78:11', 'هُوَ'),
  ('3:78:15', '3:78:15', 'هُوَ'),
  ('3:78:20', '3:78:20', 'هُوَ'),
  ('3:85:9', '3:85:9', 'وَهُوَ'),
  ('3:150:4', '3:150:4', 'وَهُوَ'),
  ('3:165:11', '3:165:11', 'هُوَ'),
  ('3:180:10', '3:180:10', 'هُوَ'),
  ('3:180:14', '3:180:14', 'هُوَ'),
  ('4:87:5', '4:87:5', 'هُوَ'),
  ('4:92:29', '4:92:29', 'وَهُوَ'),
  ('4:108:8', '4:108:8', 'وَهُوَ'),
  ('4:124:9', '4:124:9', 'وَهُوَ'),
  ('4:125:8', '4:125:8', 'وَهُوَ'),
  ('4:142:5', '4:142:5', 'وَهُوَ'),
  ('4:176:19', '4:176:19', 'وَهُوَ'),
  ('5:5:39', '5:5:39', 'وَهُوَ'),
  ('5:8:17', '5:8:17', 'هُوَ'),
  ('5:17:7', '5:17:7', 'هُوَ'),
  ('5:45:20', '5:45:20', 'فَهُوَ'),
  ('5:72:7', '5:72:7', 'هُوَ'),
  ('5:76:14', '5:76:14', 'هُوَ'),
  ('5:120:7', '5:120:7', 'وَهُوَ'),
  ('6:2:1', '6:2:1', 'هُوَ'),
  ('6:3:1', '6:3:1', 'وَهُوَ'),
  ('6:13:7', '6:13:7', 'وَهُوَ'),
  ('6:14:9', '6:14:9', 'وَهُوَ'),
  ('6:17:9', '6:17:9', 'هُوَ'),
  ('6:17:13', '6:17:13', 'فَهُوَ'),
  ('6:18:1', '6:18:1', 'وَهُوَ'),
  ('6:18:5', '6:18:5', 'وَهُوَ'),
  ('6:19:31', '6:19:31', 'هُوَ'),
  ('6:29:3', '6:29:3', 'هِيَ'),
  ('6:57:20', '6:57:20', 'وَهُوَ'),
  ('6:59:7', '6:59:7', 'هُوَ'),
  ('6:60:1', '6:60:1', 'وَهُوَ'),
  ('6:61:1', '6:61:1', 'وَهُوَ'),
  ('6:62:10', '6:62:10', 'وَهُوَ'),
  ('6:65:2', '6:65:2', 'هُوَ'),
  ('6:66:4', '6:66:4', 'وَهُوَ'),
  ('6:71:34', '6:71:34', 'هُوَ'),
  ('6:72:5', '6:72:5', 'وَهُوَ'),
  ('6:73:1', '6:73:1', 'وَهُوَ'),
  ('6:73:22', '6:73:22', 'وَهُوَ'),
  ('6:90:13', '6:90:13', 'هُوَ'),
  ('6:97:1', '6:97:1', 'وَهُوَ'),
  ('6:98:1', '6:98:1', 'وَهُوَ'),
  ('6:99:1', '6:99:1', 'وَهُوَ'),
  ('6:101:15', '6:101:15', 'وَهُوَ'),
  ('6:102:7', '6:102:7', 'هُوَ'),
  ('6:102:12', '6:102:12', 'وَهُوَ'),
  ('6:103:4', '6:103:4', 'وَهُوَ'),
  ('6:103:7', '6:103:7', 'وَهُوَ'),
  ('6:106:10', '6:106:10', 'هُوَ'),
  ('6:114:5', '6:114:5', 'وَهُوَ'),
  ('6:115:9', '6:115:9', 'وَهُوَ'),
  ('6:117:3', '6:117:3', 'هُوَ'),
  ('6:117:9', '6:117:9', 'وَهُوَ'),
  ('6:119:28', '6:119:28', 'هُوَ'),
  ('6:127:6', '6:127:6', 'وَهُوَ'),
  ('6:136:25', '6:136:25', 'فَهُوَ'),
  ('6:141:1', '6:141:1', 'وَهُوَ'),
  ('6:152:7', '6:152:7', 'هِيَ'),
  ('6:164:6', '6:164:6', 'وَهُوَ'),
  ('6:165:1', '6:165:1', 'وَهُوَ'),
  ('7:27:18', '7:27:18', 'هُوَ'),
  ('7:32:13', '7:32:13', 'هِيَ'),
  ('7:57:1', '7:57:1', 'وَهُوَ'),
  ('7:87:17', '7:87:17', 'وَهُوَ'),
  ('7:107:4', '7:107:4', 'هِيَ'),
  ('7:108:4', '7:108:4', 'هِيَ'),
  ('7:117:8', '7:117:8', 'هِيَ'),
  ('7:140:6', '7:140:6', 'وَهُوَ'),
  ('7:155:24', '7:155:24', 'هِيَ'),
  ('7:158:17', '7:158:17', 'هُوَ'),
  ('7:178:4', '7:178:4', 'فَهُوَ'),
  ('7:184:8', '7:184:8', 'هُوَ'),
  ('7:187:15', '7:187:15', 'هُوَ'),
  ('7:189:1', '7:189:1', 'هُوَ'),
  ('7:196:7', '7:196:7', 'وَهُوَ'),
  ('8:19:8', '8:19:8', 'فَهُوَ'),
  ('8:32:7', '8:32:7', 'هُوَ'),
  ('8:61:10', '8:61:10', 'هُوَ'),
  ('8:62:8', '8:62:8', 'هُوَ'),
  ('9:3:18', '9:3:18', 'فَهُوَ'),
  ('9:31:20', '9:31:20', 'هُوَ'),
  ('9:33:1', '9:33:1', 'هُوَ'),
  ('9:40:39', '9:40:39', 'هِيَ'),
  ('9:51:9', '9:51:9', 'هُوَ'),
  ('9:61:6', '9:61:6', 'هُوَ'),
  ('9:68:10', '9:68:10', 'هِيَ'),
  ('9:72:22', '9:72:22', 'هُوَ'),
  ('9:104:5', '9:104:5', 'هُوَ'),
  ('9:104:14', '9:104:14', 'هُوَ'),
  ('9:111:35', '9:111:35', 'هُوَ'),
  ('9:118:29', '9:118:29', 'هُوَ'),
  ('9:129:9', '9:129:9', 'هُوَ'),
  ('9:129:12', '9:129:12', 'وَهُوَ'),
  ('10:5:1', '10:5:1', 'هُوَ'),
  ('10:22:1', '10:22:1', 'هُوَ'),
  ('10:53:3', '10:53:3', 'هُوَ'),
  ('10:56:1', '10:56:1', 'هُوَ'),
  ('10:58:7', '10:58:7', 'هُوَ'),
  ('10:64:13', '10:64:13', 'هُوَ'),
  ('10:65:8', '10:65:8', 'هُوَ'),
  ('10:67:1', '10:67:1', 'هُوَ'),
  ('10:68:6', '10:68:6', 'هُوَ'),
  ('10:107:9', '10:107:9', 'هُوَ'),
  ('10:107:22', '10:107:22', 'وَهُوَ'),
  ('10:109:9', '10:109:9', 'وَهُوَ'),
  ('11:4:4', '11:4:4', 'وَهُوَ'),
  ('11:7:1', '11:7:1', 'وَهُوَ'),
  ('11:14:13', '11:14:13', 'هُوَ'),
  ('11:34:15', '11:34:15', 'هُوَ'),
  ('11:42:1', '11:42:1', 'وَهِيَ'),
  ('11:56:11', '11:56:11', 'هُوَ'),
  ('11:61:14', '11:61:14', 'هُوَ'),
  ('11:66:16', '11:66:16', 'هُوَ'),
  ('11:83:5', '11:83:5', 'هِيَ'),
  ('11:93:14', '11:93:14', 'هُوَ'),
  ('11:102:7', '11:102:7', 'وَهِيَ'),
  ('12:23:3', '12:23:3', 'هُوَ'),
  ('12:26:2', '12:26:2', 'هِيَ'),
  ('12:26:17', '12:26:17', 'وَهُوَ'),
  ('12:27:8', '12:27:8', 'وَهُوَ'),
  ('12:34:8', '12:34:8', 'هُوَ'),
  ('12:64:15', '12:64:15', 'وَهُوَ'),
  ('12:75:7', '12:75:7', 'فَهُوَ'),
  ('12:80:35', '12:80:35', 'وَهُوَ'),
  ('12:83:16', '12:83:16', 'هُوَ'),
  ('12:84:11', '12:84:11', 'فَهُوَ'),
  ('12:92:9', '12:92:9', 'وَهُوَ'),
  ('12:98:7', '12:98:7', 'هُوَ'),
  ('12:100:44', '12:100:44', 'هُوَ'),
  ('12:104:7', '12:104:7', 'هُوَ'),
  ('13:3:1', '13:3:1', 'وَهُوَ'),
  ('13:10:10', '13:10:10', 'هُوَ'),
  ('13:12:1', '13:12:1', 'هُوَ'),
  ('13:13:17', '13:13:17', 'وَهُوَ'),
  ('13:14:20', '13:14:20', 'هُوَ'),
  ('13:16:43', '13:16:43', 'وَهُوَ'),
  ('13:19:10', '13:19:10', 'هُوَ'),
  ('13:30:19', '13:30:19', 'هُوَ'),
  ('13:30:24', '13:30:24', 'هُوَ'),
  ('13:33:2', '13:33:2', 'هُوَ'),
  ('13:41:14', '13:41:14', 'وَهُوَ'),
  ('14:4:17', '14:4:17', 'وَهُوَ'),
  ('14:17:11', '14:17:11', 'هُوَ'),
  ('14:18:20', '14:18:20', 'هُوَ'),
  ('14:52:8', '14:52:8', 'هُوَ'),
  ('15:25:3', '15:25:3', 'هُوَ'),
  ('15:50:3', '15:50:3', 'هُوَ'),
  ('15:86:3', '15:86:3', 'هُوَ'),
  ('16:4:6', '16:4:6', 'هُوَ'),
  ('16:10:1', '16:10:1', 'هُوَ'),
  ('16:14:1', '16:14:1', 'وَهُوَ'),
  ('16:51:8', '16:51:8', 'هُوَ'),
  ('16:58:8', '16:58:8', 'وَهُوَ'),
  ('16:60:10', '16:60:10', 'وَهُوَ'),
  ('16:63:12', '16:63:12', 'فَهُوَ'),
  ('16:75:15', '16:75:15', 'فَهُوَ'),
  ('16:76:11', '16:76:11', 'وَهُوَ'),
  ('16:76:22', '16:76:22', 'هُوَ'),
  ('16:76:26', '16:76:26', 'وَهُوَ'),
  ('16:77:12', '16:77:12', 'هُوَ'),
  ('16:92:17', '16:92:17', 'هِيَ'),
  ('16:95:10', '16:95:10', 'هُوَ'),
  ('16:97:8', '16:97:8', 'وَهُوَ'),
  ('16:125:10', '16:125:10', 'هِيَ'),
  ('16:125:14', '16:125:14', 'هُوَ'),
  ('16:125:20', '16:125:20', 'وَهُوَ'),
  ('16:126:10', '16:126:10', 'لَهُوَ'),
  ('17:1:19', '17:1:19', 'هُوَ'),
  ('17:9:6', '17:9:6', 'هِيَ'),
  ('17:19:7', '17:19:7', 'وَهُوَ'),
  ('17:34:7', '17:34:7', 'هِيَ'),
  ('17:51:20', '17:51:20', 'هُوَ'),
  ('17:53:5', '17:53:5', 'هِيَ'),
  ('17:72:6', '17:72:6', 'فَهُوَ'),
  ('17:82:5', '17:82:5', 'هُوَ'),
  ('17:84:9', '17:84:9', 'هُوَ'),
  ('17:97:4', '17:97:4', 'فَهُوَ'),
  ('18:17:26', '18:17:26', 'فَهُوَ'),
  ('18:34:6', '18:34:6', 'وَهُوَ'),
  ('18:35:3', '18:35:3', 'وَهُوَ'),
  ('18:37:4', '18:37:4', 'وَهُوَ'),
  ('18:38:2', '18:38:2', 'هُوَ'),
  ('18:42:10', '18:42:10', 'وَهِيَ'),
  ('18:44:5', '18:44:5', 'هُوَ'),
  ('19:9:5', '19:9:5', 'هُوَ'),
  ('19:21:5', '19:21:5', 'هُوَ'),
  ('19:75:21', '19:75:21', 'هُوَ'),
  ('20:8:5', '20:8:5', 'هُوَ'),
  ('20:18:2', '20:18:2', 'هِيَ'),
  ('20:20:3', '20:20:3', 'هِيَ'),
  ('20:98:8', '20:98:8', 'هُوَ'),
  ('20:112:5', '20:112:5', 'وَهُوَ'),
  ('21:4:8', '21:4:8', 'وَهُوَ'),
  ('21:5:8', '21:5:8', 'هُوَ'),
  ('21:18:8', '21:18:8', 'هُوَ'),
  ('21:33:1', '21:33:1', 'وَهُوَ'),
  ('21:94:5', '21:94:5', 'وَهُوَ'),
  ('21:97:5', '21:97:5', 'هِيَ'),
  ('22:6:4', '22:6:4', 'هُوَ'),
  ('22:11:23', '22:11:23', 'هُوَ'),
  ('22:12:12', '22:12:12', 'هُوَ'),
  ('22:30:6', '22:30:6', 'فَهُوَ'),
  ('22:45:5', '22:45:5', 'وَهِيَ'),
  ('22:45:7', '22:45:7', 'فَهِيَ'),
  ('22:48:6', '22:48:6', 'وَهِيَ'),
  ('22:58:16', '22:58:16', 'لَهُوَ'),
  ('22:62:4', '22:62:4', 'هُوَ'),
  ('22:62:11', '22:62:11', 'هُوَ'),
  ('22:62:15', '22:62:15', 'هُوَ'),
  ('22:64:10', '22:64:10', 'لَهُوَ'),
  ('22:66:1', '22:66:1', 'وَهُوَ'),
  ('22:78:6', '22:78:6', 'هُوَ'),
  ('22:78:18', '22:78:18', 'هُوَ'),
  ('22:78:39', '22:78:39', 'هُوَ'),
  ('23:25:2', '23:25:2', 'هُوَ'),
  ('23:37:2', '23:37:2', 'هِيَ'),
  ('23:38:2', '23:38:2', 'هُوَ'),
  ('23:72:7', '23:72:7', 'وَهُوَ'),
  ('23:78:1', '23:78:1', 'وَهُوَ'),
  ('23:79:1', '23:79:1', 'وَهُوَ'),
  ('23:80:1', '23:80:1', 'وَهُوَ'),
  ('23:88:7', '23:88:7', 'وَهُوَ'),
  ('23:96:3', '23:96:3', 'هِيَ'),
  ('23:100:9', '23:100:9', 'هُوَ'),
  ('23:116:8', '23:116:8', 'هُوَ'),
  ('24:11:12', '24:11:12', 'هُوَ'),
  ('24:15:13', '24:15:13', 'وَهُوَ'),
  ('24:25:9', '24:25:9', 'هُوَ'),
  ('24:28:16', '24:28:16', 'هُوَ'),
  ('25:5:5', '25:5:5', 'فَهِيَ'),
  ('25:47:1', '25:47:1', 'وَهُوَ'),
  ('25:48:1', '25:48:1', 'وَهُوَ'),
  ('25:53:1', '25:53:1', 'وَهُوَ'),
  ('25:54:1', '25:54:1', 'وَهُوَ'),
  ('25:62:1', '25:62:1', 'وَهُوَ'),
  ('26:9:3', '26:9:3', 'لَهُوَ'),
  ('26:32:4', '26:32:4', 'هِيَ'),
  ('26:33:4', '26:33:4', 'هِيَ'),
  ('26:45:5', '26:45:5', 'هِيَ'),
  ('26:68:3', '26:68:3', 'لَهُوَ'),
  ('26:78:3', '26:78:3', 'فَهُوَ'),
  ('26:79:2', '26:79:2', 'هُوَ'),
  ('26:80:3', '26:80:3', 'فَهُوَ'),
  ('26:104:3', '26:104:3', 'لَهُوَ'),
  ('26:122:3', '26:122:3', 'لَهُوَ'),
  ('26:140:3', '26:140:3', 'لَهُوَ'),
  ('26:159:3', '26:159:3', 'لَهُوَ'),
  ('26:175:3', '26:175:3', 'لَهُوَ'),
  ('26:191:3', '26:191:3', 'لَهُوَ'),
  ('26:220:2', '26:220:2', 'هُوَ'),
  ('27:16:16', '27:16:16', 'لَهُوَ'),
  ('27:26:5', '27:26:5', 'هُوَ'),
  ('27:42:8', '27:42:8', 'هُوَ'),
  ('27:78:6', '27:78:6', 'وَهُوَ'),
  ('27:88:5', '27:88:5', 'وَهِيَ'),
  ('28:16:11', '28:16:11', 'هُوَ'),
  ('28:19:7', '28:19:7', 'هُوَ'),
  ('28:34:3', '28:34:3', 'هُوَ'),
  ('28:39:2', '28:39:2', 'هُوَ'),
  ('28:49:7', '28:49:7', 'هُوَ'),
  ('28:56:11', '28:56:11', 'وَهُوَ'),
  ('28:61:5', '28:61:5', 'فَهُوَ'),
  ('28:61:13', '28:61:13', 'هُوَ'),
  ('28:70:1', '28:70:1', 'وَهُوَ'),
  ('28:70:6', '28:70:6', 'هُوَ'),
  ('28:78:18', '28:78:18', 'هُوَ'),
  ('28:85:16', '28:85:16', 'هُوَ'),
  ('28:88:10', '28:88:10', 'هُوَ'),
  ('29:5:10', '29:5:10', 'وَهُوَ'),
  ('29:26:10', '29:26:10', 'هُوَ'),
  ('29:42:10', '29:42:10', 'وَهُوَ'),
  ('29:46:7', '29:46:7', 'هِيَ'),
  ('29:49:2', '29:49:2', 'هُوَ'),
  ('29:60:10', '29:60:10', 'وَهُوَ'),
  ('29:64:11', '29:64:11', 'لَهِيَ'),
  ('30:5:6', '30:5:6', 'وَهُوَ'),
  ('30:27:1', '30:27:1', 'وَهُوَ'),
  ('30:27:7', '30:27:7', 'وَهُوَ'),
  ('30:27:16', '30:27:16', 'وَهُوَ'),
  ('30:35:5', '30:35:5', 'فَهُوَ'),
  ('30:50:15', '30:50:15', 'وَهُوَ'),
  ('30:54:22', '30:54:22', 'وَهُوَ'),
  ('31:9:6', '31:9:6', 'وَهُوَ'),
  ('31:13:5', '31:13:5', 'وَهُوَ'),
  ('31:22:6', '31:22:6', 'وَهُوَ'),
  ('31:26:8', '31:26:8', 'هُوَ'),
  ('31:30:4', '31:30:4', 'هُوَ'),
  ('31:30:14', '31:30:14', 'هُوَ'),
  ('31:33:14', '31:33:14', 'هُوَ'),
  ('32:3:5', '32:3:5', 'هُوَ'),
  ('32:25:3', '32:25:3', 'هُوَ'),
  ('33:4:26', '33:4:26', 'وَهُوَ'),
  ('33:5:3', '33:5:3', 'هُوَ'),
  ('33:13:20', '33:13:20', 'هِيَ'),
  ('33:43:1', '33:43:1', 'هُوَ'),
  ('34:1:15', '34:1:15', 'وَهُوَ'),
  ('34:2:16', '34:2:16', 'وَهُوَ'),
  ('34:6:10', '34:6:10', 'هُوَ'),
  ('34:21:13', '34:21:13', 'هُوَ'),
  ('34:23:20', '34:23:20', 'وَهُوَ'),
  ('34:26:9', '34:26:9', 'وَهُوَ'),
  ('34:27:9', '34:27:9', 'هُوَ'),
  ('34:39:16', '34:39:16', 'فَهُوَ'),
  ('34:39:18', '34:39:18', 'وَهُوَ'),
  ('34:46:17', '34:46:17', 'هُوَ'),
  ('34:47:6', '34:47:6', 'فَهُوَ'),
  ('34:47:13', '34:47:13', 'وَهُوَ'),
  ('35:2:17', '35:2:17', 'وَهُوَ'),
  ('35:3:19', '35:3:19', 'هُوَ'),
  ('35:10:23', '35:10:23', 'هُوَ'),
  ('35:15:8', '35:15:8', 'هُوَ'),
  ('35:31:6', '35:31:6', 'هُوَ'),
  ('35:32:19', '35:32:19', 'هُوَ'),
  ('35:39:1', '35:39:1', 'هُوَ'),
  ('36:8:6', '36:8:6', 'فَهِيَ'),
  ('36:69:8', '36:69:8', 'هُوَ'),
  ('36:77:9', '36:77:9', 'هُوَ'),
  ('36:78:10', '36:78:10', 'وَهِيَ'),
  ('36:79:7', '36:79:7', 'وَهُوَ'),
  ('36:81:12', '36:81:12', 'وَهُوَ'),
  ('37:19:2', '37:19:2', 'هِيَ'),
  ('37:60:3', '37:60:3', 'لَهُوَ'),
  ('37:106:3', '37:106:3', 'لَهُوَ'),
  ('37:142:3', '37:142:3', 'وَهُوَ'),
  ('37:145:3', '37:145:3', 'وَهُوَ'),
  ('37:163:3', '37:163:3', 'هُوَ'),
  ('38:67:2', '38:67:2', 'هُوَ'),
  ('38:87:2', '38:87:2', 'هُوَ'),
  ('39:3:31', '39:3:31', 'هُوَ'),
  ('39:4:13', '39:4:13', 'هُوَ'),
  ('39:5:21', '39:5:21', 'هُوَ'),
  ('39:6:34', '39:6:34', 'هُوَ'),
  ('39:9:2', '39:9:2', 'هُوَ'),
  ('39:15:17', '39:15:17', 'هُوَ'),
  ('39:22:6', '39:22:6', 'فَهُوَ'),
  ('39:49:17', '39:49:17', 'هِيَ'),
  ('39:53:18', '39:53:18', 'هُوَ'),
  ('39:62:5', '39:62:5', 'وَهُوَ'),
  ('39:70:6', '39:70:6', 'وَهُوَ'),
  ('40:3:12', '40:3:12', 'هُوَ'),
  ('40:9:10', '40:9:10', 'هُوَ'),
  ('40:13:1', '40:13:1', 'هُوَ'),
  ('40:20:13', '40:20:13', 'هُوَ'),
  ('40:28:37', '40:28:37', 'هُوَ'),
  ('40:34:28', '40:34:28', 'هُوَ'),
  ('40:39:9', '40:39:9', 'هِيَ'),
  ('40:40:15', '40:40:15', 'وَهُوَ'),
  ('40:56:21', '40:56:21', 'هُوَ'),
  ('40:62:10', '40:62:10', 'هُوَ'),
  ('40:65:1', '40:65:1', 'هُوَ'),
  ('40:65:6', '40:65:6', 'هُوَ'),
  ('40:67:1', '40:67:1', 'هُوَ'),
  ('40:68:1', '40:68:1', 'هُوَ'),
  ('41:11:5', '41:11:5', 'وَهِيَ'),
  ('41:15:19', '41:15:19', 'هُوَ'),
  ('41:21:13', '41:21:13', 'وَهُوَ'),
  ('41:34:8', '41:34:8', 'هِيَ'),
  ('41:36:9', '41:36:9', 'هُوَ'),
  ('41:44:12', '41:44:12', 'هُوَ'),
  ('41:44:23', '41:44:23', 'وَهُوَ'),
  ('41:52:14', '41:52:14', 'هُوَ'),
  ('42:4:8', '42:4:8', 'وَهُوَ'),
  ('42:5:17', '42:5:17', 'هُوَ'),
  ('42:9:7', '42:9:7', 'هُوَ'),
  ('42:9:9', '42:9:9', 'وَهُوَ'),
  ('42:9:12', '42:9:12', 'وَهُوَ'),
  ('42:11:17', '42:11:17', 'وَهُوَ'),
  ('42:19:7', '42:19:7', 'وَهُوَ'),
  ('42:22:6', '42:22:6', 'وَهُوَ'),
  ('42:22:22', '42:22:22', 'هُوَ'),
  ('42:25:1', '42:25:1', 'وَهُوَ'),
  ('42:28:1', '42:28:1', 'وَهُوَ'),
  ('42:28:11', '42:28:11', 'وَهُوَ'),
  ('42:29:11', '42:29:11', 'وَهُوَ'),
  ('43:17:11', '43:17:11', 'وَهُوَ'),
  ('43:18:5', '43:18:5', 'وَهُوَ'),
  ('43:36:9', '43:36:9', 'فَهُوَ'),
  ('43:48:6', '43:48:6', 'هِيَ'),
  ('43:52:7', '43:52:7', 'هُوَ'),
  ('43:58:5', '43:58:5', 'هُوَ'),
  ('43:59:2', '43:59:2', 'هُوَ'),
  ('43:64:3', '43:64:3', 'هُوَ'),
  ('43:84:1', '43:84:1', 'وَهُوَ'),
  ('43:84:9', '43:84:9', 'وَهُوَ'),
  ('44:6:5', '44:6:5', 'هُوَ'),
  ('44:8:4', '44:8:4', 'هُوَ'),
  ('44:35:2', '44:35:2', 'هِيَ'),
  ('44:42:6', '44:42:6', 'هُوَ'),
  ('44:57:5', '44:57:5', 'هُوَ'),
  ('45:24:3', '45:24:3', 'هِيَ'),
  ('45:30:11', '45:30:11', 'هُوَ'),
  ('45:37:6', '45:37:6', 'وَهُوَ'),
  ('46:8:13', '46:8:13', 'هُوَ'),
  ('46:8:23', '46:8:23', 'وَهُوَ'),
  ('46:24:11', '46:24:11', 'هُوَ'),
  ('47:2:10', '47:2:10', 'وَهُوَ'),
  ('47:13:4', '47:13:4', 'هِيَ'),
  ('47:15:36', '47:15:36', 'هُوَ'),
  ('48:4:1', '48:4:1', 'هُوَ'),
  ('48:24:1', '48:24:1', 'وَهُوَ'),
  ('48:28:1', '48:28:1', 'هُوَ'),
  ('50:37:12', '50:37:12', 'وَهُوَ'),
  ('51:30:6', '51:30:6', 'هُوَ'),
  ('51:40:6', '51:40:6', 'وَهُوَ'),
  ('51:58:3', '51:58:3', 'هُوَ'),
  ('52:28:7', '52:28:7', 'هُوَ'),
  ('53:4:2', '53:4:2', 'هُوَ'),
  ('53:7:1', '53:7:1', 'وَهُوَ'),
  ('53:23:2', '53:23:2', 'هِيَ'),
  ('53:30:7', '53:30:7', 'هُوَ'),
  ('53:30:13', '53:30:13', 'وَهُوَ'),
  ('53:32:12', '53:32:12', 'هُوَ'),
  ('53:32:28', '53:32:28', 'هُوَ'),
  ('53:35:4', '53:35:4', 'فَهُوَ'),
  ('53:43:2', '53:43:2', 'هُوَ'),
  ('53:44:2', '53:44:2', 'هُوَ'),
  ('53:48:2', '53:48:2', 'هُوَ'),
  ('53:49:2', '53:49:2', 'هُوَ'),
  ('54:25:7', '54:25:7', 'هُوَ'),
  ('55:29:8', '55:29:8', 'هُوَ'),
  ('56:95:3', '56:95:3', 'لَهُوَ'),
  ('57:1:7', '57:1:7', 'وَهُوَ'),
  ('57:2:7', '57:2:7', 'وَهُوَ'),
  ('57:3:1', '57:3:1', 'هُوَ'),
  ('57:3:6', '57:3:6', 'وَهُوَ'),
  ('57:4:1', '57:4:1', 'هُوَ'),
  ('57:4:28', '57:4:28', 'وَهُوَ'),
  ('57:6:9', '57:6:9', 'وَهُوَ'),
  ('57:9:1', '57:9:1', 'هُوَ'),
  ('57:12:20', '57:12:20', 'هُوَ'),
  ('57:15:12', '57:15:12', 'هِيَ'),
  ('57:24:10', '57:24:10', 'هُوَ'),
  ('58:7:18', '58:7:18', 'هُوَ'),
  ('58:7:23', '58:7:23', 'هُوَ'),
  ('58:7:32', '58:7:32', 'هُوَ'),
  ('59:1:9', '59:1:9', 'وَهُوَ'),
  ('59:2:1', '59:2:1', 'هُوَ'),
  ('59:22:1', '59:22:1', 'هُوَ'),
  ('59:22:7', '59:22:7', 'هُوَ'),
  ('59:22:11', '59:22:11', 'هُوَ'),
  ('59:23:1', '59:23:1', 'هُوَ'),
  ('59:23:7', '59:23:7', 'هُوَ'),
  ('59:24:1', '59:24:1', 'هُوَ'),
  ('59:24:15', '59:24:15', 'وَهُوَ'),
  ('60:6:17', '60:6:17', 'هُوَ'),
  ('61:1:9', '61:1:9', 'وَهُوَ'),
  ('61:7:8', '61:7:8', 'وَهُوَ'),
  ('61:9:1', '61:9:1', 'هُوَ'),
  ('62:2:1', '62:2:1', 'هُوَ'),
  ('62:3:6', '62:3:6', 'وَهُوَ'),
  ('64:1:13', '64:1:13', 'وَهُوَ'),
  ('64:2:1', '64:2:1', 'هُوَ'),
  ('64:13:5', '64:13:5', 'هُوَ');
INSERT INTO occ (k1, k2, t) VALUES
  ('65:3:10', '65:3:10', 'فَهُوَ'),
  ('66:2:9', '66:2:9', 'وَهُوَ'),
  ('66:4:13', '66:4:13', 'هُوَ'),
  ('67:1:5', '67:1:5', 'وَهُوَ'),
  ('67:2:9', '67:2:9', 'وَهُوَ'),
  ('67:4:9', '67:4:9', 'وَهُوَ'),
  ('67:7:7', '67:7:7', 'وَهِيَ'),
  ('67:14:5', '67:14:5', 'وَهُوَ'),
  ('67:15:1', '67:15:1', 'هُوَ'),
  ('67:16:10', '67:16:10', 'هِيَ'),
  ('67:20:4', '67:20:4', 'هُوَ'),
  ('67:23:2', '67:23:2', 'هُوَ'),
  ('67:24:2', '67:24:2', 'هُوَ'),
  ('67:29:2', '67:29:2', 'هُوَ'),
  ('67:29:10', '67:29:10', 'هُوَ'),
  ('68:7:3', '68:7:3', 'هُوَ'),
  ('68:7:9', '68:7:9', 'وَهُوَ'),
  ('68:48:10', '68:48:10', 'وَهُوَ'),
  ('68:49:9', '68:49:9', 'وَهُوَ'),
  ('68:52:2', '68:52:2', 'هُوَ'),
  ('69:16:3', '69:16:3', 'فَهِيَ'),
  ('69:21:1', '69:21:1', 'فَهُوَ'),
  ('69:41:2', '69:41:2', 'هُوَ'),
  ('73:6:4', '73:6:4', 'هِيَ'),
  ('73:9:7', '73:9:7', 'هُوَ'),
  ('73:20:69', '73:20:69', 'هُوَ'),
  ('74:31:52', '74:31:52', 'هُوَ'),
  ('74:31:54', '74:31:54', 'هِيَ'),
  ('74:56:7', '74:56:7', 'هُوَ'),
  ('79:13:2', '79:13:2', 'هِيَ'),
  ('79:39:3', '79:39:3', 'هِيَ'),
  ('79:41:3', '79:41:3', 'هِيَ'),
  ('80:9:1', '80:9:1', 'وَهُوَ'),
  ('81:24:2', '81:24:2', 'هُوَ'),
  ('81:25:2', '81:25:2', 'هُوَ'),
  ('81:27:2', '81:27:2', 'هُوَ'),
  ('85:13:2', '85:13:2', 'هُوَ'),
  ('85:14:1', '85:14:1', 'وَهُوَ'),
  ('85:21:2', '85:21:2', 'هُوَ'),
  ('86:14:2', '86:14:2', 'هُوَ'),
  ('97:5:2', '97:5:2', 'هِيَ'),
  ('101:7:1', '101:7:1', 'فَهُوَ'),
  ('108:3:3', '108:3:3', 'هُوَ'),
  ('112:1:2', '112:1:2', 'هُوَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف بغير هاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b3'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b3'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b3'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b3'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b3'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b3'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b3'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف بغير هاء'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 47) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 361);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('2:29:1', 'هُوَهۡ'), ('2:29:16', 'وَهُوَهۡ'), ('2:37:9', 'هُوَهۡ'), ('2:54:24', 'هُوَهۡ'), ('2:61:26', 'هُوَهۡ'), ('2:61:29', 'هُوَهۡ'), ('2:68:8', 'هِيَهۡ'), ('2:70:8', 'هِيَهۡ'), ('2:74:7', 'فَهِيَهۡ'), ('2:85:19', 'وَهُوَهۡ'), ('2:91:16', 'وَهُوَهۡ'), ('2:96:16', 'هُوَهۡ'), ('2:112:6', 'وَهُوَهۡ'), ('2:120:14', 'هُوَهۡ'), ('2:137:17', 'وَهُوَهۡ'), ('2:139:5', 'وَهُوَهۡ'), ('2:148:3', 'هُوَهۡ'), ('2:163:7', 'هُوَهۡ'), ('2:184:23', 'فَهُوَهۡ'), ('2:189:5', 'هِيَهۡ'), ('2:204:15', 'وَهُوَهۡ'), ('2:216:4', 'وَهُوَهۡ'), ('2:216:11', 'وَهُوَهۡ'), ('2:216:18', 'وَهُوَهۡ'), ('2:217:44', 'وَهُوَهۡ'), ('2:222:5', 'هُوَهۡ'), ('2:249:32', 'هُوَهۡ'), ('2:255:5', 'هُوَهۡ'), ('2:255:48', 'وَهُوَهۡ'), ('2:259:6', 'وَهِيَهۡ'), ('2:271:5', 'هِيَهۡ'), ('2:271:10', 'فَهُوَهۡ'), ('2:282:48', 'هُوَهۡ'), ('3:2:5', 'هُوَهۡ'), ('3:6:1', 'هُوَهۡ'), ('3:6:11', 'هُوَهۡ'), ('3:7:1', 'هُوَهۡ'), ('3:18:7', 'هُوَهۡ'), ('3:18:16', 'هُوَهۡ'), ('3:37:24', 'هُوَهۡ'), ('3:39:3', 'وَهُوَهۡ'), ('3:62:3', 'لَهُوَهۡ'), ('3:62:13', 'لَهُوَهۡ'), ('3:78:11', 'هُوَهۡ'), ('3:78:15', 'هُوَهۡ'), ('3:78:20', 'هُوَهۡ'), ('3:85:9', 'وَهُوَهۡ'), ('3:150:4', 'وَهُوَهۡ'), ('3:165:11', 'هُوَهۡ'), ('3:180:10', 'هُوَهۡ'), ('3:180:14', 'هُوَهۡ'), ('4:87:5', 'هُوَهۡ'), ('4:92:29', 'وَهُوَهۡ'), ('4:108:8', 'وَهُوَهۡ'), ('4:124:9', 'وَهُوَهۡ'), ('4:125:8', 'وَهُوَهۡ'), ('4:142:5', 'وَهُوَهۡ'), ('4:176:19', 'وَهُوَهۡ'), ('5:5:39', 'وَهُوَهۡ'), ('5:8:17', 'هُوَهۡ'), ('5:17:7', 'هُوَهۡ'), ('5:45:20', 'فَهُوَهۡ'), ('5:72:7', 'هُوَهۡ'), ('5:76:14', 'هُوَهۡ'), ('5:120:7', 'وَهُوَهۡ'), ('6:2:1', 'هُوَهۡ'), ('6:3:1', 'وَهُوَهۡ'), ('6:13:7', 'وَهُوَهۡ'), ('6:14:9', 'وَهُوَهۡ'), ('6:17:9', 'هُوَهۡ'), ('6:17:13', 'فَهُوَهۡ'), ('6:18:1', 'وَهُوَهۡ'), ('6:18:5', 'وَهُوَهۡ'), ('6:19:31', 'هُوَهۡ'), ('6:29:3', 'هِيَهۡ'), ('6:57:20', 'وَهُوَهۡ'), ('6:59:7', 'هُوَهۡ'), ('6:60:1', 'وَهُوَهۡ'), ('6:61:1', 'وَهُوَهۡ'), ('6:62:10', 'وَهُوَهۡ'), ('6:65:2', 'هُوَهۡ'), ('6:66:4', 'وَهُوَهۡ'), ('6:71:34', 'هُوَهۡ'), ('6:72:5', 'وَهُوَهۡ'), ('6:73:1', 'وَهُوَهۡ'), ('6:73:22', 'وَهُوَهۡ'), ('6:90:13', 'هُوَهۡ'), ('6:97:1', 'وَهُوَهۡ'), ('6:98:1', 'وَهُوَهۡ'), ('6:99:1', 'وَهُوَهۡ'), ('6:101:15', 'وَهُوَهۡ'), ('6:102:7', 'هُوَهۡ'), ('6:102:12', 'وَهُوَهۡ'), ('6:103:4', 'وَهُوَهۡ'), ('6:103:7', 'وَهُوَهۡ'), ('6:106:10', 'هُوَهۡ'), ('6:114:5', 'وَهُوَهۡ'), ('6:115:9', 'وَهُوَهۡ'), ('6:117:3', 'هُوَهۡ'), ('6:117:9', 'وَهُوَهۡ'), ('6:119:28', 'هُوَهۡ'), ('6:127:6', 'وَهُوَهۡ'), ('6:136:25', 'فَهُوَهۡ'), ('6:141:1', 'وَهُوَهۡ'), ('6:152:7', 'هِيَهۡ'), ('6:164:6', 'وَهُوَهۡ'), ('6:165:1', 'وَهُوَهۡ'), ('7:27:18', 'هُوَهۡ'), ('7:32:13', 'هِيَهۡ'), ('7:57:1', 'وَهُوَهۡ'), ('7:87:17', 'وَهُوَهۡ'), ('7:107:4', 'هِيَهۡ'), ('7:108:4', 'هِيَهۡ'), ('7:117:8', 'هِيَهۡ'), ('7:140:6', 'وَهُوَهۡ'), ('7:155:24', 'هِيَهۡ'), ('7:158:17', 'هُوَهۡ'), ('7:178:4', 'فَهُوَهۡ'), ('7:184:8', 'هُوَهۡ'), ('7:187:15', 'هُوَهۡ'), ('7:189:1', 'هُوَهۡ'), ('7:196:7', 'وَهُوَهۡ'), ('8:19:8', 'فَهُوَهۡ'), ('8:32:7', 'هُوَهۡ'), ('8:61:10', 'هُوَهۡ'), ('8:62:8', 'هُوَهۡ'), ('9:3:18', 'فَهُوَهۡ'), ('9:31:20', 'هُوَهۡ'), ('9:33:1', 'هُوَهۡ'), ('9:40:39', 'هِيَهۡ'), ('9:51:9', 'هُوَهۡ'), ('9:61:6', 'هُوَهۡ'), ('9:68:10', 'هِيَهۡ'), ('9:72:22', 'هُوَهۡ'), ('9:104:5', 'هُوَهۡ'), ('9:104:14', 'هُوَهۡ'), ('9:111:35', 'هُوَهۡ'), ('9:118:29', 'هُوَهۡ'), ('9:129:9', 'هُوَهۡ'), ('9:129:12', 'وَهُوَهۡ'), ('10:5:1', 'هُوَهۡ'), ('10:22:1', 'هُوَهۡ'), ('10:53:3', 'هُوَهۡ'), ('10:56:1', 'هُوَهۡ'), ('10:58:7', 'هُوَهۡ'), ('10:64:13', 'هُوَهۡ'), ('10:65:8', 'هُوَهۡ'), ('10:67:1', 'هُوَهۡ'), ('10:68:6', 'هُوَهۡ'), ('10:107:9', 'هُوَهۡ'), ('10:107:22', 'وَهُوَهۡ'), ('10:109:9', 'وَهُوَهۡ'), ('11:4:4', 'وَهُوَهۡ'), ('11:7:1', 'وَهُوَهۡ'), ('11:14:13', 'هُوَهۡ'), ('11:34:15', 'هُوَهۡ'), ('11:42:1', 'وَهِيَهۡ'), ('11:56:11', 'هُوَهۡ'), ('11:61:14', 'هُوَهۡ'), ('11:66:16', 'هُوَهۡ'), ('11:83:5', 'هِيَهۡ'), ('11:93:14', 'هُوَهۡ'), ('11:102:7', 'وَهِيَهۡ'), ('12:23:3', 'هُوَهۡ'), ('12:26:2', 'هِيَهۡ'), ('12:26:17', 'وَهُوَهۡ'), ('12:27:8', 'وَهُوَهۡ'), ('12:34:8', 'هُوَهۡ'), ('12:64:15', 'وَهُوَهۡ'), ('12:75:7', 'فَهُوَهۡ'), ('12:80:35', 'وَهُوَهۡ'), ('12:83:16', 'هُوَهۡ'), ('12:84:11', 'فَهُوَهۡ'), ('12:92:9', 'وَهُوَهۡ'), ('12:98:7', 'هُوَهۡ'), ('12:100:44', 'هُوَهۡ'), ('12:104:7', 'هُوَهۡ'), ('13:3:1', 'وَهُوَهۡ'), ('13:10:10', 'هُوَهۡ'), ('13:12:1', 'هُوَهۡ'), ('13:13:17', 'وَهُوَهۡ'), ('13:14:20', 'هُوَهۡ'), ('13:16:43', 'وَهُوَهۡ'), ('13:19:10', 'هُوَهۡ'), ('13:30:19', 'هُوَهۡ'), ('13:30:24', 'هُوَهۡ'), ('13:33:2', 'هُوَهۡ'), ('13:41:14', 'وَهُوَهۡ'), ('14:4:17', 'وَهُوَهۡ'), ('14:17:11', 'هُوَهۡ'), ('14:18:20', 'هُوَهۡ'), ('14:52:8', 'هُوَهۡ'), ('15:25:3', 'هُوَهۡ'), ('15:50:3', 'هُوَهۡ'), ('15:86:3', 'هُوَهۡ'), ('16:4:6', 'هُوَهۡ'), ('16:10:1', 'هُوَهۡ'), ('16:14:1', 'وَهُوَهۡ'), ('16:51:8', 'هُوَهۡ'), ('16:58:8', 'وَهُوَهۡ'), ('16:60:10', 'وَهُوَهۡ'), ('16:63:12', 'فَهُوَهۡ'), ('16:75:15', 'فَهُوَهۡ'), ('16:76:11', 'وَهُوَهۡ'), ('16:76:22', 'هُوَهۡ'), ('16:76:26', 'وَهُوَهۡ'), ('16:77:12', 'هُوَهۡ'), ('16:92:17', 'هِيَهۡ'), ('16:95:10', 'هُوَهۡ'), ('16:97:8', 'وَهُوَهۡ'), ('16:125:10', 'هِيَهۡ'), ('16:125:14', 'هُوَهۡ'), ('16:125:20', 'وَهُوَهۡ'), ('16:126:10', 'لَهُوَهۡ'), ('17:1:19', 'هُوَهۡ'), ('17:9:6', 'هِيَهۡ'), ('17:19:7', 'وَهُوَهۡ'), ('17:34:7', 'هِيَهۡ'), ('17:51:20', 'هُوَهۡ'), ('17:53:5', 'هِيَهۡ'), ('17:72:6', 'فَهُوَهۡ'), ('17:82:5', 'هُوَهۡ'), ('17:84:9', 'هُوَهۡ'), ('17:97:4', 'فَهُوَهۡ'), ('18:17:26', 'فَهُوَهۡ'), ('18:34:6', 'وَهُوَهۡ'), ('18:35:3', 'وَهُوَهۡ'), ('18:37:4', 'وَهُوَهۡ'), ('18:38:2', 'هُوَهۡ'), ('18:42:10', 'وَهِيَهۡ'), ('18:44:5', 'هُوَهۡ'), ('19:9:5', 'هُوَهۡ'), ('19:21:5', 'هُوَهۡ'), ('19:75:21', 'هُوَهۡ'), ('20:8:5', 'هُوَهۡ'), ('20:18:2', 'هِيَهۡ'), ('20:20:3', 'هِيَهۡ'), ('20:98:8', 'هُوَهۡ'), ('20:112:5', 'وَهُوَهۡ'), ('21:4:8', 'وَهُوَهۡ'), ('21:5:8', 'هُوَهۡ'), ('21:18:8', 'هُوَهۡ'), ('21:33:1', 'وَهُوَهۡ'), ('21:94:5', 'وَهُوَهۡ'), ('21:97:5', 'هِيَهۡ'), ('22:6:4', 'هُوَهۡ'), ('22:11:23', 'هُوَهۡ'), ('22:12:12', 'هُوَهۡ'), ('22:30:6', 'فَهُوَهۡ'), ('22:45:5', 'وَهِيَهۡ'), ('22:45:7', 'فَهِيَهۡ'), ('22:48:6', 'وَهِيَهۡ'), ('22:58:16', 'لَهُوَهۡ'), ('22:62:4', 'هُوَهۡ'), ('22:62:11', 'هُوَهۡ'), ('22:62:15', 'هُوَهۡ'), ('22:64:10', 'لَهُوَهۡ'), ('22:66:1', 'وَهُوَهۡ'), ('22:78:6', 'هُوَهۡ'), ('22:78:18', 'هُوَهۡ'), ('22:78:39', 'هُوَهۡ'), ('23:25:2', 'هُوَهۡ'), ('23:37:2', 'هِيَهۡ'), ('23:38:2', 'هُوَهۡ'), ('23:72:7', 'وَهُوَهۡ'), ('23:78:1', 'وَهُوَهۡ'), ('23:79:1', 'وَهُوَهۡ'), ('23:80:1', 'وَهُوَهۡ'), ('23:88:7', 'وَهُوَهۡ'), ('23:96:3', 'هِيَهۡ'), ('23:100:9', 'هُوَهۡ'), ('23:116:8', 'هُوَهۡ'), ('24:11:12', 'هُوَهۡ'), ('24:15:13', 'وَهُوَهۡ'), ('24:25:9', 'هُوَهۡ'), ('24:28:16', 'هُوَهۡ'), ('25:5:5', 'فَهِيَهۡ'), ('25:47:1', 'وَهُوَهۡ'), ('25:48:1', 'وَهُوَهۡ'), ('25:53:1', 'وَهُوَهۡ'), ('25:54:1', 'وَهُوَهۡ'), ('25:62:1', 'وَهُوَهۡ'), ('26:9:3', 'لَهُوَهۡ'), ('26:32:4', 'هِيَهۡ'), ('26:33:4', 'هِيَهۡ'), ('26:45:5', 'هِيَهۡ'), ('26:68:3', 'لَهُوَهۡ'), ('26:78:3', 'فَهُوَهۡ'), ('26:79:2', 'هُوَهۡ'), ('26:80:3', 'فَهُوَهۡ'), ('26:104:3', 'لَهُوَهۡ'), ('26:122:3', 'لَهُوَهۡ'), ('26:140:3', 'لَهُوَهۡ'), ('26:159:3', 'لَهُوَهۡ'), ('26:175:3', 'لَهُوَهۡ'), ('26:191:3', 'لَهُوَهۡ'), ('26:220:2', 'هُوَهۡ'), ('27:16:16', 'لَهُوَهۡ'), ('27:26:5', 'هُوَهۡ'), ('27:42:8', 'هُوَهۡ'), ('27:78:6', 'وَهُوَهۡ'), ('27:88:5', 'وَهِيَهۡ'), ('28:16:11', 'هُوَهۡ'), ('28:19:7', 'هُوَهۡ'), ('28:34:3', 'هُوَهۡ'), ('28:39:2', 'هُوَهۡ'), ('28:49:7', 'هُوَهۡ'), ('28:56:11', 'وَهُوَهۡ'), ('28:61:5', 'فَهُوَهۡ'), ('28:61:13', 'هُوَهۡ'), ('28:70:1', 'وَهُوَهۡ'), ('28:70:6', 'هُوَهۡ'), ('28:78:18', 'هُوَهۡ'), ('28:85:16', 'هُوَهۡ'), ('28:88:10', 'هُوَهۡ'), ('29:5:10', 'وَهُوَهۡ'), ('29:26:10', 'هُوَهۡ'), ('29:42:10', 'وَهُوَهۡ'), ('29:46:7', 'هِيَهۡ'), ('29:49:2', 'هُوَهۡ'), ('29:60:10', 'وَهُوَهۡ'), ('29:64:11', 'لَهِيَهۡ'), ('30:5:6', 'وَهُوَهۡ'), ('30:27:1', 'وَهُوَهۡ'), ('30:27:7', 'وَهُوَهۡ'), ('30:27:16', 'وَهُوَهۡ'), ('30:35:5', 'فَهُوَهۡ'), ('30:50:15', 'وَهُوَهۡ'), ('30:54:22', 'وَهُوَهۡ'), ('31:9:6', 'وَهُوَهۡ'), ('31:13:5', 'وَهُوَهۡ'), ('31:22:6', 'وَهُوَهۡ'), ('31:26:8', 'هُوَهۡ'), ('31:30:4', 'هُوَهۡ'), ('31:30:14', 'هُوَهۡ'), ('31:33:14', 'هُوَهۡ'), ('32:3:5', 'هُوَهۡ'), ('32:25:3', 'هُوَهۡ'), ('33:4:26', 'وَهُوَهۡ'), ('33:5:3', 'هُوَهۡ'), ('33:13:20', 'هِيَهۡ'), ('33:43:1', 'هُوَهۡ'), ('34:1:15', 'وَهُوَهۡ'), ('34:2:16', 'وَهُوَهۡ'), ('34:6:10', 'هُوَهۡ'), ('34:21:13', 'هُوَهۡ'), ('34:23:20', 'وَهُوَهۡ'), ('34:26:9', 'وَهُوَهۡ'), ('34:27:9', 'هُوَهۡ'), ('34:39:16', 'فَهُوَهۡ'), ('34:39:18', 'وَهُوَهۡ'), ('34:46:17', 'هُوَهۡ'), ('34:47:6', 'فَهُوَهۡ'), ('34:47:13', 'وَهُوَهۡ'), ('35:2:17', 'وَهُوَهۡ'), ('35:3:19', 'هُوَهۡ'), ('35:10:23', 'هُوَهۡ'), ('35:15:8', 'هُوَهۡ'), ('35:31:6', 'هُوَهۡ'), ('35:32:19', 'هُوَهۡ'), ('35:39:1', 'هُوَهۡ'), ('36:8:6', 'فَهِيَهۡ'), ('36:69:8', 'هُوَهۡ'), ('36:77:9', 'هُوَهۡ'), ('36:78:10', 'وَهِيَهۡ'), ('36:79:7', 'وَهُوَهۡ'), ('36:81:12', 'وَهُوَهۡ'), ('37:19:2', 'هِيَهۡ'), ('37:60:3', 'لَهُوَهۡ'), ('37:106:3', 'لَهُوَهۡ'), ('37:142:3', 'وَهُوَهۡ'), ('37:145:3', 'وَهُوَهۡ'), ('37:163:3', 'هُوَهۡ'), ('38:67:2', 'هُوَهۡ'), ('38:87:2', 'هُوَهۡ'), ('39:3:31', 'هُوَهۡ'), ('39:4:13', 'هُوَهۡ'), ('39:5:21', 'هُوَهۡ'), ('39:6:34', 'هُوَهۡ'), ('39:9:2', 'هُوَهۡ'), ('39:15:17', 'هُوَهۡ'), ('39:22:6', 'فَهُوَهۡ'), ('39:49:17', 'هِيَهۡ'), ('39:53:18', 'هُوَهۡ'), ('39:62:5', 'وَهُوَهۡ'), ('39:70:6', 'وَهُوَهۡ'), ('40:3:12', 'هُوَهۡ'), ('40:9:10', 'هُوَهۡ'), ('40:13:1', 'هُوَهۡ'), ('40:20:13', 'هُوَهۡ'), ('40:28:37', 'هُوَهۡ'), ('40:34:28', 'هُوَهۡ'), ('40:39:9', 'هِيَهۡ'), ('40:40:15', 'وَهُوَهۡ'), ('40:56:21', 'هُوَهۡ'), ('40:62:10', 'هُوَهۡ'), ('40:65:1', 'هُوَهۡ'), ('40:65:6', 'هُوَهۡ'), ('40:67:1', 'هُوَهۡ'), ('40:68:1', 'هُوَهۡ'), ('41:11:5', 'وَهِيَهۡ'), ('41:15:19', 'هُوَهۡ'), ('41:21:13', 'وَهُوَهۡ'), ('41:34:8', 'هِيَهۡ'), ('41:36:9', 'هُوَهۡ'), ('41:44:12', 'هُوَهۡ'), ('41:44:23', 'وَهُوَهۡ'), ('41:52:14', 'هُوَهۡ'), ('42:4:8', 'وَهُوَهۡ'), ('42:5:17', 'هُوَهۡ'), ('42:9:7', 'هُوَهۡ'), ('42:9:9', 'وَهُوَهۡ'), ('42:9:12', 'وَهُوَهۡ'), ('42:11:17', 'وَهُوَهۡ'), ('42:19:7', 'وَهُوَهۡ'), ('42:22:6', 'وَهُوَهۡ'), ('42:22:22', 'هُوَهۡ'), ('42:25:1', 'وَهُوَهۡ'), ('42:28:1', 'وَهُوَهۡ'), ('42:28:11', 'وَهُوَهۡ'), ('42:29:11', 'وَهُوَهۡ'), ('43:17:11', 'وَهُوَهۡ'), ('43:18:5', 'وَهُوَهۡ'), ('43:36:9', 'فَهُوَهۡ'), ('43:48:6', 'هِيَهۡ'), ('43:52:7', 'هُوَهۡ'), ('43:58:5', 'هُوَهۡ'), ('43:59:2', 'هُوَهۡ'), ('43:64:3', 'هُوَهۡ'), ('43:84:1', 'وَهُوَهۡ'), ('43:84:9', 'وَهُوَهۡ'), ('44:6:5', 'هُوَهۡ'), ('44:8:4', 'هُوَهۡ'), ('44:35:2', 'هِيَهۡ'), ('44:42:6', 'هُوَهۡ'), ('44:57:5', 'هُوَهۡ'), ('45:24:3', 'هِيَهۡ'), ('45:30:11', 'هُوَهۡ'), ('45:37:6', 'وَهُوَهۡ'), ('46:8:13', 'هُوَهۡ'), ('46:8:23', 'وَهُوَهۡ'), ('46:24:11', 'هُوَهۡ'), ('47:2:10', 'وَهُوَهۡ'), ('47:13:4', 'هِيَهۡ'), ('47:15:36', 'هُوَهۡ'), ('48:4:1', 'هُوَهۡ'), ('48:24:1', 'وَهُوَهۡ'), ('48:28:1', 'هُوَهۡ'), ('50:37:12', 'وَهُوَهۡ'), ('51:30:6', 'هُوَهۡ'), ('51:40:6', 'وَهُوَهۡ'), ('51:58:3', 'هُوَهۡ'), ('52:28:7', 'هُوَهۡ'), ('53:4:2', 'هُوَهۡ'), ('53:7:1', 'وَهُوَهۡ'), ('53:23:2', 'هِيَهۡ'), ('53:30:7', 'هُوَهۡ'), ('53:30:13', 'وَهُوَهۡ'), ('53:32:12', 'هُوَهۡ'), ('53:32:28', 'هُوَهۡ'), ('53:35:4', 'فَهُوَهۡ'), ('53:43:2', 'هُوَهۡ'), ('53:44:2', 'هُوَهۡ'), ('53:48:2', 'هُوَهۡ'), ('53:49:2', 'هُوَهۡ'), ('54:25:7', 'هُوَهۡ'), ('55:29:8', 'هُوَهۡ'), ('56:95:3', 'لَهُوَهۡ'), ('57:1:7', 'وَهُوَهۡ'), ('57:2:7', 'وَهُوَهۡ'), ('57:3:1', 'هُوَهۡ'), ('57:3:6', 'وَهُوَهۡ'), ('57:4:1', 'هُوَهۡ'), ('57:4:28', 'وَهُوَهۡ'), ('57:6:9', 'وَهُوَهۡ'), ('57:9:1', 'هُوَهۡ'), ('57:12:20', 'هُوَهۡ'), ('57:15:12', 'هِيَهۡ'), ('57:24:10', 'هُوَهۡ'), ('58:7:18', 'هُوَهۡ'), ('58:7:23', 'هُوَهۡ'), ('58:7:32', 'هُوَهۡ'), ('59:1:9', 'وَهُوَهۡ'), ('59:2:1', 'هُوَهۡ'), ('59:22:1', 'هُوَهۡ'), ('59:22:7', 'هُوَهۡ'), ('59:22:11', 'هُوَهۡ'), ('59:23:1', 'هُوَهۡ'), ('59:23:7', 'هُوَهۡ'), ('59:24:1', 'هُوَهۡ'), ('59:24:15', 'وَهُوَهۡ'), ('60:6:17', 'هُوَهۡ'), ('61:1:9', 'وَهُوَهۡ'), ('61:7:8', 'وَهُوَهۡ'), ('61:9:1', 'هُوَهۡ'), ('62:2:1', 'هُوَهۡ'), ('62:3:6', 'وَهُوَهۡ'), ('64:1:13', 'وَهُوَهۡ'), ('64:2:1', 'هُوَهۡ'), ('64:13:5', 'هُوَهۡ'), ('65:3:10', 'فَهُوَهۡ'), ('66:2:9', 'وَهُوَهۡ'), ('66:4:13', 'هُوَهۡ'), ('67:1:5', 'وَهُوَهۡ'), ('67:2:9', 'وَهُوَهۡ'), ('67:4:9', 'وَهُوَهۡ'), ('67:7:7', 'وَهِيَهۡ'), ('67:14:5', 'وَهُوَهۡ'), ('67:15:1', 'هُوَهۡ'), ('67:16:10', 'هِيَهۡ'), ('67:20:4', 'هُوَهۡ'), ('67:23:2', 'هُوَهۡ'), ('67:24:2', 'هُوَهۡ'), ('67:29:2', 'هُوَهۡ'), ('67:29:10', 'هُوَهۡ'), ('68:7:3', 'هُوَهۡ'), ('68:7:9', 'وَهُوَهۡ'), ('68:48:10', 'وَهُوَهۡ'), ('68:49:9', 'وَهُوَهۡ'), ('68:52:2', 'هُوَهۡ'), ('69:16:3', 'فَهِيَهۡ'), ('69:21:1', 'فَهُوَهۡ'), ('69:41:2', 'هُوَهۡ'), ('73:6:4', 'هِيَهۡ'), ('73:9:7', 'هُوَهۡ'), ('73:20:69', 'هُوَهۡ'), ('74:31:52', 'هُوَهۡ'), ('74:31:54', 'هِيَهۡ'), ('74:56:7', 'هُوَهۡ'), ('79:13:2', 'هِيَهۡ'), ('79:39:3', 'هِيَهۡ'), ('79:41:3', 'هِيَهۡ'), ('80:9:1', 'وَهُوَهۡ'), ('81:24:2', 'هُوَهۡ'), ('81:25:2', 'هُوَهۡ'), ('81:27:2', 'هُوَهۡ'), ('85:13:2', 'هُوَهۡ'), ('85:14:1', 'وَهُوَهۡ'), ('85:21:2', 'هُوَهۡ'), ('86:14:2', 'هُوَهۡ'), ('97:5:2', 'هِيَهۡ'), ('101:7:1', 'فَهُوَهۡ'), ('108:3:3', 'هُوَهۡ'), ('112:1:2', 'هُوَهۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف بهاء السكت' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b3'), NULL::text, '36'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 47) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 361);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'هاء السكت في «هو» و«هي» ليعقوب'), sid FROM occ;

-- هاء السكت في الندبة و«ثَمَّ» لرويس: 9 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), 'هاء السكت في الندبة و«ثَمَّ» لرويس', 'وقف رويس بهاء السكت على «يا أسفى، يا ويلتى، يا حسرتى» مع إشباع مد الألف، وعلى «ثَمَّ» الظرفية، والباقون بغير هاء.', '{"fn": "fixed", "args": {"occ": [["5:31:13", "5:31:13", "يَٰوَيۡلَتَىٰٓ"], ["11:72:2", "11:72:2", "يَٰوَيۡلَتَىٰٓ"], ["12:84:4", "12:84:4", "يَٰٓأَسَفَىٰ"], ["25:28:1", "25:28:1", "يَٰوَيۡلَتَىٰ"], ["39:56:4", "39:56:4", "يَٰحَسۡرَتَىٰ"], ["2:115:6", "2:115:6", "فَثَمَّ"], ["26:64:2", "26:64:2", "ثَمَّ"], ["76:20:3", "76:20:3", "ثَمَّ"], ["81:21:2", "81:21:2", "ثَمَّ"]]}}', (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b6'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'هاء السكت في الندبة و«ثَمَّ» لرويس'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('5:31:13', '5:31:13', 'يَٰوَيۡلَتَىٰٓ'),
  ('11:72:2', '11:72:2', 'يَٰوَيۡلَتَىٰٓ'),
  ('12:84:4', '12:84:4', 'يَٰٓأَسَفَىٰ'),
  ('25:28:1', '25:28:1', 'يَٰوَيۡلَتَىٰ'),
  ('39:56:4', '39:56:4', 'يَٰحَسۡرَتَىٰ'),
  ('2:115:6', '2:115:6', 'فَثَمَّ'),
  ('26:64:2', '26:64:2', 'ثَمَّ'),
  ('76:20:3', '76:20:3', 'ثَمَّ'),
  ('81:21:2', '81:21:2', 'ثَمَّ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الوقف على مرسوم الخط');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), true, 'الوقف بغير هاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b6'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b6'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b6'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b6'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b6'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b6'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b6'), NULL::text, '36'::text, 'لم يُذكر في الباب فهو بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الوقف بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الوقف بغير هاء'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الوقف بغير هاء'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 48) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 363);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('5:31:13', 'يَٰوَيۡلَتَىٰٓهۡ'), ('11:72:2', 'يَٰوَيۡلَتَىٰٓهۡ'), ('12:84:4', 'يَٰٓأَسَفَىٰهۡ'), ('25:28:1', 'يَٰوَيۡلَتَىٰهۡ'), ('39:56:4', 'يَٰحَسۡرَتَىٰهۡ'), ('2:115:6', 'فَثَمَّهۡ'), ('26:64:2', 'ثَمَّهۡ'), ('76:20:3', 'ثَمَّهۡ'), ('81:21:2', 'ثَمَّهۡ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الوقف على مرسوم الخط'), false, 'الوقف بهاء السكت' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '709_waqf_rasm:b6'), NULL::text, '36'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 48) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 363);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'هاء السكت في الندبة و«ثَمَّ» لرويس'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '709_waqf_rasm:%';
