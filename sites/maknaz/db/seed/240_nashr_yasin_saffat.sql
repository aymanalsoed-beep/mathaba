-- مولَّد بـ scripts/gen_farsh.py من data/farsh/240_nashr_yasin_saffat.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (٤١): يس وأول الصافات
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '353', '(وَاخْتَلَفُوا) فِي: تَنْزِيلَ الْعَزِيزِ فَقَرَأَ ابْنُ عَامِرٍ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِنَصْبِ اللَّامِ، وَقَرَأَ الْبَاقُونَ بِرَفْعِهَا', '240_nashr_yasin_saffat:tanzil');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '353', '(وَاخْتَلَفُوا) فِي: فَعَزَّزْنَا بِثَالِثٍ، فَرَوَى أَبُو بَكْرٍ بِتَخْفِيفِ الزَّايِ وَقَرَأَ الْبَاقُونَ بِتَشْدِيدِهَا', '240_nashr_yasin_saffat:azzazna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '353', '(وَاخْتَلَفُوا) فِي: أَئِنْ ذُكِّرْتُمْ فَقَرَأَ أَبُو جَعْفَرٍ بِفَتْحِ الْهَمْزَةِ الثَّانِيَةِ ... وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '240_nashr_yasin_saffat:ain');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '353', '(وَاخْتَلَفُوا) فِي: ذُكِّرْتُمْ فَقَرَأَ أَبُو جَعْفَرٍ بِتَخْفِيفِ الْكَافِ ... وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '240_nashr_yasin_saffat:dhukkirtum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '353', '(وَاخْتَلَفُوا) فِي: إِنْ كَانَتْ إِلَّا صَيْحَةً وَاحِدَةً فِي الْمَوْضِعَيْنِ فَقَرَأَ أَبُو جَعْفَرٍ بِالرَّفْعِ فِيهِنَّ ... وَقَرَأَ الْبَاقُونَ بِنَصْبِهِنَّ', '240_nashr_yasin_saffat:sayha');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '353', '(وَاخْتَلَفُوا) فِي: وَمَا عَمِلَتْهُ أَيْدِيهِمْ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَأَبُو بَكْرٍ " عَمِلَتْ " بِغَيْرِ هَاءِ ضَمِيرٍ ... وَقَرَأَ الْبَاقُونَ بِالْهَاءِ', '240_nashr_yasin_saffat:amilat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '353', '(وَاخْتَلَفُوا) فِي: وَالْقَمَرَ قَدَّرْنَاهُ فَقَرَأَ ابْنُ كَثِيرٍ وَنَافِعٌ وَأَبُو عَمْرٍو وَرَوْحٌ بِرَفْعِ الرَّاءِ، وَقَرَأَ الْبَاقُونَ بِنَصْبِهَا', '240_nashr_yasin_saffat:qamar');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '353-354', '(وَاخْتَلَفُوا) فِي: يَخِصِّمُونَ فَقَرَأَ حَمْزَةُ بِفَتْحِ الْيَاءِ، وَإِسْكَانِ الْخَاءِ وَتَخْفِيفِ الصَّادِ، وَقَرَأَ أَبُو جَعْفَرٍ كَذَلِكَ إِلَّا أَنَّهُ بِتَشْدِيدِ الصَّادِ فَيَجْمَعُ بَيْنَ سَاكِنَيْنِ، وَقَرَأَ ابْنُ كَثِيرٍ وَوَرْشٌ كَذَلِكَ إِلَّا أَنَّهُ بِإِخْلَاصِ فَتْحَةِ الْخَاءِ ... وَقَرَأَهُ يَعْقُوبُ وَالْكِسَائِيُّ وَخَلَفٌ وَابْنُ ذَكْوَانَ، وَحَفْصٌ كَذَلِكَ إِلَّا أَنَّهُ بِكَسْرِ الْخَاءِ. وَاخْتُلِفَ عَنْ قَالُونَ وَأَبِي عَمْرٍو وَهِشَامٍ وَأَبِي بَكْرٍ فَأَمَّا قَالُونُ فَقَطَعَ لَهُ الدَّانِيُّ فِي جَامِعِ الْبَيَانِ بِإِسْكَانِ الْخَاءِ فَقَطْ كَأَبِي جَعْفَرٍ، وَهُوَ الَّذِي عَلَيْهِ الْعِرَاقِيُّونَ قَاطِبَةً ... وَقَطَعَ لَهُ الشَّاطِبِيُّ بِاخْتِلَاسِ فَتْحَةِ الْخَاءِ، وَعَلَيْهِ أَكْثَرُ الْمَغَارِبَةِ ... وَذَكَرَ لَهُ أَبُو عَلِيٍّ الْحَسَنُ بْنُ بَلِّيمَةَ فِي تَلْخِيصِهِ، وَغَيْرُهُ إِتْمَامَ الْحَرَكَةِ كَوَرْشٍ ... وَأَمَّا أَبُو عَمْرٍو فَأَجْمَعَ الْمَغَارِبَةُ لَهُ عَلَى الِاخْتِلَاسِ كَقَالُونَ ... وَأَجْمَعَ الْعِرَاقِيُّونَ لَهُ عَلَى الْإِتْمَامِ كَابْنِ كَثِيرٍ وَوَرْشٍ ... وَأَمَّا هِشَامٌ فَرَوَى الْحُلْوَانِيُّ فَتْحَ الْخَاءِ مَعَ تَشْدِيدِ الصَّادِ كَابْنِ كَثِيرٍ. وَرَوَى عَنْهُ الدَّاجُونِيُّ كَسْرَ الْخَاءِ مَعَ التَّشْدِيدِ كَابْنِ ذَكْوَانَ، وَأَمَّا أَبُو بَكْرٍ فَرَوَى عَنْهُ الْعُلَيْمِيُّ فَتْحَ الْيَاءِ مَعَ كَسْرِ الْخَاءِ كَحَفْصٍ. وَاخْتُلِفَ عَنْ يَحْيَى بْنِ آدَمَ عَنْهُ، فَرَوَى الْمَغَارِبَةُ قَاطِبَةً عَنْ يَحْيَى كَذَلِكَ، وَرَوَى الْعِرَاقِيُّونَ عَنْهُ كَسْرَ الْيَاءِ وَالْخَاءِ جَمِيعًا', '240_nashr_yasin_saffat:yakhissimun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '354-355', '(وَاخْتَلَفُوا) فِي: فَاكِهُونَ وَفَاكِهِينَ، وَهُوَ هُنَا وَالدُّخَانِ وَالطُّورِ وَالْمُطَفِّفِينَ، فَقَرَأَهُنَّ أَبُو جَعْفَرٍ بِغَيْرِ أَلِفٍ بَعْدَ الْفَاءِ، وَوَافَقَهُ حَفْصٌ فِي الْمُطَفِّفِينَ. وَاخْتُلِفَ فِيهِ عَنِ ابْنِ عَامِرٍ، فَرَوَى الرَّمْلِيُّ عَنِ الصُّورِيِّ وَغَيْرِهِ عَنِ ابْنِ ذَكْوَانَ كَحَفْصٍ، وَكَذَلِكَ رَوَى الشَّذَائِيُّ عَنِ ابْنِ الْأَخْرَمِ عَنِ الْأَخْفَشِ عَنْهُ ... وَرَوَى الْحَافِظُ أَبُو الْعَلَاءِ عَنِ الدَّاجُونِيِّ عَنْ هِشَامٍ كَذَلِكَ ... وَرَوَى الْمُطَّوِّعِيُّ عَنِ الصُّورِيِّ وَالْأَخْفَشِ كِلَاهُمَا عَنِ ابْنِ ذَكْوَانَ بِالْأَلِفِ، وَكَذَا رَوَاهُ الْحُلْوَانِيُّ عَنْ هِشَامٍ وَسَائِرِ أَصْحَابِ الدَّاجُونِيِّ عَنْ أَصْحَابِهِ ... وَبِذَلِكَ قَرَأَ الْبَاقُونَ فِي الْأَرْبَعَةِ', '240_nashr_yasin_saffat:fakihun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '355', '(وَاخْتَلَفُوا) فِي: ظِلَالٍ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ، " ظُلَلٍ " بِضَمِّ الظَّاءِ مِنْ غَيْرِ أَلِفٍ، وَقَرَأَ الْبَاقُونَ بِكَسْرِ الظَّاءِ وَأَلِفٍ', '240_nashr_yasin_saffat:zilal');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '355', '(وَاخْتَلَفُوا) فِي: جِبِلًّا فَقَرَأَ أَبُو عَمْرٍو وَابْنُ عَامِرٍ بِضَمِّ الْجِيمِ، وَإِسْكَانِ الْبَاءِ وَتَخْفِيفِ اللَّامِ، وَقَرَأَ ابْنُ كَثِيرٍ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَرُوَيْسٌ بِضَمِّ الْجِيمِ وَالْبَاءِ جَمِيعًا وَتَخْفِيفِ اللَّامِ. وَرَوَى رَوْحٌ كَذَلِكَ إِلَّا أَنَّهُ بِتَشْدِيدِ اللَّامِ. وَقَرَأَ الْبَاقُونَ بِكَسْرِ الْجِيمِ وَالْبَاءِ وَتَشْدِيدِ اللَّامِ', '240_nashr_yasin_saffat:jibill');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '355', '(وَاخْتَلَفُوا) فِي: لِيُنْذِرَ مَنْ كَانَ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ وَيَعْقُوبُ بِالْخِطَابِ، وَقَرَأَ الْبَاقُونَ بِالْغَيْبِ', '240_nashr_yasin_saffat:linudhir');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '355', '(وَاخْتَلَفُوا) فِي: بِقَادِرٍ عَلَى هُنَا، وَفِي الْأَحْقَافِ، فَرَوَى رُوَيْسٌ (يَقْدِرُ) بِيَاءٍ مَفْتُوحَةٍ، وَإِسْكَانِ الْقَافِ مِنْ غَيْرِ أَلِفٍ وَضَمِّ الرَّاءِ، وَافَقَهُ رَوْحٌ فِي الْأَحْقَافِ، وَقَرَأَ الْبَاقُونَ بِالْيَاءِ وَفَتْحِ الْقَافِ وَأَلِفٍ بَعْدَهَا وَخَفْضِ الرَّاءِ مُنَوَّنَةً فِي الْمَوْضِعَيْنِ', '240_nashr_yasin_saffat:qadir');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '356', '(وَاخْتَلَفُوا) فِي: لَا يَسَّمَّعُونَ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِتَشْدِيدِ السِّينِ وَالْمِيمِ، وَقَرَأَ الْبَاقُونَ بِتَخْفِيفِهِمَا', '240_nashr_yasin_saffat:yassammaun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '356', '(وَاخْتَلَفُوا) فِي: بَلْ عَجِبْتَ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِضَمِّ التَّاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '240_nashr_yasin_saffat:ajibta');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '357', '(وَاخْتَلَفُوا) فِي: أَوَآبَاؤُنَا هُنَا، وَفِي الْوَاقِعَةِ فَقَرَأَ أَبُو جَعْفَرٍ وَابْنُ عَامِرٍ وَقَالُونُ بِإِسْكَانِ الْوَاوِ فِيهِمَا. وَاخْتُلِفَ عَنْ وَرْشٍ، فَرَوَى الْأَصْبَهَانِيُّ عَنْهُ كَذَلِكَ إِلَّا أَنَّهُ بِنَقْلِ حَرَكَةِ الْهَمْزَةِ بَعْدَهَا إِلَيْهَا كَسَائِرِ السَّوَاكِنِ. وَرَوَى الْأَزْرَقُ عَنْهُ فَتْحَ الْوَاوِ، وَكَذَلِكَ قَرَأَ الْبَاقُونَ فِي الْمَوْضِعَيْنِ', '240_nashr_yasin_saffat:aw');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '357', '(وَاخْتَلَفُوا) فِي: يُنْزَفُونَ هُنَا، وَفِي الْوَاقِعَةِ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِكَسْرِ الزَّايِ فِيهِمَا، وَافَقَهُمْ عَاصِمٌ فِي الْوَاقِعَةِ. وَقَرَأَ الْبَاقُونَ بِفَتْحِ الزَّايِ فِي الْمَوْضِعَيْنِ', '240_nashr_yasin_saffat:yunzafun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '357', '(وَاخْتَلَفُوا) فِي: إِلَيْهِ يَزِفُّونَ فَقَرَأَ حَمْزَةُ بِضَمِّ الْيَاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '240_nashr_yasin_saffat:yaziffun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '357', '(وَاخْتَلَفُوا) فِي: مَاذَا تَرَى فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِضَمِّ التَّاءِ وَكَسْرِ الرَّاءِ فَيَصِيرُ بَعْدَهَا يَاءٌ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهِمَا فَيَصِيرُ بَعْدَ الرَّاءِ أَلِفٌ', '240_nashr_yasin_saffat:madha_tara');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 873, 'تَنْزِيلُ صُنْ سَمَا عَزَزْنَا الْخِفُّ صِفْ', 'وَافْتَحْ أَئِنْ ثِقْ وَذُكِرْتُمْ عَنْهُ خِفْ', '[{"ramz": "صن", "persons": ["شعبة"]}, {"ramz": "سما", "persons": ["نافع", "ابن كثير", "أبو عمرو", "أبو جعفر", "يعقوب"]}, {"ramz": "صف", "persons": ["شعبة"]}, {"ramz": "ثق", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 874, 'أُولَى وأُخْرَى صَيْحَةٌ وَاحِدَةُ', 'ثُبْ عَمِلَتْهُ يَحْذِفُ الْهَا صُحْبَةُ', '[{"ramz": "ثب", "persons": ["أبو جعفر"]}, {"ramz": "صحبة", "persons": ["حمزة", "الكسائي", "خلف", "شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 875, 'والقَمَرَ ارْفَعْ إِذْ شَذَا حَبْرٌ وَيَا', 'يَخَصِّمُوا اكْسِرْ خُلْفَ صَافِي الْخَا لِيَا', '[{"ramz": "إذ", "persons": ["نافع"]}, {"ramz": "شذا", "persons": ["روح"]}, {"ramz": "حبر", "persons": ["ابن كثير", "أبو عمرو"]}, {"ramz": "صافى", "persons": ["شعبة"], "khulf": true}, {"ramz": "ليا", "persons": ["هشام"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 876, 'خُلْفٌ رَوَى نَلْ مِنْ ظُبىً وَاخْتَلَسَا', 'بِالْخُلْفِ حُطْ بَدْرًا وَسَكِنْ بَخَسَا', '[{"ramz": "روى", "persons": ["الكسائي", "خلف"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "من", "persons": ["ابن ذكوان"]}, {"ramz": "ظبى", "persons": ["يعقوب"]}, {"ramz": "حط", "persons": ["أبو عمرو"], "khulf": true}, {"ramz": "بدرا", "persons": ["قالون"]}, {"ramz": "بخسا", "persons": ["قالون"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 877, 'بِالْخُلْفِ فِى ثَبْتٍ وَخَفَّفُوا فِنَا', 'وَفَاكِهُونَ فَاكِهِينُ اقْصُرْ ثَنَا', '[{"ramz": "فى", "persons": ["حمزة"]}, {"ramz": "ثبت", "persons": ["أبو جعفر"]}, {"ramz": "فنا", "persons": ["حمزة"]}, {"ramz": "ثنا", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 878, 'تَطْفِيفُ كَوْنُ الْخُلْفِ عَنْ ثَرًا ظُلَلْ', 'لِلْكَسْرِ ضُمَّ وَاقْصُرُوا شَفَا جُبُلْ', '[{"ramz": "كون", "persons": ["ابن عامر"], "khulf": true}, {"ramz": "عن", "persons": ["حفص"]}, {"ramz": "ثرا", "persons": ["أبو جعفر"]}, {"ramz": "ظلل", "persons": ["يعقوب"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 879, 'فِى كَسْرِ ضَمَّيْهِ مَدًا نَلْ وَاشْدُدَا', 'لَهُمْ وَرَوْحٍ ضَمُّهُ اسْكِنْ كَمْ حَدَا', '[{"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "حدا", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 880, 'نَنْكُسْهُ ضُمَّ حَرِّكِ اشْدُدْ كَسْرَ ضَمْ', 'نَلْ فُزْ لِيُنْذِرَ الخِطَابُ ظَلَّ عَمْ', '[{"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "فز", "persons": ["حمزة"]}, {"ramz": "ظل", "persons": ["يعقوب"]}, {"ramz": "عم", "persons": ["نافع", "أبو جعفر", "ابن عامر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 881, 'وَحَرْفَ الاَحْقَافِ لَهُمْ والْخُلْفُ هَلْ', 'بِقَادِرٍ يَقْدِرُ غُصْ الاحْقَافِ ظَلْ', '[{"ramz": "هل", "persons": ["البزي"], "khulf": true}, {"ramz": "غص", "persons": ["رويس"]}, {"ramz": "ظل", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 882, 'بِزيِنَةٍ نَوِّنْ فِدًا نَلْ بَعْدُ صِفْ', 'فَانْصِبْ وَثِقْلَيْ يَسْمَعُوا شَفَا عُرِفْ', '[{"ramz": "فدا", "persons": ["حمزة"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "صف", "persons": ["شعبة"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "عرف", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 883, 'عَجِبْتَ ضُمَّ التَّا شَفَا اسْكِنْ أَوَ عَمْ', 'لاَ أَزْرَقٌ مَعًا يَرِفُّوا فُزْ بِضَمْ', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "عم", "persons": ["نافع", "أبو جعفر", "ابن عامر"]}, {"ramz": "فز", "persons": ["حمزة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 884, 'زَا يَنْزِفُونَ اكْسِرْ شَفَا الاُخْرَى كَفَا', 'مَاذَا تَرَى بِالضَّمِّ والكَسْرِ شَفَا', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "كفا", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 36:5:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:5:1') AND text = hafs_text('36:5:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:5:1'), hafs_text('36:5:1'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:tanzil'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:5:1') AND text = 'تَنزِيلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:5:1'), 'تَنزِيلُ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:tanzil'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 873);

-- 36:14:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:14:6') AND text = hafs_text('36:14:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:14:6'), hafs_text('36:14:6'), 'farsh', NULL, true, 'بتشديد الزاي الأولى' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:azzazna'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:14:6') AND text = 'فَعَزَزۡنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:14:6'), 'فَعَزَزۡنَا', 'farsh', NULL, false, 'بتخفيف الزاي الأولى' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:azzazna'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 873);

-- 36:19:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:19:4') AND text = hafs_text('36:19:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:19:4'), hafs_text('36:19:4'), 'farsh', NULL, true, 'بكسر الهمزة الثانية' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:ain'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:19:4') AND text = 'أَأَن' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:19:4'), 'أَأَن', 'farsh', NULL, false, 'بفتح الهمزة الثانية مع تسهيلها والإدخال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:ain'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 873);

