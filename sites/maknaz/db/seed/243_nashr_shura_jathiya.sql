-- مولَّد بـ scripts/gen_farsh.py من data/farsh/243_nashr_shura_jathiya.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (٤٤): الشورى والزخرف والدخان والجاثية
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '367', '(وَاخْتَلَفُوا) فِي: يُوحِي إِلَيْكَ فَقَرَأَ ابْنُ كَثِيرٍ بِفَتْحِ الْحَاءِ عَلَى التَّجْهِيلِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا عَلَى التَّسْمِيَةِ', '243_nashr_shura_jathiya:yuha');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '367', '(وَاخْتَلَفُوا) فِي: مَا تَفْعَلُونَ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِالْخِطَابِ. وَاخْتُلِفَ عَنْ رُوَيْسٍ، فَرَوَى عَنْهُ أَبُو الطَّيِّبِ الْخِلَافَ كَذَلِكَ، وَرَوَى غَيْرُهُ الْغَيْبَ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '243_nashr_shura_jathiya:tafalun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '367', '(وَاخْتَلَفُوا) فِي: فَبِمَا كَسَبَتْ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ بِمَا بِغَيْرِ فَاءٍ قَبْلَ الْبَاءِ ... وَقَرَأَ الْبَاقُونَ بِالْفَاءِ', '243_nashr_shura_jathiya:bima');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '367', '(وَاخْتَلَفُوا) فِي: وَيَعْلَمَ الَّذِينَ فَقَرَأَ ابْنُ عَامِرٍ وَالْمَدَنِيَّانِ بِرَفْعِ الْمِيمِ، وَقَرَأَ الْبَاقُونَ بِنَصْبِهَا', '243_nashr_shura_jathiya:yalam');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '367-368', '(وَاخْتَلَفُوا) فِي: كَبَائِرَ الْإِثْمِ هُنَا وَالنَّجْمِ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ، (كَبِيرَ) بِكَسْرِ الْبَاءِ مِنْ غَيْرِ أَلِفٍ، وَلَا هَمْزَةٍ، عَلَى التَّوْحِيدِ فِي الْمَوْضِعَيْنِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْبَاءِ وَأَلِفٍ، وَهَمْزَةٍ مَكْسُورَةٍ بَعْدَهَا فِيهِمَا عَلَى الْجَمْعِ', '243_nashr_shura_jathiya:kabair');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '368', '(وَاخْتَلَفُوا) فِي: أَوْ يُرْسِلَ، فَيُوحِيَ فَقَرَأَ نَافِعٌ بِرَفْعِ اللَّامِ، وَإِسْكَانِ الْيَاءِ. وَاخْتُلِفَ عَنِ ابْنِ ذَكْوَانَ، فَرَوَى عَنِ الصُّورِيِّ عَنْ طَرِيقِ الرَّمْلِيِّ كَذَلِكَ ... وَاسْتَثْنَى ابْنُ عَتَّابٍ وَالنَّجَّارُ وَالسُّلَمِيُّ وَالْبَزِّيُّ كُلُّهُمْ عَنِ الْأَخْفَشِ فَجَعَلَهُمْ كَالصُّورِيِّ ... وَرَوَى عَنْهُ الْأَخْفَشُ مِنْ سَائِرِ طُرُقِهِ، وَالْمُطَّوِّعِيُّ عَنِ الصُّورِيِّ بِنَصْبِ اللَّامِ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '243_nashr_shura_jathiya:yursil');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '368', '(وَاخْتَلَفُوا) فِي: أَنْ كُنْتُمْ فَقَرَأَ الْمَدَنِيَّانِ، وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِكَسْرِ الْهَمْزَةِ. وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '243_nashr_shura_jathiya:in');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '368', '(وَاخْتَلَفُوا) فِي: يُنَشَّأُ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِضَمِّ الْيَاءِ وَفَتْحِ النُّونِ وَتَشْدِيدِ الشِّينِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْيَاءِ، وَإِسْكَانِ النُّونِ وَتَخْفِيفِ الشِّيِنِ', '243_nashr_shura_jathiya:yunashsha');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '368', '(وَاخْتَلَفُوا) فِي: عِبَادُ الرَّحْمَنِ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ كَثِيرٍ وَابْنُ عَامِرٍ وَيَعْقُوبُ (عِنْدَ) بِالنُّونِ سَاكِنَةً وَفَتْحِ الدَّالِ مِنْ غَيْرِ أَلِفٍ عَلَى أَنَّهُ ظَرْفٌ. وَقَرَأَ الْبَاقُونَ بِالْبَاءِ وَأَلِفٍ بَعْدَهَا وَرَفْعِ الدَّالِ، جَمْعُ عَبْدٍ', '243_nashr_shura_jathiya:ibad');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '368-369', '(وَاخْتَلَفُوا) فِي: أَشَهِدُوا فَقَرَأَهَ الْمَدَنِيَّانِ (أَأُشْهِدُوا) بِهَمْزَتَيْنِ الْأُولَى مَفْتُوحَةٌ وَالثَّانِيَةُ مَضْمُومَةٌ مُسَهَّلَةٌ ... وَقَرَأَ الْبَاقُونَ بِهَمْزَةٍ وَاحِدَةٍ مَفْتُوحَةٍ وَفَتْحِ الشِّينَ', '243_nashr_shura_jathiya:ashhidu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '369', '(وَاخْتَلَفُوا) فِي: (قُلْ أَوَلَوْ) فَقَرَأَ ابْنُ عَامِرٍ وَحَفْصٌ قَالَ عَلَى الْخَبَرِ، وَقَرَأَ الْبَاقُونَ (قُلْ) عَلَى الْأَمْرِ', '243_nashr_shura_jathiya:qul');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '369', '(وَاخْتَلَفُوا) فِي: أَوَلَوْ جِئْتُكُمْ فَقَرَأَ أَبُو جَعْفَرٍ (جِئْنَاكُمْ) بِنُونٍ وَأَلِفٍ عَلَى الْجَمْعِ ... وَقَرَأَ الْبَاقُونَ بِالتَّاءِ مَضْمُومَةً عَلَى التَّوْحِيدِ', '243_nashr_shura_jathiya:jitukum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '369', '(وَاخْتَلَفُوا) فِي: سُقُفًا فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو عَمْرٍو وَأَبُو جَعْفَرٍ بِفَتْحِ السِّينِ، وَإِسْكَانِ الْقَافِ، وَقَرَأَ الْبَاقُونَ بِضَمِّهَا', '243_nashr_shura_jathiya:suquf');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '369', '(وَاخْتَلَفُوا) فِي: نُقَيِّضْ لَهُ فَقَرَأَ يَعْقُوبُ بِالْيَاءِ، وَاخْتُلِفَ عَنْ أَبِي بَكْرٍ، فَرَوَى عَنْهُ الْعُلَيْمِيُّ كَذَلِكَ، وَكَذَا رَوَى خَلَفٌ عَنْ يَحْيَى ... وَرَوَى يَحْيَى مِنْ سَائِرِ طُرُقِهِ بِالنُّونِ، وَكَذَا رَوَى سَائِرُ الرُّوَاةِ عَنْ أَبِي بَكْرٍ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '243_nashr_shura_jathiya:nuqayyid');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '369', '(وَاخْتَلَفُوا) فِي: حَتَّى إِذَا جَاءَنَا فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ كَثِيرٍ وَابْنُ عَامِرٍ وَأَبُو بَكْرٍ بِأَلِفٍ بَعْدَ هَمْزَةٍ عَلَى التَّثْنِيَةِ، وَقَرَأَ الْبَاقُونَ بِغَيْرِ أَلِفٍ عَلَى التَّوْحِيدِ', '243_nashr_shura_jathiya:jaana');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '369', '(وَاخْتَلَفُوا) فِي: أَسْوِرَةٌ فَقَرَأَ يَعْقُوبُ وَحَفْصٌ أَسْوِرَةٌ بِإِسْكَانِ السِّينِ مِنْ غَيْرِ أَلِفٍ ... وَكَذَلِكَ قَرَأَ الْبَاقُونَ', '243_nashr_shura_jathiya:aswira');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '369', '(وَاخْتَلَفُوا) فِي: سَلَفًا فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ بِضَمِّ السِّينِ وَاللَّامِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '243_nashr_shura_jathiya:salaf');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '369', '(وَاخْتَلَفُوا) فِي: يَصِدُّونَ فَقَرَأَ ابْنُ كَثِيرٍ، وَالْبَصْرِيَّانِ، وَعَاصِمٌ وَحَمْزَةُ بِكَسْرِ الصَّادِ، وَقَرَأَ الْبَاقُونَ بِضَمِّهَا', '243_nashr_shura_jathiya:yasiddun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '370', '(وَاخْتَلَفُوا) فِي: تَشْتَهِيهِ الْأَنْفُسُ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ وَحَفْصٌ تَشْتَهِيهِ بِزِيَادَةِ هَاءِ ضَمِيرِ مُذَكَّرٍ بَعْدَ الْيَاءِ ... وَقَرَأَ الْبَاقُونَ بِحَذْفِ الْهَاءِ', '243_nashr_shura_jathiya:tashtahi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '370', '(وَاخْتَلَفُوا) فِي: يُلَاقُوا هُنَا وَالطُّورِ وَالْمَعَارِجِ، فَقَرَأَ أَبُو جَعْفَرٍ بِفَتْحِ الْيَاءِ، وَإِسْكَانِ اللَّامِ وَفَتْحِ الْقَافِ مِنْ غَيْرِ أَلِفٍ قَبْلَهَا فِي الثَّلَاثَةِ، وَقَرَأَ الْبَاقُونَ بِضَمِّ الْيَاءِ وَفَتْحِ اللَّامِ وَأَلِفٍ بَعْدَهَا وَضَمِّ الْقَافِ فِيهِنَّ', '243_nashr_shura_jathiya:yulaqu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '370', '(وَاخْتَلَفُوا) فِي: وَإِلَيْهِ يُرْجَعُونَ فَقَرَأَ ابْنُ كَثِيرٍ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَرُوَيْسٌ بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ وَيَعْقُوبُ عَلَى أَصْلِهِ فِي فَتْحِ حَرْفِ الْمُضَارَعَةِ وَكَسْرِ الْجِيمِ', '243_nashr_shura_jathiya:yurjaun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '370', '(وَاخْتَلَفُوا) فِي: وَقِيلِهِ فَقَرَأَ حَمْزَةُ وَعَاصِمٌ بِخَفْضِ اللَّامِ وَكَسْرِ الْهَاءِ، وَقَرَأَ الْبَاقُونَ بِنَصْبِ اللَّامِ وَضَمِّ الْهَاءِ', '243_nashr_shura_jathiya:qilihi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '370', '(وَاخْتَلَفُوا) فِي: فَسَوْفَ يَعْلَمُونَ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ بِالْخِطَابِ، وَقَرَأَ الْبَاقُونَ بِالْغَيْبِ', '243_nashr_shura_jathiya:fasawfa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '371', '(وَاخْتَلَفُوا) فِي: رَبِّ السَّمَاوَاتِ فَقَرَأَ الْكُوفِيُّونَ بِخَفْضِ الْبَاءِ، وَقَرَأَ الْبَاقُونَ بِرَفْعِهَا', '243_nashr_shura_jathiya:rabb');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '371', '(وَاخْتَلَفُوا) فِي: كَالْمُهْلِ يَغْلِي فَقَرَأَ ابْنُ كَثِيرٍ وَحَفْصٌ وَرُوَيْسٌ بِالْيَاءِ عَلَى التَّذْكِيرِ، وَقَرَأَ الْبَاقُونَ بِالتَّاءِ عَلَى التَّأْنِيثِ', '243_nashr_shura_jathiya:yaghli');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '371', '(وَاخْتَلَفُوا) فِي: فَاعْتِلُوهُ فَقَرَأَ نَافِعٌ وَابْنُ كَثِيرٍ وَابْنُ عَامِرٍ وَيَعْقُوبُ بِضَمِّ التَّاءِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '243_nashr_shura_jathiya:fatilu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '371', '(وَاخْتَلَفُوا) فِي: ذُقْ إِنَّكَ فَقَرَأَ الْكِسَائِيُّ بِفَتْحِ الْهَمْزَةِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '243_nashr_shura_jathiya:dhuq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '371', '(وَاخْتَلَفُوا) فِي: مَقَامٍ أَمِينٍ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ مَقَامٍ بِضَمِّ الْمِيمِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '243_nashr_shura_jathiya:maqam');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '371', '(وَاخْتَلَفُوا) فِي: آيَاتٌ لِقَوْمٍ فِي الْمَوْضِعَيْنِ، فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَيَعْقُوبُ بِكَسْرِ التَّاءِ فِيهِمَا، وَقَرَأَهُمَا الْبَاقُونَ بِالرَّفْعِ', '243_nashr_shura_jathiya:ayat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '371-372', '(وَاخْتَلَفُوا) فِي: وَآيَاتِهِ يُؤْمِنُونَ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ كَثِيرٍ وَأَبُو عَمْرٍو وَرَوْحٌ وَحَفْصٌ بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '243_nashr_shura_jathiya:yuminun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '372', '(وَاخْتَلَفُوا) فِي: لِيَجْزِيَ قَوْمًا فَقَرَأَ ابْنُ عَامِرٍ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِالنُّونِ، وَقَرَأَ الْبَاقُونَ بِالْيَاءِ، وَقَرَأَ أَبُو جَعْفَرٍ بِضَمِّ الْيَاءِ وَفَتْحِ الزَّايِ مُجَهَّلًا', '243_nashr_shura_jathiya:liyajzi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '372', '(وَاخْتَلَفُوا) فِي: سَوَاءً مَحْيَاهُمْ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِالنَّصْبِ، وَقَرَأَ الْبَاقُونَ بِالرَّفْعِ', '243_nashr_shura_jathiya:sawa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '372', '(وَاخْتَلَفُوا) فِي: غِشَاوَةً فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ، (غَشْوَةٌ) بِفَتْحِ الْغَيْنِ، وَإِسْكَانِ الشِّينِ مِنْ غَيْرِ أَلِفٍ. وَقَرَأَ الْبَاقُونَ بِكَسْرِ الْغَيْنِ وَفَتْحِ الشِّينِ وَأَلِفٍ بَعْدَهَا', '243_nashr_shura_jathiya:ghishawa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '372', '(وَاخْتَلَفُوا) فِي: كُلُّ أُمَّةٍ تُدْعَى فَقَرَأَ يَعْقُوبُ بِنَصْبِ اللَّامِ، وَقَرَأَ الْبَاقُونَ بِرَفْعِهَا', '243_nashr_shura_jathiya:kull');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '372', '(وَاخْتَلَفُوا) فِي: وَالسَّاعَةُ لَا رَيْبَ فِيهَا فَقَرَأَ حَمْزَةُ بِنَصْبِ السَّاعَةِ، وَقَرَأَ الْبَاقُونَ بِرَفْعِهَا', '243_nashr_shura_jathiya:saa');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 795, 'سَوَاءً انْصِبْ رَفْعَ عِلْمِ الجَاثِيَهْ', 'صَحْبٌ لِيُوفُوا حَرِّكِ اشْدُدْ صَافِيَهْ', '[{"ramz": "علم", "persons": ["حفص"]}, {"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "صافيه", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 855, 'مَقَامَ ضُمَّ عُدْ دُخَانُ الثَّانِ عَمْ', 'وَقَصْرُ آتَوْهَا مَدًا مِنْ خُلْفِ دُمْ', '[{"ramz": "عد", "persons": ["حفص"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "من", "persons": ["ابن ذكوان"], "khulf": true}, {"ramz": "دم", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 902, 'أَعْدَاءُ عَنْ غَيْرِهِمَا اجْمَعْ ثَمَرَتْ', 'عَمَّ عُلًا وَحَاءَ يُوحَى فُتِحَتْ', '[{"ramz": "عن", "persons": ["حفص"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "علا", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 903, 'دُمًا وخَاطِبْ يَفْعَلوُ صَحْبٌ غَمَا', 'خُلْفٌ بِمَا فِي فَبِمَا مَعْ يَعْلَمَا', '[{"ramz": "دما", "persons": ["ابن كثير"]}, {"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "غما", "persons": ["رويس"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 904, 'بِالرَّفْعِ عَمَّ وَكَبَائِرَ مَعَا', 'كَبِيرَ رُمْ فَتىً وَيُرْسِلَ ارْفَعَا', '[{"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "رم", "persons": ["الكسائي"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 905, 'يُوحِي فَسَكِّنْ مَازَ خُلْفًا أَنْصِفَا', 'أَنْ كُنْتُمُ بِكَسْرَةٍ مَدًا شَفَا', '[{"ramz": "ماز", "persons": ["ابن ذكوان"], "khulf": true}, {"ramz": "أنصفا", "persons": ["نافع"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 906, 'وَيَنْشَأُ الضَّمُّ وَثِقْلٌ عَنْ شَفَا', 'عِبَادِ فىِ عِنْدَ بِرَفْعٍ حُزْ كَفَا', '[{"ramz": "عن", "persons": ["حفص"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "حز", "persons": ["أبو عمرو"]}, {"ramz": "كفا", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 907, 'أَشَهِدُوا اقْرَأْهُءَأُشْهِدُوا مَدَا', 'قُلْ قَالَ كَمْ عِلْمٍ وَجِئْنَا ثَمَدًا', '[{"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "علم", "persons": ["حفص"]}, {"ramz": "ثمدا", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 908, 'بِجِئْتُكُمْ وَسُقُفًا وَحِّدْ ثَبَا', 'حَبْرٍ وَلَمَّا اشْدُدْ لَدَا خُلْفٍ نَبَا', '[{"ramz": "ثبا", "persons": ["أبو جعفر"]}, {"ramz": "حبر", "persons": ["ابن كثير", "أبو عمرو"]}, {"ramz": "لدا", "persons": ["هشام"], "khulf": true}, {"ramz": "نبا", "persons": ["عاصم"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 909, 'فِى ذَا نُقَيِّضْ يَا صَدًا خُلْفٍ ظَهَرْ', 'وَجَاءَنَا امْدُدْ هَمْزَهُ صِفْ عَمَّ دَرْ', '[{"ramz": "في", "persons": ["حمزة"]}, {"ramz": "ذا", "persons": ["ابن جماز"]}, {"ramz": "صدا", "persons": ["شعبة"], "khulf": true}, {"ramz": "ظهر", "persons": ["يعقوب"]}, {"ramz": "صف", "persons": ["شعبة"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "در", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 910, 'أَسْوِرَةٌ سَكِّنْهُ وَاقْصُرْ عَنْ ظُلَمْ', 'وَسُلُفًا ضَمًّا رِضىً يَصُدُّ ضَمْ', '[{"ramz": "عن", "persons": ["حفص"]}, {"ramz": "ظلم", "persons": ["يعقوب"]}, {"ramz": "رضى", "persons": ["حمزة", "الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 911, 'كَسْرًا رَوَى عَمَّ وَتَشْتَهِيْهِ هَا', 'زِدْ عَمَّ عِلْمٍ وَيُلاَقُوا كُلُّهَا', '[{"ramz": "روى", "persons": ["الكسائي", "خلف"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "علم", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 912, 'يَلْقَوْا ثَنَا وَقِيْلِهِ اخْفِضْ فِى نَمُوا', 'وَيُرْجَعُوا دُمْ غِثْ شَفَا وَيَعْلَمُوا', '[{"ramz": "ثنا", "persons": ["أبو جعفر"]}, {"ramz": "في", "persons": ["حمزة"]}, {"ramz": "نموا", "persons": ["عاصم"]}, {"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "غث", "persons": ["رويس"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 913, 'حَقٌّ كَفَا رَبُّ السَّمَوَاتِ خَفَضْ', 'رَفْعًا كَفَى يَغْلِي دَنَا عِنْدَ غَرَضْ', '[{"ramz": "حق", "persons": ["ابن كثير", "أبو عمرو", "يعقوب"]}, {"ramz": "كفا", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "كفى", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "دنا", "persons": ["ابن كثير"]}, {"ramz": "عند", "persons": ["حفص"]}, {"ramz": "غرض", "persons": ["رويس"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 914, 'وَضُمَّ كَسْرَ فَاعْتِلُوا إِذْ كَمْ دَعَا', 'ظَهْرًا وَإِنَّكَ افْتَحُوا رُمْ وَمَعَا', '[{"ramz": "إذ", "persons": ["نافع"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "دعا", "persons": ["ابن كثير"]}, {"ramz": "ظهرا", "persons": ["يعقوب"]}, {"ramz": "رم", "persons": ["الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 915, 'آيَاتٌ اكْسِرْ ضَمَّ تَاءٍ فِى ظُبَا', 'رُضْ يُؤْمِنُونَ عَنْ شَذَا حِرْمٍ حَبَا', '[{"ramz": "في", "persons": ["حمزة"]}, {"ramz": "ظبا", "persons": ["يعقوب"]}, {"ramz": "رض", "persons": ["الكسائي"]}, {"ramz": "عن", "persons": ["حفص"]}, {"ramz": "شذا", "persons": ["روح"]}, {"ramz": "حرم", "persons": ["نافع", "ابن كثير", "أبو جعفر"]}, {"ramz": "حبا", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 916, 'لِنَجْزِيَ الْيَا نَلْ سَمَا ضُمَّ افْتَحَا', 'ثِقْ غَشْوَةَ افْتَحِ اقْصُرَنْ فَتىً رَحَا', '[{"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "سما", "persons": ["نافع", "ابن كثير", "أبو عمرو", "أبو جعفر", "يعقوب"]}, {"ramz": "ثق", "persons": ["أبو جعفر"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "رحا", "persons": ["الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 917, 'وَنَصْبُ رَفْعِ ثَانِ كُلَّ أُمَةٍ', 'ظِلٌّ وَوَالسَّاعَةُ غَيْرُ حَمْزَةِ', '[{"ramz": "ظل", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 42:3:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:3:2') AND text = hafs_text('42:3:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:3:2'), hafs_text('42:3:2'), 'farsh', NULL, true, 'بكسر الحاء وبعدها ياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yuha'), '2', '367', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:3:2') AND text = 'يُوحَىٰٓ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:3:2'), 'يُوحَىٰٓ', 'farsh', NULL, false, 'بفتح الحاء وبعدها ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yuha'), '2', '367', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 902) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 903);

-- 42:25:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:25:12') AND text = hafs_text('42:25:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:25:12'), hafs_text('42:25:12'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:tafalun'), '2', '367', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لرويس من رواية أبي الطيب'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لرويس من رواية أبي الطيب'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لرويس من رواية أبي الطيب'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'لرويس من رواية أبي الطيب'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لرويس من رواية أبي الطيب'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:25:12') AND text = 'يَفۡعَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:25:12'), 'يَفۡعَلُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:tafalun'), '2', '367', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لرويس من رواية غير أبي الطيب'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لرويس من رواية غير أبي الطيب'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لرويس من رواية غير أبي الطيب'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لرويس من رواية غير أبي الطيب'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'لرويس من رواية غير أبي الطيب'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لرويس من رواية غير أبي الطيب'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'لرويس من رواية غير أبي الطيب'::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, 'لرويس من رواية غير أبي الطيب'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 903);

-- 42:30:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:30:5') AND text = hafs_text('42:30:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:30:5'), hafs_text('42:30:5'), 'farsh', NULL, true, 'بالفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:bima'), '2', '367', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:30:5') AND text = 'بِمَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:30:5'), 'بِمَا', 'farsh', NULL, false, 'بغير فاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:bima'), '2', '367', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 903) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 904);

-- 42:35:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:35:1') AND text = hafs_text('42:35:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:35:1'), hafs_text('42:35:1'), 'farsh', NULL, true, 'بنصب الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yalam'), '2', '367', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:35:1') AND text = 'وَيَعۡلَمُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:35:1'), 'وَيَعۡلَمُ', 'farsh', NULL, false, 'برفع الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yalam'), '2', '367', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 903) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 904);

