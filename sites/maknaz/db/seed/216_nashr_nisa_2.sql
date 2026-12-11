-- مولَّد بـ scripts/gen_farsh.py من data/farsh/216_nashr_nisa_2.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (١٧): خاتمة النساء مع إشمام أصدق ويدخلون
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '250-251', '(وَاخْتَلَفُوا) فِي: مُصَدِّقٌ (وَتَصْدِيقَ) وَ (يَصْدِفُونَ) وَ (فَاصْدَعْ) وَ (قَصْدُ) وَ (يُصْدِرَ) وَمَا أَشْبَهَهُ إِذَا سَكَنَتِ الصَّادُ وَأَتَى بَعْدَهَا دَالٌ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ، بِإِشْمَامِ الصَّادِ الزَّايَ، وَافَقَهُمْ رُوَيْسٌ فِي (يُصْدِرَ) ، وَهُوَ فِي الْقَصَصِ وَالزَّلْزَلَةِ. وَاخْتُلِفَ عَنْهُ فِي غَيْرِهِ، فَرَوَى عَنْهُ النَّخَّاسُ وَالْجَوْهَرِيُّ كَذَلِكَ بِالْإِشْمَامِ جَمِيعَ ذَلِكَ، وَبِهِ قَطَعَ ابْنُ مِهْرَانَ بِهِ، وَرَوَى عَنْهُ أَبُو الطَّيِّبِ وَابْنُ مِقْسَمٍ بِالصَّادِ الْخَالِصَةِ، وَبِهِ قَطَعَ الْهُذَلِيُّ وَبِذَلِكَ قَرَأَ الْبَاقُونَ.', '216_nashr_nisa_2:isdaq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '251', '(وَاخْتَلَفُوا) فِي: حَصِرَتْ صُدُورُهُمْ فَقَرَأَ يَعْقُوبُ بِنَصْبِ التَّاءِ مُنَوَّنَةً، وَهُوَ عَلَى أَصْلِهِ فِي الْوَقْفِ عَلَيْهِ بِالْهَاءِ ... وَالْبَاقُونَ بِإِسْكَانِ التَّاءِ وَصْلًا وَوَقْفًا.', '216_nashr_nisa_2:hasirat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '251', '(وَاخْتَلَفُوا) فِي: فَتَبَيَّنُوا الْمَوْضِعَيْنِ هُنَا، وَفِي الْحُجُرَاتِ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ فِي الثَّلَاثَةِ فَتَثَبَّتُوا مِنَ التَّثَبُّتِ، وَقَرَأَ الْبَاقُونَ فِي الثَّلَاثَةِ مِنَ التَّبَيُّنِ.', '216_nashr_nisa_2:tabayyanu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '251', '(وَاخْتَلَفُوا) فِي: أَلْقَى إِلَيْكُمُ السَّلَامَ لَسْتَ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ وَحَمْزَةُ وَخَلَفٌ بِحَذْفِ أَلِفِ السَّلَامَ، وَقَرَأَ الْبَاقُونَ بِإِثْبَاتِهَا', '216_nashr_nisa_2:salam');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '251', '(وَاخْتَلَفُوا) فِي لَسْتَ مُؤْمِنًا، فَرَوَى النَّهْرَوَانِيُّ عَنْ أَصْحَابِهِ عَنِ ابْنِ شَبِيبٍ وَابْنِ هَارُونَ كِلَاهُمَا عَنِ الْفَضْلِ وَالْحَنْبَلِيِّ عَنْ هِبَةِ اللَّهِ كِلَاهُمَا عَنْ عِيسَى بْنِ وَرْدَانَ فَتْحَ الْمِيمِ الَّتِي بَعْدَ الْوَاوِ كَذَلِكَ رَوَى الْجَوْهَرِيُّ وَالْمَغَازِلِيُّ عَنِ الْهَاشِمِيِّ فِي رِوَايَةِ ابْنِ جَمَّازٍ وَكَسَرَهَا سَائِرُ أَصْحَابِ أَبِي جَعْفَرٍ، وَكَذَلِكَ قَرَأَ الْبَاقُونَ.', '216_nashr_nisa_2:mumin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '251', '(وَاخْتَلَفُوا) فِي " غَيْرُ أُولِي " فَقَرَأَ الْمَدَنِيَّانِ وَابْنُ عَامِرٍ وَالْكِسَائِيُّ وَخَلَفٌ بِنَصْبِ الرَّاءِ، وَقَرَأَ الْبَاقُونَ بِرَفْعِهَا.', '216_nashr_nisa_2:ghayru');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '251-252', '(وَاخْتَلَفُوا) فِي: فَسَوْفَ نُؤْتِيهِ أَجْرًا عَظِيمًا وَمَنْ فَقَرَأَ أَبُو عَمْرٍو وَحَمْزَةُ وَخَلَفٌ (يُؤْتِيهِ) بِالْيَاءِ، وَقَرَأَ الْبَاقُونَ بِالنُّونِ.', '216_nashr_nisa_2:nutihi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '252', '(وَاخْتَلَفُوا) فِي: يَدْخُلُونَ هُنَا، وَفِي مَرْيَمَ وَفَاطِرَ وَمَوْضِعَيِ الْمُؤْمِنِ فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو جَعْفَرٍ وَأَبُو بَكْرٍ وَرَوْحٌ بِضَمِّ الْيَاءِ وَفَتْحِ الْخَاءِ فِي هَذِهِ السُّورَةِ وَمَرْيَمَ وَالْأَوَّلِ مِنَ الْمُؤْمِنِ، وَافَقَهُمْ رُوَيْسٌ فِي مَرْيَمَ وَأَوَّلِ الْمُؤْمِنِ، وَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو جَعْفَرٍ وَرُوَيْسٌ الْحَرْفَ الثَّانِيَ مِنَ الْمُؤْمِنِ، وَهُوَ قَوْلُهُ سَيَدْخُلُونَ جَهَنَّمَ كَذَلِكَ. (وَاخْتُلِفَ) عَنْ أَبِي بَكْرٍ فِيهِ، فَرَوَى الْعُلَيْمِيُّ عَنْهُ مِنْ طَرِيقِ الْعِرَاقِيِّينَ قَاطِبَةً فَتْحَ الْيَاءِ وَضَمَّ الْخَاءِ، وَهُوَ الْمَأْخُوذُ بِهِ مِنْ جَمِيعِ طُرُقِهِ، وَاخْتُلِفَ عَنْ يَحْيَى بْنِ آدَمَ عَنْهُ ... (قُلْتُ) : وَعَلَى ضَمِّ الْيَاءِ وَفَتْحِ الْخَاءِ سَائِرُ الرُّوَاةِ عَنْ يَحْيَى ... وَقَرَأَ أَبُو عَمْرٍو يَدْخُلُونَهَا فِي فَاطِرَ بِضَمِّ الْيَاءِ وَفَتْحِ الْخَاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْيَاءِ وَضَمِّ الْخَاءِ فِي الْمَوَاضِعِ الْخَمْسَةِ.', '216_nashr_nisa_2:yadkhulun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '252', '(وَاخْتَلَفُوا) فِي: (أَنْ يَصَّالَحَا) فَقَرَأَ الْكُوفِيُّونَ يُصْلِحَا بِضَمِّ الْيَاءِ، وَإِسْكَانِ الصَّادِ وَكَسْرِ اللَّامِ مِنْ غَيْرِ أَلِفٍ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْيَاءِ وَالصَّادِ وَاللَّامِ وَتَشْدِيدِ الصَّادِ وَأَلِفٍ بَعْدَهَا.', '216_nashr_nisa_2:yassalaha');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '252', '(وَاخْتَلَفُوا) فِي: وَإِنْ تَلْوُوا فَقَرَأَ ابْنُ عَامِرٍ وَحَمْزَةُ (تَلُوا) بِضَمِّ اللَّامِ وَوَاوٍ سَاكِنَةٍ بَعْدَهَا، وَقَرَأَ الْبَاقُونَ بِإِسْكَانِ اللَّامِ، وَبَعْدَهَا وَاوَانِ، أُولَاهُمَا مَضْمُومَةٌ وَالْأُخْرَى سَاكِنَةٌ.', '216_nashr_nisa_2:talwu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '252-253', '(وَاخْتَلَفُوا) فِي: وَالْكِتَابِ الَّذِي نَزَّلَ عَلَى رَسُولِهِ وَالْكِتَابِ الَّذِي أَنْزَلَ مِنْ قَبْلُ فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو عَمْرٍو وَابْنُ عَامِرٍ بِضَمِّ النُّونِ وَالْهَمْزَةِ وَكَسْرِ الزَّايِ فِيهِمَا، وَقَرَأَ الْبَاقُونَ بِفَتْحِ النُّونِ وَالْهَمْزَةِ وَالزَّايِ فِيهِمَا.', '216_nashr_nisa_2:nazzala');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '253', '(وَاخْتَلَفُوا) فِي: وَقَدْ نَزَّلَ عَلَيْكُمْ فَقَرَأَ عَاصِمٌ وَيَعْقُوبُ بِفَتْحِ النُّونِ وَالزَّايِ، وَقَرَأَ الْبَاقُونَ بِضَمِّ النُّونِ وَكَسْرِ الزَّايِ.', '216_nashr_nisa_2:nuzzila');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '253', '(وَاخْتَلَفُوا) فِي: الدَّرْكِ فَقَرَأَ الْكُوفِيُّونَ بِإِسْكَانِ الرَّاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا.', '216_nashr_nisa_2:darak');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '253', '(وَاخْتَلَفُوا) فِي: سَوْفَ يُؤْتِيهِمْ، فَرَوَى حَفْصٌ بِالْيَاءِ، وَقَرَأَ الْبَاقُونَ بِالنُّونِ.', '216_nashr_nisa_2:yutihim');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '253', '(وَاخْتَلَفُوا) فِي: تَعْدُوا فَقَرَأَ أَبُو جَعْفَرٍ بِتَشْدِيدِ الدَّالِّ مَعَ إِسْكَانِ الْعَيْنِ، وَكَذَلِكَ رَوَى وَرْشٌ إِلَّا أَنَّهُ فَتَحَ الْعَيْنَ، وَكَذَلِكَ قَالُونُ إِلَّا أَنَّهُ اخْتُلِفَ عَنْهُ فِي إِسْكَانِ الْعَيْنِ وَاخْتِلَاسِهَا، فَرَوَى عَنْهُ الْعِرَاقِيُّونَ مِنْ طَرِيقَيْهِ إِسْكَانَ الْعَيْنِ مَعَ التَّشْدِيدِ كَأَبِي جَعْفَرٍ سَوَاءً وَهَكَذَا وَرَدَ النُّصُوصُ عَنْهُ، وَرَوَى الْمَغَارِبَةُ عَنْهُ الِاخْتِلَاسَ لِحَرَكَةِ الْعَيْنِ ... وَرَوَى الْوَجْهَيْنِ عَنْهُ جَمِيعًا الْحَافِظُ أَبُو عَمْرٍو الدَّانِيُّ، وَقَالَ: إِنَّ الْإِخْفَاءَ أَقْيَسُ وَالْإِسْكَانَ آثَرُ، وَقَرَأَ الْبَاقُونَ بِإِسْكَانِ الْعَيْنِ وَالتَّخْفِيفِ.', '216_nashr_nisa_2:tadu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '253', '(وَاخْتَلَفُوا) فِي: سَنُؤْتِيهِمْ أَجْرًا فَقَرَأَ حَمْزَةُ وَخَلَفٌ بِالْيَاءِ، وَقَرَأَ الْبَاقُونَ بِالنُّونِ.', '216_nashr_nisa_2:sanutihim');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '253', '(وَاخْتَلَفُوا) فِي: زَبُورًا هُنَا، وَفِي سُبْحَانَ وَالزَّبُورِ فِي الْأَنْبِيَاءِ فَقَرَأَ حَمْزَةُ وَخَلَفٌ بِضَمِّ الزَّايِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '216_nashr_nisa_2:zabur');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 114, 'وَبَابُ أَصْدَقُ شَفَا وَالْخُلْفُ غَرْ', 'يُصْدِرَ غِثْ شَفَا المُصَيْطِروُنَ ضَرْ', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "غر", "persons": ["رويس"], "khulf": true}, {"ramz": "غث", "persons": ["رويس"]}, {"ramz": "ضر", "persons": ["خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 567, 'وَحَصِرَتْ حَرِّكْ وَنَوِّنْ ظَلَماَ', 'تَثَبَّتُوا شَفَا مِنَ الثَّبْتِ مَعَا', '[{"ramz": "ظلما", "persons": ["يعقوب"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 568, 'مَعْ حُجُرَاتٍ وَمِنَ الْبَيَانِ عَنْ', 'سِوَاهُمُ السَّلاَمَ لَسْتَ فَاقْصُرَنْ', '[]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 569, 'عَمَّ فَتىً وَبَعْدُ مُؤْمِنًا فَتَحْ', 'ثَالِثَهُ بِالْخُلْفِ ثَابِتًا وَضَحْ', '[{"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "ثابتا", "persons": ["أبو جعفر"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 570, 'غَيْرَ ارْفعُوا فِى حَقِّ نَلْ نُؤْتِيْهِ يَا', 'فَتىً حُلاً وَيَدْخُلُونَ ضَمَّ يَا', '[{"ramz": "في", "persons": ["حمزة"]}, {"ramz": "حق", "persons": ["ابن كثير", "أبو عمرو", "يعقوب"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "حلا", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 571, 'وَفَتْحُ ضَمٍّ صِفْ ثَنَا حَبْرٍ شُفِي', 'وَكَافَ أُولَى الطَّوْلِ ثُبْ حَقٌّ صُفِي', '[{"ramz": "صف", "persons": ["شعبة"]}, {"ramz": "ثنا", "persons": ["أبو جعفر"]}, {"ramz": "حبر", "persons": ["ابن كثير", "أبو عمرو"]}, {"ramz": "شفي", "persons": ["روح"]}, {"ramz": "ثب", "persons": ["أبو جعفر"]}, {"ramz": "حق", "persons": ["ابن كثير", "أبو عمرو", "يعقوب"]}, {"ramz": "صفي", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 572, 'وَالثَّانِ دَعْ ثَطَا صَبَا خُلْفًا غَدَا', 'وَفَاطِرٍ حُز يُصْلِحَا كُوفٍ لَدَا', '[{"ramz": "دع", "persons": ["ابن كثير"]}, {"ramz": "ثطا", "persons": ["أبو جعفر"]}, {"ramz": "صبا", "persons": ["شعبة"], "khulf": true}, {"ramz": "غدا", "persons": ["رويس"]}, {"ramz": "حز", "persons": ["أبو عمرو"]}, {"ramz": "كوف", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 573, 'يصَّالَحَا تَلْوُوا تَلُوا فَضْلٌ كَلاَ', 'نَزَّلَ أَنْزَلَ اضْمُمِ اكْسِرْ كَم حَلاَ', '[{"ramz": "فضل", "persons": ["حمزة"]}, {"ramz": "كلا", "persons": ["ابن عامر"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "حلا", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 574, 'دُمْ وَاعكِسِ اْلأُخْرى ظُبىً نَلْ وَالدَّرَكْ', 'سَكِنْ كَفَى نُؤْتِيهِمُ الْيَاءُ عَرَكْ', '[{"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "ظبى", "persons": ["يعقوب"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "كفى", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "عرك", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 575, 'تَعْدُوا فَحَرِّكْ جُدْ وَقَالوُنُ اخْتَلَسْ', 'بِالْخُلْفِ واشْدُدَنْ لَهُ ثُمَّ أَنَسْ', '[{"ramz": "جد", "persons": ["ورش"]}, {"ramz": "ثم", "persons": ["أبو جعفر"]}, {"ramz": "أنس", "persons": ["نافع"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 576, 'وَيَا سَنُؤْتِيهِمْ فَتىً وَعَنْهُمَا', 'زَايَ زَبُورًا كَيْفَ جَاءَ فَاضْمُمَا', '[{"ramz": "فتى", "persons": ["حمزة", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 4:87:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:87:14') AND text = hafs_text('4:87:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:87:14'), hafs_text('4:87:14'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:87:14') AND text = 'أَصۡدَقُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:87:14'), 'أَصۡدَقُ', 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 4:90:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:90:11') AND text = hafs_text('4:90:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:90:11'), hafs_text('4:90:11'), 'farsh', NULL, true, 'بإسكان التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:hasirat'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:90:11') AND text = 'حَصِرَةً' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:90:11'), 'حَصِرَةً', 'farsh', NULL, false, 'بنصب التاء منونة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:hasirat'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, 'ويقف عليها بالهاء'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 567);

-- 4:94:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:94:9') AND text = hafs_text('4:94:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:94:9'), hafs_text('4:94:9'), 'farsh', NULL, true, 'بالباء والياء والنون، من البيان' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:tabayyanu'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:94:9') AND text = 'فَتَثَبَّتُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:94:9'), 'فَتَثَبَّتُواْ', 'farsh', NULL, false, 'بالثاء والباء والتاء، من التثبت' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:tabayyanu'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 567) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 568);

-- 4:94:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:94:15') AND text = hafs_text('4:94:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:94:15'), hafs_text('4:94:15'), 'farsh', NULL, true, 'بإثبات الألف بعد اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:salam'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:94:15') AND text = 'ٱلسَّلَمَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:94:15'), 'ٱلسَّلَمَ', 'farsh', NULL, false, 'بحذف الألف بعد اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:salam'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 568) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 569);