-- 36:19:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:19:5') AND text = hafs_text('36:19:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:19:5'), hafs_text('36:19:5'), 'farsh', NULL, true, 'بتشديد الكاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:dhukkirtum'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:19:5') AND text = 'ذُكِرۡتُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:19:5'), 'ذُكِرۡتُم', 'farsh', NULL, false, 'بتخفيف الكاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:dhukkirtum'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 873);

-- 36:29:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:29:4') AND text = hafs_text('36:29:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:29:4'), hafs_text('36:29:4'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:sayha'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:29:4') AND text = 'صَيۡحَةࣱ وَٰحِدَةࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:29:4'), 'صَيۡحَةࣱ وَٰحِدَةࣱ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:sayha'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 874);

-- 36:29:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:29:5') AND text = hafs_text('36:29:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:29:5'), hafs_text('36:29:5'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:sayha'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:29:5') AND text = 'صَيۡحَةࣱ وَٰحِدَةࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:29:5'), 'صَيۡحَةࣱ وَٰحِدَةࣱ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:sayha'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 874);

-- 36:53:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:53:4') AND text = hafs_text('36:53:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:53:4'), hafs_text('36:53:4'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:sayha'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:53:4') AND text = 'صَيۡحَةࣱ وَٰحِدَةࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:53:4'), 'صَيۡحَةࣱ وَٰحِدَةࣱ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:sayha'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 874);