-- 42:37:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:37:3') AND text = hafs_text('42:37:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:37:3'), hafs_text('42:37:3'), 'farsh', NULL, true, 'بالجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:kabair'), '2', '367-368', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:37:3') AND text = 'كَبِيرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:37:3'), 'كَبِيرَ', 'farsh', NULL, false, 'بالإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:kabair'), '2', '367-368', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 904);

-- 53:32:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:32:3') AND text = hafs_text('53:32:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:32:3'), hafs_text('53:32:3'), 'farsh', NULL, true, 'بالجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:kabair'), '2', '367-368', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:32:3') AND text = 'كَبِيرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:32:3'), 'كَبِيرَ', 'farsh', NULL, false, 'بالإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:kabair'), '2', '367-368', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 904);

-- 42:51:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:51:14') AND text = hafs_text('42:51:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:51:14'), hafs_text('42:51:14'), 'farsh', NULL, true, 'بنصب اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yursil'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:51:14') AND text = 'يُرۡسِلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:51:14'), 'يُرۡسِلُ', 'farsh', NULL, false, 'برفع اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yursil'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الرملي عن الصوري، ومن رواية ابن عتاب والنجار والسلمي والبزي عن الأخفش'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية الرملي عن الصوري، ومن رواية ابن عتاب والنجار والسلمي والبزي عن الأخفش'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 904) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 905);