-- 4:94:17
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:94:17') AND text = hafs_text('4:94:17') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:94:17'), hafs_text('4:94:17'), 'farsh', NULL, true, 'بكسر الميم الثانية' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:mumin'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن وردان'), riwaya('أبو جعفر', 'ابن وردان'), NULL::int, true, NULL::text),
         (person('ابن جماز'), riwaya('أبو جعفر', 'ابن جماز'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:94:17') AND text = 'مُؤۡمَنࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:94:17'), 'مُؤۡمَنࣰا', 'farsh', NULL, false, 'بفتح الميم الثانية' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:mumin'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن وردان'), riwaya('أبو جعفر', 'ابن وردان'), NULL::int, true, 'الفتح لابن وردان من رواية النهرواني عن أصحابه والحنبلي عن هبة الله، ولابن جماز من رواية الجوهري والمغازلي عن الهاشمي، والكسر لسائر أصحاب أبي جعفر'::text),
         (person('ابن جماز'), riwaya('أبو جعفر', 'ابن جماز'), NULL::int, true, 'الفتح لابن وردان من رواية النهرواني عن أصحابه والحنبلي عن هبة الله، ولابن جماز من رواية الجوهري والمغازلي عن الهاشمي، والكسر لسائر أصحاب أبي جعفر'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 569);

-- 4:94:33
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:94:33') AND text = hafs_text('4:94:33') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:94:33'), hafs_text('4:94:33'), 'farsh', NULL, true, 'بالباء والياء والنون، من البيان' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:tabayyanu'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:94:33') AND text = 'فَتَثَبَّتُوٓاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:94:33'), 'فَتَثَبَّتُوٓاْ', 'farsh', NULL, false, 'بالثاء والباء والتاء، من التثبت' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:tabayyanu'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 567) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 568);