-- 36:53:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:53:5') AND text = hafs_text('36:53:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:53:5'), hafs_text('36:53:5'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:sayha'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:53:5') AND text = 'صَيۡحَةࣱ وَٰحِدَةࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:53:5'), 'صَيۡحَةࣱ وَٰحِدَةࣱ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:sayha'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 874);

-- 36:35:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:35:5') AND text = hafs_text('36:35:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:35:5'), hafs_text('36:35:5'), 'farsh', NULL, true, 'بإثبات الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:amilat'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:35:5') AND text = 'عَمِلَتۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:35:5'), 'عَمِلَتۡ', 'farsh', NULL, false, 'بحذف الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:amilat'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 874);

-- 36:39:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:39:1') AND text = hafs_text('36:39:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:39:1'), hafs_text('36:39:1'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:qamar'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:39:1') AND text = 'وَٱلۡقَمَرُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:39:1'), 'وَٱلۡقَمَرُ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:qamar'), '2', '353', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 875);

-- 36:49:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:49:8') AND text = hafs_text('36:49:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:49:8'), hafs_text('36:49:8'), 'farsh', NULL, true, 'بكسر الخاء وتشديد الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yakhissimun'), '2', '353-354', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الداجوني، ولأبي بكر من رواية العليمي ورواية المغاربة عن يحيى بن آدم'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية الداجوني، ولأبي بكر من رواية العليمي ورواية المغاربة عن يحيى بن آدم'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لهشام من رواية الداجوني، ولأبي بكر من رواية العليمي ورواية المغاربة عن يحيى بن آدم'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لهشام من رواية الداجوني، ولأبي بكر من رواية العليمي ورواية المغاربة عن يحيى بن آدم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني، ولأبي بكر من رواية العليمي ورواية المغاربة عن يحيى بن آدم'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني، ولأبي بكر من رواية العليمي ورواية المغاربة عن يحيى بن آدم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني، ولأبي بكر من رواية العليمي ورواية المغاربة عن يحيى بن آدم'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:49:8') AND text = 'يَخَصِّمُونَ' AND is_hafs = false AND description = 'بفتح الخاء وتشديد الصاد' ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:49:8'), 'يَخَصِّمُونَ', 'farsh', NULL, false, 'بفتح الخاء وتشديد الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yakhissimun'), '2', '353-354', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'لقالون عند ابن بليمة وغيره، ولأبي عمرو عند العراقيين، ولهشام من رواية الحلواني'::text),
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, false, 'لقالون عند ابن بليمة وغيره، ولأبي عمرو عند العراقيين، ولهشام من رواية الحلواني'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لقالون عند ابن بليمة وغيره، ولأبي عمرو عند العراقيين، ولهشام من رواية الحلواني'::text),
         (person('الدوري'), riwaya('أبو عمرو', 'الدوري'), NULL::int, true, 'لقالون عند ابن بليمة وغيره، ولأبي عمرو عند العراقيين، ولهشام من رواية الحلواني'::text),
         (person('السوسي'), riwaya('أبو عمرو', 'السوسي'), NULL::int, true, 'لقالون عند ابن بليمة وغيره، ولأبي عمرو عند العراقيين، ولهشام من رواية الحلواني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لقالون عند ابن بليمة وغيره، ولأبي عمرو عند العراقيين، ولهشام من رواية الحلواني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 875) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 876) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 877);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:49:8') AND text = 'يَخَصِّمُونَ' AND is_hafs = false AND description = 'باختلاس فتحة الخاء وتشديد الصاد' ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:49:8'), 'يَخَصِّمُونَ', 'farsh', NULL, false, 'باختلاس فتحة الخاء وتشديد الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yakhissimun'), '2', '353-354', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'لقالون عند الشاطبي وأكثر المغاربة، ولأبي عمرو عند المغاربة'::text),
         (person('الدوري'), riwaya('أبو عمرو', 'الدوري'), NULL::int, true, 'لقالون عند الشاطبي وأكثر المغاربة، ولأبي عمرو عند المغاربة'::text),
         (person('السوسي'), riwaya('أبو عمرو', 'السوسي'), NULL::int, true, 'لقالون عند الشاطبي وأكثر المغاربة، ولأبي عمرو عند المغاربة'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 875) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 876) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 877);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:49:8') AND text = 'يَخۡصِّمُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:49:8'), 'يَخۡصِّمُونَ', 'farsh', NULL, false, 'بإسكان الخاء وتشديد الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yakhissimun'), '2', '353-354', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, true, 'لقالون عند الداني في جامع البيان والعراقيين'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لقالون عند الداني في جامع البيان والعراقيين'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 875) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 876) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 877);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:49:8') AND text = 'يَخۡصِمُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:49:8'), 'يَخۡصِمُونَ', 'farsh', NULL, false, 'بإسكان الخاء وتخفيف الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yakhissimun'), '2', '353-354', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 875) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 876) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 877);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:49:8') AND text = 'يِخِصِّمُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:49:8'), 'يِخِصِّمُونَ', 'farsh', NULL, false, 'بكسر الياء والخاء وتشديد الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yakhissimun'), '2', '353-354', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لأبي بكر من رواية العراقيين عن يحيى بن آدم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 875) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 876) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 877);