-- 42:51:16
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:51:16') AND text = hafs_text('42:51:16') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:51:16'), hafs_text('42:51:16'), 'farsh', NULL, true, 'بنصب الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yursil'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الأخفش من سائر طرقه والمطوعي عن الصوري'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('42:51:16') AND text = 'فَيُوحِي' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('42:51:16'), 'فَيُوحِي', 'farsh', NULL, false, 'بإسكان الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yursil'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الرملي عن الصوري، ومن رواية ابن عتاب والنجار والسلمي والبزي عن الأخفش'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية الرملي عن الصوري، ومن رواية ابن عتاب والنجار والسلمي والبزي عن الأخفش'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 904) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 905);

-- 43:5:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:5:5') AND text = hafs_text('43:5:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:5:5'), hafs_text('43:5:5'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:in'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:5:5') AND text = 'إِن' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:5:5'), 'إِن', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:in'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 905);

-- 43:18:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:18:2') AND text = hafs_text('43:18:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:18:2'), hafs_text('43:18:2'), 'farsh', NULL, true, 'بضم الياء وفتح النون وتشديد الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yunashsha'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:18:2') AND text = 'يَنشَؤُاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:18:2'), 'يَنشَؤُاْ', 'farsh', NULL, false, 'بفتح الياء وإسكان النون وتخفيف الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yunashsha'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 906);