-- 4:95:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:95:6') AND text = hafs_text('4:95:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:95:6'), hafs_text('4:95:6'), 'farsh', NULL, true, 'برفع الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:ghayru'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:95:6') AND text = 'غَيۡرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:95:6'), 'غَيۡرَ', 'farsh', NULL, false, 'بنصب الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:ghayru'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 570);

-- 4:114:24
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:114:24') AND text = hafs_text('4:114:24') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:114:24'), hafs_text('4:114:24'), 'farsh', NULL, true, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:nutihi'), '2', '251-252', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:114:24') AND text = 'يُؤۡتِيهِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:114:24'), 'يُؤۡتِيهِ', 'farsh', NULL, false, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:nutihi'), '2', '251-252', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 570);

-- 4:122:18
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:122:18') AND text = hafs_text('4:122:18') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:122:18'), hafs_text('4:122:18'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:122:18') AND text = 'أَصۡدَقُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:122:18'), 'أَصۡدَقُ', 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 4:124:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:124:12') AND text = hafs_text('4:124:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:124:12'), hafs_text('4:124:12'), 'farsh', NULL, true, 'بفتح الياء وضم الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:124:12') AND text = 'يُدۡخَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:124:12'), 'يُدۡخَلُونَ', 'farsh', NULL, false, 'بضم الياء وفتح الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 570) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 571);