-- 36:55:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:55:7') AND text = hafs_text('36:55:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:55:7'), hafs_text('36:55:7'), 'farsh', NULL, true, 'بالألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:fakihun'), '2', '354-355', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:55:7') AND text = 'فَكِهُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:55:7'), 'فَكِهُونَ', 'farsh', NULL, false, 'بحذف الألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:fakihun'), '2', '354-355', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 877) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 878);

-- 44:27:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:27:4') AND text = hafs_text('44:27:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:27:4'), hafs_text('44:27:4'), 'farsh', NULL, true, 'بالألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:fakihun'), '2', '354-355', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:27:4') AND text = 'فَكِهِينَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:27:4'), 'فَكِهِينَ', 'farsh', NULL, false, 'بحذف الألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:fakihun'), '2', '354-355', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 877) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 878);

-- 52:18:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:18:1') AND text = hafs_text('52:18:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:18:1'), hafs_text('52:18:1'), 'farsh', NULL, true, 'بالألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:fakihun'), '2', '354-355', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:18:1') AND text = 'فَكِهِينَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:18:1'), 'فَكِهِينَ', 'farsh', NULL, false, 'بحذف الألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:fakihun'), '2', '354-355', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 877) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 878);

-- 83:31:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('83:31:6') AND text = hafs_text('83:31:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('83:31:6'), hafs_text('83:31:6'), 'farsh', NULL, true, 'بحذف الألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:fakihun'), '2', '354-355', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لابن ذكوان من رواية الرملي عن الصوري والشذائي عن ابن الأخرم عن الأخفش، ولهشام من رواية أبي العلاء عن الداجوني'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية الرملي عن الصوري والشذائي عن ابن الأخرم عن الأخفش، ولهشام من رواية أبي العلاء عن الداجوني'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لابن ذكوان من رواية الرملي عن الصوري والشذائي عن ابن الأخرم عن الأخفش، ولهشام من رواية أبي العلاء عن الداجوني'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الرملي عن الصوري والشذائي عن ابن الأخرم عن الأخفش، ولهشام من رواية أبي العلاء عن الداجوني'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('83:31:6') AND text = 'فَٰكِهِينَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('83:31:6'), 'فَٰكِهِينَ', 'farsh', NULL, false, 'بالألف بعد الفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:fakihun'), '2', '354-355', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية المطوعي عن الصوري والأخفش، ولهشام من رواية الحلواني وسائر أصحاب الداجوني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 877) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 878);