-- 43:19:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:19:5') AND text = hafs_text('43:19:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:19:5'), hafs_text('43:19:5'), 'farsh', NULL, true, 'عباد بالباء والألف وضم الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ibad'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:19:5') AND text = 'عِندَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:19:5'), 'عِندَ', 'farsh', NULL, false, 'عند بالنون الساكنة وفتح الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ibad'), '2', '368', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 906);

-- 43:19:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:19:8') AND text = hafs_text('43:19:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:19:8'), hafs_text('43:19:8'), 'farsh', NULL, true, 'بهمزة واحدة مفتوحة وفتح الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ashhidu'), '2', '368-369', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:19:8') AND text = 'أَؤُشۡهِدُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:19:8'), 'أَؤُشۡهِدُواْ', 'farsh', NULL, false, 'بهمزتين الثانية مضمومة مسهلة وإسكان الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ashhidu'), '2', '368-369', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 907);

-- 43:24:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:24:1') AND text = hafs_text('43:24:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:24:1'), hafs_text('43:24:1'), 'farsh', NULL, true, 'قال فعلًا ماضيًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:qul'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:24:1') AND text = 'قُلۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:24:1'), 'قُلۡ', 'farsh', NULL, false, 'قل فعل أمر' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:qul'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 907);