-- 4:128:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:128:13') AND text = hafs_text('4:128:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:128:13'), hafs_text('4:128:13'), 'farsh', NULL, true, 'بضم الياء وإسكان الصاد وكسر اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yassalaha'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:128:13') AND text = 'يَصَّٰلَحَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:128:13'), 'يَصَّٰلَحَا', 'farsh', NULL, false, 'بفتح الياء والصاد مشددة وألف بعدها وفتح اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yassalaha'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 572) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 573);

-- 4:135:29
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:135:29') AND text = hafs_text('4:135:29') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:135:29'), hafs_text('4:135:29'), 'farsh', NULL, true, 'بإسكان اللام وبعدها واوان' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:talwu'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:135:29') AND text = 'تَلُوٓاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:135:29'), 'تَلُوٓاْ', 'farsh', NULL, false, 'بضم اللام وواو ساكنة بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:talwu'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 573);

-- 4:136:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:136:9') AND text = hafs_text('4:136:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:136:9'), hafs_text('4:136:9'), 'farsh', NULL, true, 'بفتح النون والزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:nazzala'), '2', '252-253', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:136:9') AND text = 'نُزِّلَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:136:9'), 'نُزِّلَ', 'farsh', NULL, false, 'بضم النون وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:nazzala'), '2', '252-253', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 573) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 574);