-- 36:56:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:56:4') AND text = hafs_text('36:56:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:56:4'), hafs_text('36:56:4'), 'farsh', NULL, true, 'بكسر الظاء وألف بعد اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:zilal'), '2', '355', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:56:4') AND text = 'ظُلَلٍ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:56:4'), 'ظُلَلٍ', 'farsh', NULL, false, 'بضم الظاء وحذف الألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:zilal'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 878);

-- 36:62:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:62:4') AND text = hafs_text('36:62:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:62:4'), hafs_text('36:62:4'), 'farsh', NULL, true, 'بكسر الجيم والباء وتشديد اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:jibill'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:62:4') AND text = 'جُبُلࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:62:4'), 'جُبُلࣰا', 'farsh', NULL, false, 'بضم الجيم والباء وتخفيف اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:jibill'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 878) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 879);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:62:4') AND text = 'جُبۡلࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:62:4'), 'جُبۡلࣰا', 'farsh', NULL, false, 'بضم الجيم وإسكان الباء وتخفيف اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:jibill'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 878) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 879);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:62:4') AND text = 'جُبُلࣰّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:62:4'), 'جُبُلࣰّا', 'farsh', NULL, false, 'بضم الجيم والباء وتشديد اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:jibill'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 878) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 879);