-- 43:24:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:24:3') AND text = hafs_text('43:24:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:24:3'), hafs_text('43:24:3'), 'farsh', NULL, true, 'بتاء المتكلم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:jitukum'), '2', '369', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:24:3') AND text = 'جِئۡنَٰكُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:24:3'), 'جِئۡنَٰكُم', 'farsh', NULL, false, 'بنون وألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:jitukum'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 907) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 908);

-- 43:33:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:33:12') AND text = hafs_text('43:33:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:33:12'), hafs_text('43:33:12'), 'farsh', NULL, true, 'بضم السين والقاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:suquf'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:33:12') AND text = 'سَقۡفٗا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:33:12'), 'سَقۡفٗا', 'farsh', NULL, false, 'بفتح السين وإسكان القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:suquf'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 908);

-- 43:36:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:36:6') AND text = hafs_text('43:36:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:36:6'), hafs_text('43:36:6'), 'farsh', NULL, true, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:nuqayyid'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لشعبة من رواية يحيى من سائر طرقه وسائر الرواة عنه'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:36:6') AND text = 'يُقَيِّضۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:36:6'), 'يُقَيِّضۡ', 'farsh', NULL, false, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:nuqayyid'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لشعبة من رواية العليمي، ومن رواية خلف عن يحيى، والخياط عن شعيب عن يحيى'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لشعبة من رواية العليمي، ومن رواية خلف عن يحيى، والخياط عن شعيب عن يحيى'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 909);