-- 4:136:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:136:14') AND text = hafs_text('4:136:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:136:14'), hafs_text('4:136:14'), 'farsh', NULL, true, 'بفتح الهمزة والزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:nazzala'), '2', '252-253', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:136:14') AND text = 'أُنزِلَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:136:14'), 'أُنزِلَ', 'farsh', NULL, false, 'بضم الهمزة وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:nazzala'), '2', '252-253', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 573) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 574);

-- 4:140:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:140:2') AND text = hafs_text('4:140:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:140:2'), hafs_text('4:140:2'), 'farsh', NULL, true, 'بفتح النون والزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:nuzzila'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:140:2') AND text = 'نُزِّلَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:140:2'), 'نُزِّلَ', 'farsh', NULL, false, 'بضم النون وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:nuzzila'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 574);

-- 4:145:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:145:4') AND text = hafs_text('4:145:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:145:4'), hafs_text('4:145:4'), 'farsh', NULL, true, 'بإسكان الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:darak'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:145:4') AND text = 'ٱلدَّرَكِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:145:4'), 'ٱلدَّرَكِ', 'farsh', NULL, false, 'بفتح الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:darak'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 574);

-- 4:152:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:152:12') AND text = hafs_text('4:152:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:152:12'), hafs_text('4:152:12'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yutihim'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:152:12') AND text = 'نُؤۡتِيهِمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:152:12'), 'نُؤۡتِيهِمۡ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yutihim'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 574);