-- 36:70:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:70:1') AND text = hafs_text('36:70:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:70:1'), hafs_text('36:70:1'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:linudhir'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:70:1') AND text = 'لِّتُنذِرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:70:1'), 'لِّتُنذِرَ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:linudhir'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 880) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 881);

-- 36:81:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:81:6') AND text = hafs_text('36:81:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:81:6'), hafs_text('36:81:6'), 'farsh', NULL, true, 'بالباء وألف بعد القاف وكسر الراء منونة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:qadir'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:81:6') AND text = 'يَقۡدِرُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:81:6'), 'يَقۡدِرُ', 'farsh', NULL, false, 'بالياء المفتوحة وإسكان القاف وضم الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:qadir'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 881);

-- 46:33:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:33:12') AND text = hafs_text('46:33:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:33:12'), hafs_text('46:33:12'), 'farsh', NULL, true, 'بالباء اسم فاعل' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:qadir'), '2', '355', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:33:12') AND text = 'يَقۡدِرُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:33:12'), 'يَقۡدِرُ', 'farsh', NULL, false, 'بالياء فعلًا مضارعًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:qadir'), '2', '355', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 881);

-- 37:8:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:8:2') AND text = hafs_text('37:8:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:8:2'), hafs_text('37:8:2'), 'farsh', NULL, true, 'بتشديد السين والميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yassammaun'), '2', '356', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:8:2') AND text = 'يَسۡمَعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:8:2'), 'يَسۡمَعُونَ', 'farsh', NULL, false, 'بإسكان السين وتخفيف الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yassammaun'), '2', '356', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 882);