-- 43:38:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:38:3') AND text = hafs_text('43:38:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:38:3'), hafs_text('43:38:3'), 'farsh', NULL, true, 'بغير ألف على الإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:jaana'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:38:3') AND text = 'جَآءَانَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:38:3'), 'جَآءَانَا', 'farsh', NULL, false, 'بألف بعد الهمزة على التثنية' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:jaana'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 909);

-- 43:53:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:53:4') AND text = hafs_text('43:53:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:53:4'), hafs_text('43:53:4'), 'farsh', NULL, true, 'بإسكان السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:aswira'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:53:4') AND text = 'أَسَٰوِرَةٞ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:53:4'), 'أَسَٰوِرَةٞ', 'farsh', NULL, false, 'بفتح السين وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:aswira'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 910);

-- 43:56:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:56:2') AND text = hafs_text('43:56:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:56:2'), hafs_text('43:56:2'), 'farsh', NULL, true, 'بفتح السين واللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:salaf'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:56:2') AND text = 'سُلُفٗا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:56:2'), 'سُلُفٗا', 'farsh', NULL, false, 'بضم السين واللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:salaf'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 910);

-- 43:57:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:57:9') AND text = hafs_text('43:57:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:57:9'), hafs_text('43:57:9'), 'farsh', NULL, true, 'بكسر الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yasiddun'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:57:9') AND text = 'يَصُدُّونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:57:9'), 'يَصُدُّونَ', 'farsh', NULL, false, 'بضم الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yasiddun'), '2', '369', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 910) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 911);