-- 4:154:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:154:13') AND text = hafs_text('4:154:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:154:13'), hafs_text('4:154:13'), 'farsh', NULL, true, 'بإسكان العين وتخفيف الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:tadu'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:154:13') AND text = 'تَعَدُّواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:154:13'), 'تَعَدُّواْ', 'farsh', NULL, false, 'بفتح العين وتشديد الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:tadu'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, false, 'الفتح الكامل لورش، واختلاس فتحة العين لقالون من رواية المغاربة'::text),
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'الفتح الكامل لورش، واختلاس فتحة العين لقالون من رواية المغاربة'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 575);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:154:13') AND text = 'تَعۡدُّواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:154:13'), 'تَعۡدُّواْ', 'farsh', NULL, false, 'بإسكان العين وتشديد الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:tadu'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'الإسكان لقالون من رواية العراقيين، وهو النص عنه'::text),
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'الإسكان لقالون من رواية العراقيين، وهو النص عنه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 575);

-- 4:162:24
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:162:24') AND text = hafs_text('4:162:24') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:162:24'), hafs_text('4:162:24'), 'farsh', NULL, true, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:sanutihim'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:162:24') AND text = 'سَيُؤۡتِيهِمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:162:24'), 'سَيُؤۡتِيهِمۡ', 'farsh', NULL, false, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:sanutihim'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 576);