-- 37:12:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:12:2') AND text = hafs_text('37:12:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:12:2'), hafs_text('37:12:2'), 'farsh', NULL, true, 'بفتح التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:ajibta'), '2', '356', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:12:2') AND text = 'عَجِبۡتُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:12:2'), 'عَجِبۡتُ', 'farsh', NULL, false, 'بضم التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:ajibta'), '2', '356', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 883);

-- 37:17:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:17:1') AND text = hafs_text('37:17:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:17:1'), hafs_text('37:17:1'), 'farsh', NULL, true, 'بفتح الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:aw'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, true, 'لورش من رواية الأزرق'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:17:1') AND text = 'أَوۡ ءَابَآؤُنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:17:1'), 'أَوۡ ءَابَآؤُنَا', 'farsh', NULL, false, 'بإسكان الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:aw'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, false, 'لورش من رواية الأصبهاني مع نقل حركة الهمزة إلى الواو'::text),
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, true, 'لورش من رواية الأصبهاني مع نقل حركة الهمزة إلى الواو'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لورش من رواية الأصبهاني مع نقل حركة الهمزة إلى الواو'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لورش من رواية الأصبهاني مع نقل حركة الهمزة إلى الواو'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 883);

-- 56:48:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:48:1') AND text = hafs_text('56:48:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:48:1'), hafs_text('56:48:1'), 'farsh', NULL, true, 'بفتح الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:aw'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, true, 'لورش من رواية الأزرق'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:48:1') AND text = 'أَوۡ ءَابَآؤُنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:48:1'), 'أَوۡ ءَابَآؤُنَا', 'farsh', NULL, false, 'بإسكان الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:aw'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, false, 'لورش من رواية الأصبهاني مع نقل حركة الهمزة إلى الواو'::text),
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, true, 'لورش من رواية الأصبهاني مع نقل حركة الهمزة إلى الواو'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لورش من رواية الأصبهاني مع نقل حركة الهمزة إلى الواو'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لورش من رواية الأصبهاني مع نقل حركة الهمزة إلى الواو'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 883);