-- 43:71:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:71:9') AND text = hafs_text('43:71:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:71:9'), hafs_text('43:71:9'), 'farsh', NULL, true, 'بزيادة هاء الضمير' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:tashtahi'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:71:9') AND text = 'تَشۡتَهِي' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:71:9'), 'تَشۡتَهِي', 'farsh', NULL, false, 'بحذف الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:tashtahi'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 911);

-- 43:83:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:83:5') AND text = hafs_text('43:83:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:83:5'), hafs_text('43:83:5'), 'farsh', NULL, true, 'يُلاقوا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yulaqu'), '2', '370', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:83:5') AND text = 'يَلۡقَوۡاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:83:5'), 'يَلۡقَوۡاْ', 'farsh', NULL, false, 'يَلقَوا بفتح الياء وإسكان اللام وفتح القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yulaqu'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 911) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 912);

-- 52:45:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:45:3') AND text = hafs_text('52:45:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:45:3'), hafs_text('52:45:3'), 'farsh', NULL, true, 'يُلاقوا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yulaqu'), '2', '370', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:45:3') AND text = 'يَلۡقَوۡاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:45:3'), 'يَلۡقَوۡاْ', 'farsh', NULL, false, 'يَلقَوا بفتح الياء وإسكان اللام وفتح القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yulaqu'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 911) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 912);

-- 70:42:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:42:5') AND text = hafs_text('70:42:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:42:5'), hafs_text('70:42:5'), 'farsh', NULL, true, 'يُلاقوا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yulaqu'), '2', '370', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:42:5') AND text = 'يَلۡقَوۡاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:42:5'), 'يَلۡقَوۡاْ', 'farsh', NULL, false, 'يَلقَوا بفتح الياء وإسكان اللام وفتح القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yulaqu'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 911) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 912);

-- 43:85:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:85:13') AND text = hafs_text('43:85:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:85:13'), hafs_text('43:85:13'), 'farsh', NULL, true, 'بتاء الخطاب مضمومة وفتح الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yurjaun'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:85:13') AND text = 'يُرۡجَعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:85:13'), 'يُرۡجَعُونَ', 'farsh', NULL, false, 'بياء الغيب مضمومة وفتح الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yurjaun'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 912);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:85:13') AND text = 'يَرۡجِعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:85:13'), 'يَرۡجِعُونَ', 'farsh', NULL, false, 'بياء الغيب مفتوحة وكسر الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yurjaun'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 912);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:85:13') AND text = 'تَرۡجِعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:85:13'), 'تَرۡجِعُونَ', 'farsh', NULL, false, 'بتاء الخطاب مفتوحة وكسر الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yurjaun'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 912);

-- 43:88:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:88:1') AND text = hafs_text('43:88:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:88:1'), hafs_text('43:88:1'), 'farsh', NULL, true, 'بخفض اللام وكسر الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:qilihi'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:88:1') AND text = 'وَقِيلَهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:88:1'), 'وَقِيلَهُۥ', 'farsh', NULL, false, 'بنصب اللام وضم الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:qilihi'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 912);

-- 43:89:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:89:6') AND text = hafs_text('43:89:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:89:6'), hafs_text('43:89:6'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:fasawfa'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:89:6') AND text = 'تَعۡلَمُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:89:6'), 'تَعۡلَمُونَ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:fasawfa'), '2', '370', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 912) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 913);