-- 4:163:25
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:163:25') AND text = hafs_text('4:163:25') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:163:25'), hafs_text('4:163:25'), 'farsh', NULL, true, 'بفتح الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:zabur'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('4:163:25') AND text = 'زُبُورࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('4:163:25'), 'زُبُورࣰا', 'farsh', NULL, false, 'بضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:zabur'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 576);

-- 6:46:23
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:46:23') AND text = hafs_text('6:46:23') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:46:23'), hafs_text('6:46:23'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:46:23') AND text = hafs_text('6:46:23') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:46:23'), hafs_text('6:46:23'), 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 6:157:28
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:157:28') AND text = hafs_text('6:157:28') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:157:28'), hafs_text('6:157:28'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:157:28') AND text = hafs_text('6:157:28') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:157:28'), hafs_text('6:157:28'), 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 6:157:35
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:157:35') AND text = hafs_text('6:157:35') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:157:35'), hafs_text('6:157:35'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:157:35') AND text = hafs_text('6:157:35') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:157:35'), hafs_text('6:157:35'), 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 8:35:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('8:35:8') AND text = hafs_text('8:35:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('8:35:8'), hafs_text('8:35:8'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('8:35:8') AND text = hafs_text('8:35:8') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('8:35:8'), hafs_text('8:35:8'), 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 10:37:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('10:37:11') AND text = hafs_text('10:37:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('10:37:11'), hafs_text('10:37:11'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('10:37:11') AND text = hafs_text('10:37:11') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('10:37:11'), hafs_text('10:37:11'), 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 12:111:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('12:111:13') AND text = hafs_text('12:111:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('12:111:13'), hafs_text('12:111:13'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('12:111:13') AND text = hafs_text('12:111:13') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('12:111:13'), hafs_text('12:111:13'), 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 15:94:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('15:94:1') AND text = hafs_text('15:94:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('15:94:1'), hafs_text('15:94:1'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('15:94:1') AND text = hafs_text('15:94:1') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('15:94:1'), hafs_text('15:94:1'), 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 16:9:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('16:9:3') AND text = hafs_text('16:9:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('16:9:3'), hafs_text('16:9:3'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('16:9:3') AND text = hafs_text('16:9:3') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('16:9:3'), hafs_text('16:9:3'), 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'الإشمام لرويس من رواية النخاس والجوهري، والصاد الخالصة من رواية أبي الطيب وابن مقسم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

-- 17:55:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('17:55:15') AND text = hafs_text('17:55:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('17:55:15'), hafs_text('17:55:15'), 'farsh', NULL, true, 'بفتح الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:zabur'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('17:55:15') AND text = 'زُبُورࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('17:55:15'), 'زُبُورࣰا', 'farsh', NULL, false, 'بضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:zabur'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 576);

-- 19:60:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('19:60:8') AND text = hafs_text('19:60:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('19:60:8'), hafs_text('19:60:8'), 'farsh', NULL, true, 'بفتح الياء وضم الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('19:60:8') AND text = 'يُدۡخَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('19:60:8'), 'يُدۡخَلُونَ', 'farsh', NULL, false, 'بضم الياء وفتح الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 570) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 571);

-- 21:105:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('21:105:4') AND text = hafs_text('21:105:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('21:105:4'), hafs_text('21:105:4'), 'farsh', NULL, true, 'بفتح الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:zabur'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('21:105:4') AND text = 'ٱلزُّبُورِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('21:105:4'), 'ٱلزُّبُورِ', 'farsh', NULL, false, 'بضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:zabur'), '2', '253', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 576);

-- 35:33:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('35:33:3') AND text = hafs_text('35:33:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('35:33:3'), hafs_text('35:33:3'), 'farsh', NULL, true, 'بفتح الياء وضم الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('35:33:3') AND text = 'يُدۡخَلُونَهَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('35:33:3'), 'يُدۡخَلُونَهَا', 'farsh', NULL, false, 'بضم الياء وفتح الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 572);

-- 40:40:18
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('40:40:18') AND text = hafs_text('40:40:18') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('40:40:18'), hafs_text('40:40:18'), 'farsh', NULL, true, 'بفتح الياء وضم الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('40:40:18') AND text = 'يُدۡخَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('40:40:18'), 'يُدۡخَلُونَ', 'farsh', NULL, false, 'بضم الياء وفتح الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 570) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 571);

-- 40:60:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('40:60:11') AND text = hafs_text('40:60:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('40:60:11'), hafs_text('40:60:11'), 'farsh', NULL, true, 'بفتح الياء وضم الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'الفتح لشعبة من رواية العليمي، وهو المأخوذ به من جميع طرقه'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'الفتح لشعبة من رواية العليمي، وهو المأخوذ به من جميع طرقه'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'الفتح لشعبة من رواية العليمي، وهو المأخوذ به من جميع طرقه'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'الفتح لشعبة من رواية العليمي، وهو المأخوذ به من جميع طرقه'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'الفتح لشعبة من رواية العليمي، وهو المأخوذ به من جميع طرقه'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'الفتح لشعبة من رواية العليمي، وهو المأخوذ به من جميع طرقه'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'الفتح لشعبة من رواية العليمي، وهو المأخوذ به من جميع طرقه'::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, 'الفتح لشعبة من رواية العليمي، وهو المأخوذ به من جميع طرقه'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'الفتح لشعبة من رواية العليمي، وهو المأخوذ به من جميع طرقه'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('40:60:11') AND text = 'سَيُدۡخَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('40:60:11'), 'سَيُدۡخَلُونَ', 'farsh', NULL, false, 'بضم الياء وفتح الخاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:yadkhulun'), '2', '252', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'الضم لشعبة من رواية يحيى بن آدم عنه على اختلاف'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'الضم لشعبة من رواية يحيى بن آدم عنه على اختلاف'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, 'الضم لشعبة من رواية يحيى بن آدم عنه على اختلاف'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'الضم لشعبة من رواية يحيى بن آدم عنه على اختلاف'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 571) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 572);

-- 49:6:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:6:8') AND text = hafs_text('49:6:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:6:8'), hafs_text('49:6:8'), 'farsh', NULL, true, 'بالباء والياء والنون، من البيان' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:tabayyanu'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:6:8') AND text = 'فَتَثَبَّتُوٓاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:6:8'), 'فَتَثَبَّتُوٓاْ', 'farsh', NULL, false, 'بالثاء والباء والتاء، من التثبت' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:tabayyanu'), '2', '251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 567) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 568);

-- 99:6:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('99:6:2') AND text = hafs_text('99:6:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('99:6:2'), hafs_text('99:6:2'), 'farsh', NULL, true, 'بالصاد الخالصة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('99:6:2') AND text = hafs_text('99:6:2') AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('99:6:2'), hafs_text('99:6:2'), 'farsh', NULL, false, 'بإشمام الصاد صوت الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '216_nashr_nisa_2:isdaq'), '2', '250-251', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 114);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '216_nashr_nisa_2:%';