-- 37:47:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:47:7') AND text = hafs_text('37:47:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:47:7'), hafs_text('37:47:7'), 'farsh', NULL, true, 'بفتح الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yunzafun'), '2', '357', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:47:7') AND text = 'يُنزِفُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:47:7'), 'يُنزِفُونَ', 'farsh', NULL, false, 'بكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yunzafun'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 884);

-- 56:19:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:19:5') AND text = hafs_text('56:19:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:19:5'), hafs_text('56:19:5'), 'farsh', NULL, true, 'بكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yunzafun'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:19:5') AND text = 'يُنزَفُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:19:5'), 'يُنزَفُونَ', 'farsh', NULL, false, 'بفتح الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yunzafun'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 884);

-- 37:94:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:94:3') AND text = hafs_text('37:94:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:94:3'), hafs_text('37:94:3'), 'farsh', NULL, true, 'بفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yaziffun'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:94:3') AND text = 'يُزِفُّونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:94:3'), 'يُزِفُّونَ', 'farsh', NULL, false, 'بضم الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:yaziffun'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 883) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 884);

-- 37:102:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:102:15') AND text = hafs_text('37:102:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:102:15'), hafs_text('37:102:15'), 'farsh', NULL, true, 'بفتح التاء والراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:madha_tara'), '2', '357', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:102:15') AND text = 'تُرِي' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:102:15'), 'تُرِي', 'farsh', NULL, false, 'بضم التاء وكسر الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '240_nashr_yasin_saffat:madha_tara'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 884);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '240_nashr_yasin_saffat:%';