-- 44:7:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:7:1') AND text = hafs_text('44:7:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:7:1'), hafs_text('44:7:1'), 'farsh', NULL, true, 'بجر الباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:rabb'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:7:1') AND text = 'رَبُّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:7:1'), 'رَبُّ', 'farsh', NULL, false, 'برفع الباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:rabb'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 913);

-- 44:45:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:45:2') AND text = hafs_text('44:45:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:45:2'), hafs_text('44:45:2'), 'farsh', NULL, true, 'بياء التذكير' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yaghli'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:45:2') AND text = 'تَغۡلِي' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:45:2'), 'تَغۡلِي', 'farsh', NULL, false, 'بتاء التأنيث' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yaghli'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 913);

-- 44:47:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:47:2') AND text = hafs_text('44:47:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:47:2'), hafs_text('44:47:2'), 'farsh', NULL, true, 'بكسر التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:fatilu'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:47:2') AND text = 'فَٱعۡتُلُوهُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:47:2'), 'فَٱعۡتُلُوهُ', 'farsh', NULL, false, 'بضم التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:fatilu'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 914);

-- 44:49:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:49:2') AND text = hafs_text('44:49:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:49:2'), hafs_text('44:49:2'), 'farsh', NULL, true, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:dhuq'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:49:2') AND text = 'أَنَّكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:49:2'), 'أَنَّكَ', 'farsh', NULL, false, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:dhuq'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 914);

-- 44:51:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:51:4') AND text = hafs_text('44:51:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:51:4'), hafs_text('44:51:4'), 'farsh', NULL, true, 'بفتح الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:maqam'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('44:51:4') AND text = 'مُقَامٍ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('44:51:4'), 'مُقَامٍ', 'farsh', NULL, false, 'بضم الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:maqam'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 855);

-- 45:4:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:4:7') AND text = hafs_text('45:4:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:4:7'), hafs_text('45:4:7'), 'farsh', NULL, true, 'برفع التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ayat'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:4:7') AND text = 'ءَايَٰتࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:4:7'), 'ءَايَٰتࣲ', 'farsh', NULL, false, 'بكسر التاء نصبًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ayat'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 914) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 915);

-- 45:5:18
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:5:18') AND text = hafs_text('45:5:18') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:5:18'), hafs_text('45:5:18'), 'farsh', NULL, true, 'برفع التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ayat'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:5:18') AND text = 'ءَايَٰتࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:5:18'), 'ءَايَٰتࣲ', 'farsh', NULL, false, 'بكسر التاء نصبًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ayat'), '2', '371', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 914) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 915);

-- 45:6:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:6:12') AND text = hafs_text('45:6:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:6:12'), hafs_text('45:6:12'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yuminun'), '2', '371-372', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:6:12') AND text = 'تُؤۡمِنُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:6:12'), 'تُؤۡمِنُونَ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:yuminun'), '2', '371-372', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 915);

-- 45:14:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:14:10') AND text = hafs_text('45:14:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:14:10'), hafs_text('45:14:10'), 'farsh', NULL, true, 'بياء مفتوحة وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:liyajzi'), '2', '372', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:14:10') AND text = 'لِنَجۡزِيَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:14:10'), 'لِنَجۡزِيَ', 'farsh', NULL, false, 'بنون مفتوحة وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:liyajzi'), '2', '372', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 916);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:14:10') AND text = 'لِيُجۡزَىٰ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:14:10'), 'لِيُجۡزَىٰ', 'farsh', NULL, false, 'بياء مضمومة وفتح الزاي وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:liyajzi'), '2', '372', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 916);

-- 45:21:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:21:12') AND text = hafs_text('45:21:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:21:12'), hafs_text('45:21:12'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:sawa'), '2', '372', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:21:12') AND text = 'سَوَآءٌ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:21:12'), 'سَوَآءٌ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:sawa'), '2', '372', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 795);

-- 45:23:17
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:23:17') AND text = hafs_text('45:23:17') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:23:17'), hafs_text('45:23:17'), 'farsh', NULL, true, 'بكسر الغين وفتح الشين وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ghishawa'), '2', '372', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:23:17') AND text = 'غَشۡوَةࣰ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:23:17'), 'غَشۡوَةࣰ', 'farsh', NULL, false, 'بفتح الغين وإسكان الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:ghishawa'), '2', '372', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 916);

-- 45:28:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:28:5') AND text = hafs_text('45:28:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:28:5'), hafs_text('45:28:5'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:kull'), '2', '372', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:28:5') AND text = 'كُلَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:28:5'), 'كُلَّ', 'farsh', NULL, false, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:kull'), '2', '372', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 917);

-- 45:32:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:32:7') AND text = hafs_text('45:32:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:32:7'), hafs_text('45:32:7'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:saa'), '2', '372', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('45:32:7') AND text = 'وَٱلسَّاعَةَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('45:32:7'), 'وَٱلسَّاعَةَ', 'farsh', NULL, false, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '243_nashr_shura_jathiya:saa'), '2', '372', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 917);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '243_nashr_shura_jathiya:%';
