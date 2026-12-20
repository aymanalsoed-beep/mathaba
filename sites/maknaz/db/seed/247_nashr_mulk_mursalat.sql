-- مولَّد بـ scripts/gen_farsh.py من data/farsh/247_nashr_mulk_mursalat.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (٤٨): الملك إلى المرسلات
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '389', '(وَاخْتَلَفُوا) فِي: تَفَاوُتٍ فَقَرَأَ حَمْزَةُ، وَالْكِسَائِيُّ، " تَفَوُّتٍ " بِضَمِّ الْوَاوِ مُشَدَّدَةً مِنْ غَيْرِ أَلِفٍ، وَقَرَأَ الْبَاقُونَ بِأَلِفٍ وَالتَّخْفِيفِ', '247_nashr_mulk_mursalat:tafawut');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '389', '(وَاخْتَلَفُوا) فِي: بِهِ تَدَّعُونَ فَقَرَأَ يَعْقُوبُ بِإِسْكَانِ الدَّالِ مُخَفَّفَةً، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا مُشَدَّدَةً', '247_nashr_mulk_mursalat:taddaun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '389', '(وَاخْتَلَفُوا) فِي: فَسَتَعْلَمُونَ مَنْ هُوَ فَقَرَأَ الْكِسَائِيُّ بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '247_nashr_mulk_mursalat:fasatalamun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '389', '(وَاخْتَلَفُوا) فِي: لَيُزْلِقُونَكَ فَقَرَأَ الْمَدَنِيَّانِ بِفَتْحِ الْيَاءِ، وَقَرَأَ الْبَاقُونَ بِضَمِّهَا', '247_nashr_mulk_mursalat:yazliqun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '389', '(وَاخْتَلَفُوا) فِي: قَبْلَهُ فَقَرَأَ الْبَصْرِيَّانِ، وَالْكِسَائِيُّ بِكَسْرِ الْقَافِ وَفَتْحِ الْبَاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْقَافِ، وَإِسْكَانِ الْبَاءِ', '247_nashr_mulk_mursalat:qibalahu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '389-390', '(وَاخْتَلَفُوا) فِي: لَا تَخْفَى فَقَرَأَ حَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ بِالْيَاءِ عَلَى التَّذْكِيرِ، وَقَرَأَ الْبَاقُونَ بِالتَّاءِ عَلَى التَّأْنِيثِ', '247_nashr_mulk_mursalat:takhfa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '390', '(وَاخْتَلَفُوا) فِي: مَا تُؤْمِنُونَ وَمَا تَذَكَّرُونَ فَقَرَأَهُمَا ابْنُ كَثِيرٍ وَيَعْقُوبُ، وَهِشَامٌ بِالْغَيْبِ، وَاخْتُلِفَ عَنِ ابْنِ ذَكْوَانَ، فَرَوَى الصُّورِيُّ عَنْهُ وَالْعِرَاقِيُّونَ عَنِ الْأَخْفَشِ عَنْهُ مِنْ أَكْثَرِ طُرُقِهِ كَذَلِكَ ... وَرَوَى النَّقَّاشُ عَنِ الْأَخْفَشِ بِالْخِطَابِ ... وَبِذَلِكَ قَرَأَ الْبَاقُونَ فِيهِمَا', '247_nashr_mulk_mursalat:tuminun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '390', '(وَاخْتَلَفُوا) فِي: سَأَلَ سَائِلٌ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ " سَالَ " بِالْأَلِفِ مِنْ غَيْرِ هَمْزٍ، وَقَرَأَ الْبَاقُونَ بِهَمْزَةٍ مَفْتُوحَةٍ', '247_nashr_mulk_mursalat:saala');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '390', '(وَاخْتَلَفُوا) فِي: تَعْرُجُ الْمَلَائِكَةُ فَقَرَأَ الْكِسَائِيُّ بِالْيَاءِ عَلَى التَّذْكِيرِ، وَقَرَأَ الْبَاقُونَ بِالتَّاءِ عَلَى التَّأْنِيثِ', '247_nashr_mulk_mursalat:taruj');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '390', '(وَاخْتَلَفُوا) فِي: وَلَا يَسْأَلُ حَمِيمٌ فَقَرَأَ أَبُو جَعْفَرٍ بِضَمِّ الْيَاءِ، وَاخْتُلِفَ عَنِ الْبَزِّيِّ، فَرَوَى عَنْهُ ابْنُ الْحُبَابِ كَذَلِكَ ... وَرَوَى عَنْهُ أَبُو رَبِيعَةَ بِفَتْحِ الْيَاءِ ... وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '247_nashr_mulk_mursalat:yusal');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '390', '(وَاخْتَلَفُوا) فِي: نَزَّاعَةً لِلشَّوَى، فَرَوَى حَفْصٌ نَزَّاعَةً بِالنَّصْبِ، وَقَرَأَ الْبَاقُونَ بِالرَّفْعِ', '247_nashr_mulk_mursalat:nazzaa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '390-391', '(وَاخْتَلَفُوا) فِي: بِشَهَادَاتِهِمْ فَقَرَأَ يَعْقُوبُ وَحَفْصٌ بِأَلِفٍ بَعْدَ الدَّالِ عَلَى الْجَمْعِ، وَقَرَأَ الْبَاقُونَ بِغَيْرِ أَلِفٍ عَلَى التَّوْحِيدِ', '247_nashr_mulk_mursalat:shahadat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '391', '(وَاخْتَلَفُوا) فِي: نُصُبٍ فَقَرَأَ ابْنُ عَامِرٍ وَحَفْصٌ بِضَمِّ النُّونِ وَالصَّادِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ النُّونِ، وَإِسْكَانِ الصَّادِ', '247_nashr_mulk_mursalat:nusub');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '391', '(وَاخْتَلَفُوا) فِي: وَوَلَدُهُ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ، وَعَاصِمٌ بِفَتْحِ الْوَاوِ وَاللَّامِ، وَقَرَأَ الْبَاقُونَ بِضَمِّ الْوَاوِ، وَإِسْكَانِ اللَّامِ', '247_nashr_mulk_mursalat:walad');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '391', '(وَاخْتَلَفُوا) فِي: وَدًّا فَقَرَأَ الْمَدَنِيَّانِ بِضَمِّ الْوَاوِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '247_nashr_mulk_mursalat:wudd');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '391', '(وَاخْتَلَفُوا) فِي: مِمَّا خَطِيئَاتِهِمْ فَقَرَأَ أَبُو عَمْرٍو " خَطَايَاهُمْ " بِفَتْحِ الطَّاءِ وَالْيَاءِ وَأَلِفٍ بَعْدَهُمَا مِنْ غَيْرِ هَمْزٍ', '247_nashr_mulk_mursalat:khatiat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '391', '(وَاخْتَلَفُوا) فِي: وَأَنَّهُ تَعَالَى وَمَا بَعْدَهَا إِلَى قَوْلِهِ وَأَنَّا مِنَّا الْمُسْلِمُونَ ذَلِكَ اثْنَتَا عَشْرَةَ هَمْزَةً، فَقَرَأَ ابْنُ عَامِرٍ، وَحَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ، وَحَفْصٌ بِفَتْحِ الْهَمْزَةِ فِيهِنَّ، وَافَقَهُمْ أَبُو جَعْفَرٍ فِي ثَلَاثَةٍ وَأَنَّهُ تَعَالَى، وَأَنَّهُ كَانَ يَقُولُ، وَأَنَّهُ كَانَ رِجَالٌ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا فِي الْجَمِيعِ', '247_nashr_mulk_mursalat:annahu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '392', '(وَاخْتَلَفُوا) فِي: أَنْ لَنْ تَقُولَ فَقَرَأَ يَعْقُوبُ بِفَتْحِ الْقَافِ وَالْوَاوِ مُشَدَّدَةً، وَقَرَأَ الْبَاقُونَ بِضَمِّ الْقَافِ، وَإِسْكَانِ الْوَاوِ مُخَفَّفَةً', '247_nashr_mulk_mursalat:taqawwal');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '392', '(وَاخْتَلَفُوا) فِي: يَسْلُكْهُ فَقَرَأَ الْكُوفِيُّونَ وَيَعْقُوبُ بِالْيَاءِ', '247_nashr_mulk_mursalat:yaslukh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '392', '(وَاخْتَلَفُوا) فِي: وَأَنَّهُ لَمَّا قَامَ فَقَرَأَ نَافِعٌ، وَأَبُو بَكْرٍ بِكَسْرِ الْهَمْزَةِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '247_nashr_mulk_mursalat:lamma');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '392', '(وَاخْتَلَفُوا) فِي: عَلَيْهِ لِبَدًا، فَرَوَى هِشَامٌ مِنْ طَرِيقِ ابْنِ عَبْدَانَ عَنِ الْحُلْوَانِيِّ بِضَمِّ اللَّامِ ... وَالْوَجْهَانِ صَحِيحَانِ عَنْ هِشَامٍ قَرَأْتُ بِهِمَا مِنْ طُرُقِ الْمَغَارِبَةِ، وَالْمَشَارِقَةِ، وَكِلَاهُمَا فِي الشَّاطِبِيَّةِ. وَبِالْكَسْرِ قَرَأَ الْبَاقُونَ', '247_nashr_mulk_mursalat:libad');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '392', '(وَاخْتَلَفُوا) فِي: قُلْ إِنَّمَا أَدْعُو فَقَرَأَ أَبُو جَعْفَرٍ، وَعَاصِمٌ، وَحَمْزَةُ، قُلْ بِغَيْرِ أَلِفٍ عَلَى الْأَمْرِ، وَقَرَأَ الْبَاقُونَ بِالْأَلِفِ عَلَى الْخَبَرِ', '247_nashr_mulk_mursalat:qul');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '392', '(وَاخْتَلَفُوا) فِي: لِيَعْلَمَ أَنْ قَدْ، فَرَوَى رُوَيْسٌ بِضَمِّ الْيَاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '247_nashr_mulk_mursalat:liyulam');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '392-393', '(وَاخْتَلَفُوا) فِي: أَشَدُّ وَطْئًا فَقَرَأَ أَبُو عَمْرٍو، وَابْنُ عَامِرٍ بِكَسْرِ الْوَاوِ، وَفَتْحِ الطَّاءِ وَأَلِفٍ مَمْدُودَةٍ بَعْدَهَا. وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْوَاوِ، وَإِسْكَانِ الطَّاءِ مِنْ غَيْرِ مَدٍّ', '247_nashr_mulk_mursalat:wita');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '393', '(وَاخْتَلَفُوا) فِي: رَبُّ الْمَشْرِقِ فَقَرَأَ ابْنُ عَامِرٍ وَيَعْقُوبُ، وَحَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ، وَأَبُو بَكْرٍ بِخَفْضِ الْبَاءِ، وَقَرَأَ الْبَاقُونَ بِالرَّفْعِ', '247_nashr_mulk_mursalat:rabb');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '393', '(وَاخْتَلَفُوا) فِي: وَنِصْفَهُ وَثُلُثَهُ فَقَرَأَ ابْنُ كَثِيرٍ، وَالْكُوفِيُّونَ بِنَصْبِ الْفَاءِ وَالثَّاءِ وَضَمِّ الْهَاءَيْنِ، وَقَرَأَ الْبَاقُونَ بِخَفْضِ الْفَاءِ وَالثَّاءِ وَكَسْرِ الْهَاءَيْنِ', '247_nashr_mulk_mursalat:nisf');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '393', '(وَاخْتَلَفُوا) فِي: وَالرُّجْزَ فَاهْجُرْ فَقَرَأَ أَبُو جَعْفَرٍ وَيَعْقُوبُ، وَحَفْصٌ بِضَمِّ رَاءِ " الرُّجْزَ "، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '247_nashr_mulk_mursalat:rujz');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '393', '(وَاخْتَلَفُوا) فِي: إِذْ أَدْبَرَ فَقَرَأَ نَافِعٌ وَيَعْقُوبُ، وَحَمْزَةُ، وَخَلَفٌ، وَحَفْصٌ إِذْ بِإِسْكَانِ الذَّالِ مِنْ غَيْرِ أَلِفٍ بَعْدَهَا. أَدْبَرَ بِهَمْزَةٍ مَفْتُوحَةٍ، وَإِسْكَانِ الدَّالِ بَعْدَهَا، وَقَرَأَ الْبَاقُونَ " إِذَا " بِأَلِفٍ بَعْدَ الذَّالِ " دَبَرَ " بِفَتْحِ الدَّالِ مِنْ غَيْرِ هَمْزَةٍ قَبْلَهَا', '247_nashr_mulk_mursalat:adbar');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '393', '(وَاخْتَلَفُوا) فِي: مُسْتَنْفِرَةٌ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ بِفَتْحِ الْفَاءِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '247_nashr_mulk_mursalat:mustanfira');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '393', '(وَاخْتَلَفُوا) فِي: وَمَا يَذْكُرُونَ فَقَرَأَ نَافِعٌ بِالْخِطَابِ، وَقَرَأَ الْبَاقُونَ بِالْغَيْبِ', '247_nashr_mulk_mursalat:yadhkurun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '393', '(وَاخْتَلَفُوا) فِي: فَإِذَا بَرِقَ الْبَصَرُ فَقَرَأَ الْمَدَنِيَّانِ بِفَتْحِ الرَّاءِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '247_nashr_mulk_mursalat:bariqa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '393', '(وَاخْتَلَفُوا) فِي: يُحِبُّونَ الْعَاجِلَةَ وَيَذَرُونَ فَقَرَأَهُمَا الْمَدَنِيَّانِ، وَالْكُوفِيُّونَ بِالْخِطَابِ ... وَبِذَلِكَ قَرَأَ الْبَاقُونَ فِيهِمَا', '247_nashr_mulk_mursalat:tuhibbun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '394', '(وَاخْتَلَفُوا) فِي: مَنِيٍّ يُمْنَى فَقَرَأَ يَعْقُوبُ وَحَفْصٌ بِالْيَاءِ عَلَى التَّذْكِيرِ. وَاخْتُلِفَ عَنْ هِشَامٍ ... وَرَوَى ابْنُ عَبْدَانَ عَنِ الْحُلْوَانِيِّ بِالتَّاءِ عَلَى التَّأْنِيثِ ... وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '247_nashr_mulk_mursalat:yumna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '394-395', '(وَاخْتَلَفُوا) فِي: سَلَاسِلَا فَقَرَأَ الْمَدَنِيَّانِ، وَالْكِسَائِيُّ، وَأَبُو بَكْرٍ، وَرُوَيْسٌ مِنْ طَرِيقِ أَبِي الطَّيِّبِ غُلَامِ ابْنِ شَنَبُوذَ، وَهِشَامٌ مِنْ طَرِيقِ الْحُلْوَانِيِّ وَالشَّذَائِيِّ عَنِ الدَّاجُونِيِّ بِالتَّنْوِينِ ... وَوَقَفُوا عَلَيْهِ بِالْأَلِفِ بَدَلًا مِنْهُ. وَقَرَأَ الْبَاقُونَ وَزَيْدٌ عَنِ الدَّاجُونِيِّ بِغَيْرِ تَنْوِينٍ، وَوَقَفَ مِنْهُمْ بِأَلِفٍ أَبُو عَمْرٍو، وَرَوْحٌ مِنْ طَرِيقِ الْمُعَدَّلِ، وَاخْتُلِفَ عَنِ ابْنِ كَثِيرٍ، وَابْنِ ذَكْوَانَ، وَحَفْصٍ ... وَوَقَفَ الْبَاقُونَ بِغَيْرِ أَلِفٍ (بِلَا خِلَافٍ) ، وَهُمْ حَمْزَةُ، وَخَلَفٌ، وَرُوَيْسٌ مِنْ غَيْرِ طَرِيقِ أَبِي الطَّيِّبِ، وَرَوْحٌ مِنْ غَيْرِ طَرِيقِ الْمُعَدَّلِ، وَزَيْدٌ عَنِ الدَّاجُونِيِّ عَنْ هَاشِمٍ.', '247_nashr_mulk_mursalat:salasil');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '395', '(وَاخْتَلَفُوا) فِي: كَانَتْ قَوَارِيرَ فَقَرَأَهُ الْمَدَنِيَّانِ، وَابْنُ كَثِيرٍ، وَالْكِسَائِيُّ، وَخَلَفٌ، وَأَبُو بَكْرٍ بِالتَّنْوِينِ بِالْأَلِفِ ... وَقَرَأَ الْبَاقُونَ بِغَيْرِ تَنْوِينٍ', '247_nashr_mulk_mursalat:qawarir1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '395', '(وَاخْتَلَفُوا) فِي: قَوَارِيرَ مِنْ فِضَّةٍ وَهُوَ الثَّانِي، فَقَرَأَ الْمَدَنِيَّانِ، وَالْكِسَائِيُّ، وَأَبُو بَكْرٍ بِالتَّنْوِينِ', '247_nashr_mulk_mursalat:qawarir2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '396', '(وَاخْتَلَفُوا) فِي: عَالِيَهُمْ فَقَرَأَ الْمَدَنِيَّانِ، وَحَمْزَةُ بِإِسْكَانِ الْيَاءِ وَكَسْرِ الْهَاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْيَاءِ وَضَمِّ الْهَاءِ', '247_nashr_mulk_mursalat:aliyahum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '396', '(وَاخْتَلَفُوا) فِي: خُضْرٌ فَقَرَأَ ابْنُ كَثِيرٍ، وَحَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ، وَأَبُو بَكْرٍ بِالْخَفْضِ، وَقَرَأَ الْبَاقُونَ بِالرَّفْعِ. (وَاخْتَلَفُوا) فِي: وَإِسْتَبْرَقٌ فَقَرَأَ ابْنُ كَثِيرٍ وَنَافِعٌ، وَعَاصِمٌ بِالرَّفْعِ، وَقَرَأَ الْبَاقُونَ بِالْخَفْضِ', '247_nashr_mulk_mursalat:khudr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '396', '(وَاخْتَلَفُوا) فِي: وَمَا تَشَاءُونَ فَقَرَأَ ابْنُ كَثِيرٍ، وَأَبُو عَمْرٍو، وَالْحُلْوَانِيُّ عَنْ هِشَامٍ مَنْ طُرُقِ الْمَغَارِبَةِ ... بِالْغَيْبِ. وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ ... وَالْوَجْهَانِ صَحِيحَانِ عَنِ ابْنِ عَامِرٍ مِنْ رِوَايَتَيْ هِشَامٍ، وَابْنِ ذَكْوَانَ', '247_nashr_mulk_mursalat:tashaun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '396-397', '(وَاخْتَلَفُوا) فِي: أُقِّتَتْ فَقَرَأَ أَبُو عَمْرٍو، وَابْنُ وَرْدَانَ بِوَاوٍ مَضْمُومَةٍ مُبْدَلَةٍ مِنَ الْهَمْزَةِ، وَاخْتُلِفَ عَنِ ابْنِ جَمَّازٍ، فَرَوَى الْهَاشِمِيُّ عَنِ ابْنِ إِسْمَاعِيلَ بْنِ جَعْفَرٍ عَنْهُ كَذَلِكَ، وَرَوَى الدُّورِيُّ عَنْهُ، فَعَنْهُ بِالْهَمْزَةِ ... وَاخْتُلِفَ فِي تَخْفِيفِ الْقَافِ عَنْ أَبِي جَعْفَرٍ، فَرَوَى ابْنُ وَرْدَانَ عَنْهُ التَّخْفِيفَ، وَكَذَلِكَ رَوَى الْهَاشِمِيُّ عَنْ إِسْمَاعِيلَ عَنِ ابْنِ جَمَّازٍ', '247_nashr_mulk_mursalat:uqqitat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '397', '(وَاخْتَلَفُوا) فِي: فَقَدَرْنَا فَقَرَأَ الْمَدَنِيَّانِ، وَالْكِسَائِيُّ بِتَشْدِيدِ الدَّالِ، وَقَرَأَ الْبَاقُونَ بِتَخْفِيفِهَا', '247_nashr_mulk_mursalat:qadarna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '397', '(وَاخْتَلَفُوا) فِي: انْطَلِقُوا إِلَى ظِلٍّ، فَرَوَى رُوَيْسٌ " انْطَلَقُوا " بِفَتْحِ اللَّامِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '247_nashr_mulk_mursalat:intaliqu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '397', '(وَاخْتَلَفُوا) فِي: جِمَالَةٌ صُفْرٌ فَقَرَأَ حَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ، وَحَفْصٌ جِمَالَةٌ بِغَيْرِ أَلِفٍ بَعْدَ اللَّامِ عَلَى التَّوْحِيدِ، وَقَرَأَ الْبَاقُونَ بِالْأَلِفِ عَلَى الْجَمْعِ. (وَاخْتَلَفُوا) فِي الْجِيمِ مِنْهَا، فَرَوَى رُوَيْسٌ بِضَمِّ الْجِيمِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '247_nashr_mulk_mursalat:jimalat');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 647, 'عَمَّ ظُبىً وَقُلْ خَطَايَا حَصَرَهْ', 'مَعْ نُوحَ وَارْفَعْ نَصْبَ حَفْصٍ مَعْذِرَهْ', '[{"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "ظبى", "persons": ["يعقوب"]}, {"ramz": "حصره", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 956, 'ضَمَّ نَصُوحًا صِفْ تَفَاوُتٍ قَصَرْ', 'ثَقِّلْ رِضًا وَتَدَّعُو تَدْعُوْ ظَهَرْ', '[{"ramz": "صف", "persons": ["شعبة"]}, {"ramz": "رضا", "persons": ["حمزة", "الكسائي"]}, {"ramz": "ظهر", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 957, 'سَيَعْلَمُونَ مَنْ رَجَا يَزْلِقُ ضَمْ', 'غَيْرُ مَدًا وَقَبْلَهُ حِمًا رَسَمْ', '[{"ramz": "رجا", "persons": ["الكسائي"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "رسم", "persons": ["الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 958, 'كَسْرًا وَتَّحْرِيكًا وَلاَ يَخْفَى شفَا', 'وَيُؤْمِنُوا يَذَّكَّرُوا دِنْ ظَرُفَا', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "دن", "persons": ["ابن كثير"]}, {"ramz": "ظرفا", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 959, 'مِنْ خُلْفِ لَفْظٍ سَالَ أَبْدِلْ فِي سَأَلْ', 'عَمَّ وَنَزَّاعَةُ نَصْبُ الرَّفْعِ عَلْ', '[{"ramz": "من", "persons": ["ابن ذكوان"], "khulf": true}, {"ramz": "لفظ", "persons": ["هشام"], "khulf": true}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "عل", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 960, 'تَعْرُجُ ذَكِّرْ رُمْ وَيَسْأَلُ اضْمُمَا', 'هُدْ خُلْفُ ثِقْ شَهَادَةِ الجَمْعُ ظَمَا', '[{"ramz": "رم", "persons": ["الكسائي"]}, {"ramz": "هد", "persons": ["البزي"], "khulf": true}, {"ramz": "ثق", "persons": ["أبو جعفر"]}, {"ramz": "ظما", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 961, 'عُدْ نَصْبٍ اضْمَمْ حرِّكَنْ بِهِ عَفَا', 'كَمْ وُلْدُهُ اضْمُمْ مَسْكِنًا حَقٌّ شَفَا', '[{"ramz": "عد", "persons": ["حفص"]}, {"ramz": "عفا", "persons": ["حفص"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "حق", "persons": ["ابن كثير", "أبو عمرو", "يعقوب"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 962, 'وُدًّا بِضَمِّهِ مَدًا وَفَتْحُ أَنْ', 'ذِي الْوَاوِ كَمْ صحْبٌ تَعَالَى كَانَ ثَنْ', '[{"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "ثن", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 963, 'صَحْبٌ كَسَا وَالْكُلُّ ذُو الْمَسَاجِدَا', 'وَأَنَّهُ لَمَّا اكْسِرِ اتْلُ صَاعِدَا', '[{"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "كسا", "persons": ["ابن عامر"]}, {"ramz": "اتل", "persons": ["نافع"]}, {"ramz": "صاعدا", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 964, 'تَقُولَ فَتْحُ الضَّمِّ وَالثِّقْلُ ظَمِي', 'نَسْلُكْهُ يَا ظَهْرٍ كَفَا الكَسْرَ اَضْمُمِ', '[{"ramz": "ظمي", "persons": ["يعقوب"]}, {"ramz": "ظهر", "persons": ["يعقوب"]}, {"ramz": "كفا", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 965, 'مِنْ لِبَدًا بالْخُلْفِ لُزْ قُلْ إِنَّمَا', 'فِي قَالَ ثِقْ فُزْ نَلْ لِيَعْلَمَ اضْمُمَا', '[{"ramz": "من", "persons": ["ابن ذكوان"], "khulf": true}, {"ramz": "لز", "persons": ["هشام"]}, {"ramz": "ثق", "persons": ["أبو جعفر"]}, {"ramz": "فز", "persons": ["حمزة"]}, {"ramz": "نل", "persons": ["عاصم"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 966, 'غِنًا وَفِي وَطْأً وِطَاءً وَاكْسِرَا', 'حُزْ كَمْ وَرَبُّ الرَّفْعَ فاخْفِضْ ظَهرًا', '[{"ramz": "غنا", "persons": ["رويس"]}, {"ramz": "حز", "persons": ["أبو عمرو"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "ظهرا", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 967, 'كُنْ صُحْبَةً نِصْفِهِ ثُلْثِهِ انْصِبَا', 'دَهْرًا كَفَا الرِّجْزَ اضْمُمِ الكَسْرَ عَبَا', '[{"ramz": "كن", "persons": ["ابن عامر"]}, {"ramz": "صحبة", "persons": ["شعبة", "حمزة", "الكسائي", "خلف"]}, {"ramz": "دهرا", "persons": ["ابن كثير"]}, {"ramz": "كفا", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "عبا", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 968, 'ثَوَى إِذَا دَبَرَ قُلْ إِذْ أَدْبَرَهْ', 'إِذْ ظَنَّ عَنْ فَتىً وَفَا مُسْتَنْفِرَهْ', '[{"ramz": "ثوى", "persons": ["أبو جعفر", "يعقوب"]}, {"ramz": "إذ", "persons": ["نافع"]}, {"ramz": "ظن", "persons": ["يعقوب"]}, {"ramz": "عن", "persons": ["حفص"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 969, 'باِلْفَتْحِ عَمَّ وَاتْلُ خَاطِبْ يَذْكُرُوا', 'رَا بَرِقَ الْفَتْحُ مَدًا وَيَذَرُو', '[{"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "اتل", "persons": ["نافع"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 970, 'مَعْهُ يُحِبُّونَ كَسَا حِمًا دَفَا', 'يُمْنَى لَدَى الخُلْفِ ظَهيرًا عَرَفَا', '[{"ramz": "كسا", "persons": ["ابن عامر"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "دفا", "persons": ["ابن كثير"]}, {"ramz": "لدى", "persons": ["هشام"], "khulf": true}, {"ramz": "ظهيرا", "persons": ["يعقوب"]}, {"ramz": "عرفا", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 971, 'سَلاَسِلًا نَوِّنْ مَدًا رُمْ لِي غَدَا', 'خُلْفُهُمَا صِفْ مَعْهُمُ الْوَقْفَ امْدُدَا', '[{"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "رم", "persons": ["الكسائي"]}, {"ramz": "لي", "persons": ["هشام"], "khulf": true}, {"ramz": "غدا", "persons": ["رويس"], "khulf": true}, {"ramz": "صف", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 972, 'عَنْ مَنْ دَنَا شَهْمٌ بِخُلْفِهِمْ حَفَا', 'نَوِّنْ قَوارِيرًا رَجَا حِرْمٍ صَفَا', '[{"ramz": "عن", "persons": ["حفص"]}, {"ramz": "من", "persons": ["ابن ذكوان"]}, {"ramz": "دنا", "persons": ["ابن كثير"]}, {"ramz": "شهم", "persons": ["روح"], "khulf": true}, {"ramz": "حفا", "persons": ["أبو عمرو"]}, {"ramz": "رجا", "persons": ["الكسائي"]}, {"ramz": "حرم", "persons": ["نافع", "ابن كثير", "أبو جعفر"]}, {"ramz": "صفا", "persons": ["شعبة", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 973, 'وَالْقَصْرُ وَقْفًا فِى غِنًا شَذَا اخْتُلِفْ', 'وَالثَّانِ نَوِّنْ صِفْ مَدًا رُمْ وَوَقَفْ', '[{"ramz": "غنا", "persons": ["رويس"]}, {"ramz": "شذا", "persons": ["روح"], "khulf": true}, {"ramz": "صف", "persons": ["شعبة"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "رم", "persons": ["الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 974, 'مَعْهُمْ هِشَامٌ بِاخْتِلاَفٍ بِاْلأَلِفْ', 'عَالِيْهِمُ اسْكِنْ فِي مَدًا خُضْرٌ عُرِفْ', '[{"ramz": "هشام", "persons": ["هشام"], "khulf": true}, {"ramz": "في", "persons": ["حمزة"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "عرف", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 975, 'عَمَّ حِمًا إِسْتَبْرَقٌ دُمْ إِذْ نَبَا', 'وَاخْفِضْ لِبَاقٍ فِيهِمَا وَغَيِّبَا', '[{"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "إذ", "persons": ["نافع"]}, {"ramz": "نبا", "persons": ["عاصم"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 976, 'وَمَا تَشَاءُونَ كَمَا الْخُلْفُ دَنِفْ', 'حُطْ هَمْزَ أُقِّتَتْ بِوَاوٍ ذَا اخْتُلِفْ', '[{"ramz": "كما", "persons": ["ابن عامر"], "khulf": true}, {"ramz": "دنف", "persons": ["ابن كثير"]}, {"ramz": "حط", "persons": ["أبو عمرو"]}, {"ramz": "ذا", "persons": ["ابن جماز"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 977, 'حِصْنٌ خَفَا وَالخِفُّ ذُو خُلْفٍ خَلاَ', 'وَانْطَلَقُوا الثَّانِ افْتَحِ اللاَّمَ غَلاَ', '[{"ramz": "حصن", "persons": ["أبو عمرو"]}, {"ramz": "خفا", "persons": ["ابن وردان"]}, {"ramz": "ذو", "persons": ["ابن جماز"], "khulf": true}, {"ramz": "خلا", "persons": ["ابن وردان"]}, {"ramz": "غلا", "persons": ["رويس"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 978, 'ثَقِّلْ قَدَرْنَا رُمْ مَدًا وَوُحِّدَا', 'جِمَالَةٌ صَحْبُ اضْمُمِ الْكَسْرَ غَدَا', '[{"ramz": "رم", "persons": ["الكسائي"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "غدا", "persons": ["رويس"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 646, 'كَمْ صُحْبَةٍ مَعًا وَآصَارَ اجْمَعِ', 'وَاعْكِسْ خَطِيئَاتِ كَمَا الكَسْرَ ارْفَعِ', '[{"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "صحبة", "persons": ["حمزة", "الكسائي", "خلف", "شعبة"]}, {"ramz": "كما", "persons": ["ابن عامر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 67:3:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('67:3:12') AND text = hafs_text('67:3:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('67:3:12'), hafs_text('67:3:12'), 'farsh', NULL, true, 'بألف بعد الفاء وتخفيف الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tafawut'), '2', '389', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('67:3:12') AND text = 'تَفَوُّتࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('67:3:12'), 'تَفَوُّتࣲ', 'farsh', NULL, false, 'بحذف الألف وتشديد الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tafawut'), '2', '389', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 956);

-- 67:27:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('67:27:13') AND text = hafs_text('67:27:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('67:27:13'), hafs_text('67:27:13'), 'farsh', NULL, true, 'بفتح الدال مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:taddaun'), '2', '389', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('67:27:13') AND text = 'تَدۡعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('67:27:13'), 'تَدۡعُونَ', 'farsh', NULL, false, 'بإسكان الدال مخففة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:taddaun'), '2', '389', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 956);

-- 67:29:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('67:29:8') AND text = hafs_text('67:29:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('67:29:8'), hafs_text('67:29:8'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:fasatalamun'), '2', '389', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('67:29:8') AND text = 'فَسَيَعۡلَمُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('67:29:8'), 'فَسَيَعۡلَمُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:fasatalamun'), '2', '389', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 957);

-- 68:51:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('68:51:5') AND text = hafs_text('68:51:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('68:51:5'), hafs_text('68:51:5'), 'farsh', NULL, true, 'بضم الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yazliqun'), '2', '389', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('68:51:5') AND text = 'لَيَزۡلِقُونَكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('68:51:5'), 'لَيَزۡلِقُونَكَ', 'farsh', NULL, false, 'بفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yazliqun'), '2', '389', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 957);

-- 69:9:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('69:9:4') AND text = hafs_text('69:9:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('69:9:4'), hafs_text('69:9:4'), 'farsh', NULL, true, 'بفتح القاف وإسكان الباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qibalahu'), '2', '389', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('69:9:4') AND text = 'قِبَلَهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('69:9:4'), 'قِبَلَهُۥ', 'farsh', NULL, false, 'بكسر القاف وفتح الباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qibalahu'), '2', '389', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 957) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 958);

-- 69:18:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('69:18:4') AND text = hafs_text('69:18:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('69:18:4'), hafs_text('69:18:4'), 'farsh', NULL, true, 'بتاء التأنيث' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:takhfa'), '2', '389-390', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('69:18:4') AND text = 'يَخۡفَىٰ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('69:18:4'), 'يَخۡفَىٰ', 'farsh', NULL, false, 'بياء التذكير' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:takhfa'), '2', '389-390', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 958);

-- 69:41:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('69:41:7') AND text = hafs_text('69:41:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('69:41:7'), hafs_text('69:41:7'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tuminun'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('69:41:7') AND text = 'يُؤۡمِنُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('69:41:7'), 'يُؤۡمِنُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tuminun'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الصوري والعراقيين عن الأخفش من أكثر طرقه'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, 'لابن ذكوان من رواية الصوري والعراقيين عن الأخفش من أكثر طرقه'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية الصوري والعراقيين عن الأخفش من أكثر طرقه'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الصوري والعراقيين عن الأخفش من أكثر طرقه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 958) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 959);

-- 69:42:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('69:42:6') AND text = hafs_text('69:42:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('69:42:6'), hafs_text('69:42:6'), 'farsh', NULL, true, 'بتاء الخطاب وتخفيف الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tuminun'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'تخفيف الذال لهم تقدم في الأنعام'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'تخفيف الذال لهم تقدم في الأنعام'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'تخفيف الذال لهم تقدم في الأنعام'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'تخفيف الذال لهم تقدم في الأنعام'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('69:42:6') AND text = 'تَذَّكَّرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('69:42:6'), 'تَذَّكَّرُونَ', 'farsh', NULL, false, 'بتاء الخطاب وتشديد الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tuminun'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية النقاش عن الأخفش'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 958) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 959);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('69:42:6') AND text = 'يَذَّكَّرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('69:42:6'), 'يَذَّكَّرُونَ', 'farsh', NULL, false, 'بياء الغيبة وتشديد الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tuminun'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الصوري والعراقيين عن الأخفش من أكثر طرقه'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, 'لابن ذكوان من رواية الصوري والعراقيين عن الأخفش من أكثر طرقه'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية الصوري والعراقيين عن الأخفش من أكثر طرقه'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لابن ذكوان من رواية الصوري والعراقيين عن الأخفش من أكثر طرقه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 958) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 959);

-- 70:1:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:1:1') AND text = hafs_text('70:1:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:1:1'), hafs_text('70:1:1'), 'farsh', NULL, true, 'بالهمز' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:saala'), '2', '390', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:1:1') AND text = 'سَالَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:1:1'), 'سَالَ', 'farsh', NULL, false, 'بألف بدل الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:saala'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 959);

-- 70:4:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:4:1') AND text = hafs_text('70:4:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:4:1'), hafs_text('70:4:1'), 'farsh', NULL, true, 'بتاء التأنيث' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:taruj'), '2', '390', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:4:1') AND text = 'يَعۡرُجُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:4:1'), 'يَعۡرُجُ', 'farsh', NULL, false, 'بياء التذكير' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:taruj'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 960);

-- 70:10:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:10:2') AND text = hafs_text('70:10:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:10:2'), hafs_text('70:10:2'), 'farsh', NULL, true, 'بفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yusal'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'للبزي من رواية أبي ربيعة'::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'للبزي من رواية أبي ربيعة'::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, false, 'للبزي من رواية أبي ربيعة'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'للبزي من رواية أبي ربيعة'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'للبزي من رواية أبي ربيعة'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'للبزي من رواية أبي ربيعة'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'للبزي من رواية أبي ربيعة'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'للبزي من رواية أبي ربيعة'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'للبزي من رواية أبي ربيعة'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'للبزي من رواية أبي ربيعة'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:10:2') AND text = 'يُسۡـَٔلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:10:2'), 'يُسۡـَٔلُ', 'farsh', NULL, false, 'بضم الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yusal'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'للبزي من رواية ابن الحباب'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'للبزي من رواية ابن الحباب'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 960);

-- 70:16:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:16:1') AND text = hafs_text('70:16:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:16:1'), hafs_text('70:16:1'), 'farsh', NULL, true, 'بنصب التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:nazzaa'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:16:1') AND text = 'نَزَّاعَةࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:16:1'), 'نَزَّاعَةࣱ', 'farsh', NULL, false, 'برفع التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:nazzaa'), '2', '390', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 959);

-- 70:33:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:33:3') AND text = hafs_text('70:33:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:33:3'), hafs_text('70:33:3'), 'farsh', NULL, true, 'بالألف على الجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:shahadat'), '2', '390-391', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:33:3') AND text = 'بِشَهَٰدَتِهِمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:33:3'), 'بِشَهَٰدَتِهِمۡ', 'farsh', NULL, false, 'بغير ألف على الإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:shahadat'), '2', '390-391', v.n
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
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 960) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 961);

-- 70:43:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:43:8') AND text = hafs_text('70:43:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:43:8'), hafs_text('70:43:8'), 'farsh', NULL, true, 'بضم النون والصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:nusub'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('70:43:8') AND text = 'نَصۡبࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('70:43:8'), 'نَصۡبࣲ', 'farsh', NULL, false, 'بفتح النون وإسكان الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:nusub'), '2', '391', v.n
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
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 961);

-- 71:21:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('71:21:11') AND text = hafs_text('71:21:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('71:21:11'), hafs_text('71:21:11'), 'farsh', NULL, true, 'بفتح الواو واللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:walad'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('71:21:11') AND text = 'وَوُلۡدُهُۥٓ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('71:21:11'), 'وَوُلۡدُهُۥٓ', 'farsh', NULL, false, 'بضم الواو وإسكان اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:walad'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 961);

-- 71:23:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('71:23:7') AND text = hafs_text('71:23:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('71:23:7'), hafs_text('71:23:7'), 'farsh', NULL, true, 'بفتح الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:wudd'), '2', '391', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('71:23:7') AND text = 'وُدࣰّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('71:23:7'), 'وُدࣰّا', 'farsh', NULL, false, 'بضم الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:wudd'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 71:25:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('71:25:2') AND text = hafs_text('71:25:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('71:25:2'), hafs_text('71:25:2'), 'farsh', NULL, true, 'خطيئاتهم بالهمز وجمع السلامة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khatiat'), '2', '391', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('71:25:2') AND text = 'خَطَٰيَٰهُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('71:25:2'), 'خَطَٰيَٰهُمۡ', 'farsh', NULL, false, 'خطاياهم بوزن قضاياهم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khatiat'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 646) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 647);

-- 72:3:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:3:1') AND text = hafs_text('72:3:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:3:1'), hafs_text('72:3:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:3:1') AND text = 'وَإِنَّهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:3:1'), 'وَإِنَّهُۥ', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 963);

-- 72:4:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:4:1') AND text = hafs_text('72:4:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:4:1'), hafs_text('72:4:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:4:1') AND text = 'وَإِنَّهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:4:1'), 'وَإِنَّهُۥ', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 963);

-- 72:6:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:6:1') AND text = hafs_text('72:6:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:6:1'), hafs_text('72:6:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:6:1') AND text = 'وَإِنَّهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:6:1'), 'وَإِنَّهُۥ', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 963);

-- 72:5:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:5:1') AND text = hafs_text('72:5:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:5:1'), hafs_text('72:5:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:5:1') AND text = 'وَإِنَّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:5:1'), 'وَإِنَّا', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 72:7:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:7:1') AND text = hafs_text('72:7:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:7:1'), hafs_text('72:7:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:7:1') AND text = 'وَإِنَّهُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:7:1'), 'وَإِنَّهُمۡ', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 72:8:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:8:1') AND text = hafs_text('72:8:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:8:1'), hafs_text('72:8:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:8:1') AND text = 'وَإِنَّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:8:1'), 'وَإِنَّا', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 72:9:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:9:1') AND text = hafs_text('72:9:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:9:1'), hafs_text('72:9:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:9:1') AND text = 'وَإِنَّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:9:1'), 'وَإِنَّا', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 72:10:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:10:1') AND text = hafs_text('72:10:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:10:1'), hafs_text('72:10:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:10:1') AND text = 'وَإِنَّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:10:1'), 'وَإِنَّا', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 72:11:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:11:1') AND text = hafs_text('72:11:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:11:1'), hafs_text('72:11:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:11:1') AND text = 'وَإِنَّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:11:1'), 'وَإِنَّا', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 72:12:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:12:1') AND text = hafs_text('72:12:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:12:1'), hafs_text('72:12:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:12:1') AND text = 'وَإِنَّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:12:1'), 'وَإِنَّا', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 72:13:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:13:1') AND text = hafs_text('72:13:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:13:1'), hafs_text('72:13:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:13:1') AND text = 'وَإِنَّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:13:1'), 'وَإِنَّا', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 72:14:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:14:1') AND text = hafs_text('72:14:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:14:1'), hafs_text('72:14:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:14:1') AND text = 'وَإِنَّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:14:1'), 'وَإِنَّا', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:annahu'), '2', '391', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 962);

-- 72:5:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:5:5') AND text = hafs_text('72:5:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:5:5'), hafs_text('72:5:5'), 'farsh', NULL, true, 'بضم القاف وإسكان الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:taqawwal'), '2', '392', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:5:5') AND text = 'تَقَوَّلَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:5:5'), 'تَقَوَّلَ', 'farsh', NULL, false, 'بفتح القاف والواو مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:taqawwal'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 964);

-- 72:17:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:17:8') AND text = hafs_text('72:17:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:17:8'), hafs_text('72:17:8'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yaslukh'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:17:8') AND text = 'نَسۡلُكۡهُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:17:8'), 'نَسۡلُكۡهُ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yaslukh'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 964);

-- 72:19:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:19:1') AND text = hafs_text('72:19:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:19:1'), hafs_text('72:19:1'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:lamma'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:19:1') AND text = 'وَإِنَّهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:19:1'), 'وَإِنَّهُۥ', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:lamma'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 963);

-- 72:19:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:19:10') AND text = hafs_text('72:19:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:19:10'), hafs_text('72:19:10'), 'farsh', NULL, true, 'بكسر اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:libad'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية الفضل بن شاذان عن الحلواني وغيره، والوجهان صحيحان عنه'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:19:10') AND text = 'لُبَدࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:19:10'), 'لُبَدࣰا', 'farsh', NULL, false, 'بضم اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:libad'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من طريق ابن عبدان عن الحلواني، والوجهان صحيحان عنه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 964) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 965);

-- 72:20:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:20:1') AND text = hafs_text('72:20:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:20:1'), hafs_text('72:20:1'), 'farsh', NULL, true, 'قُل بضم القاف وإسكان اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qul'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:20:1') AND text = 'قَالَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:20:1'), 'قَالَ', 'farsh', NULL, false, 'قال بفتح القاف واللام وألف بينهما' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qul'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 965);

-- 72:28:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:28:1') AND text = hafs_text('72:28:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:28:1'), hafs_text('72:28:1'), 'farsh', NULL, true, 'بفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:liyulam'), '2', '392', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('72:28:1') AND text = 'لِّيُعۡلَمَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('72:28:1'), 'لِّيُعۡلَمَ', 'farsh', NULL, false, 'بضم الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:liyulam'), '2', '392', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 965) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 966);

-- 73:6:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('73:6:6') AND text = hafs_text('73:6:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('73:6:6'), hafs_text('73:6:6'), 'farsh', NULL, true, 'بفتح الواو وإسكان الطاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:wita'), '2', '392-393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('73:6:6') AND text = 'وِطَآءࣰ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('73:6:6'), 'وِطَآءࣰ', 'farsh', NULL, false, 'بكسر الواو وفتح الطاء وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:wita'), '2', '392-393', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 966);

-- 73:9:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('73:9:1') AND text = hafs_text('73:9:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('73:9:1'), hafs_text('73:9:1'), 'farsh', NULL, true, 'برفع الباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:rabb'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('73:9:1') AND text = 'رَّبِّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('73:9:1'), 'رَّبِّ', 'farsh', NULL, false, 'بخفض الباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:rabb'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 966) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 967);

-- 73:20:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('73:20:10') AND text = hafs_text('73:20:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('73:20:10'), hafs_text('73:20:10'), 'farsh', NULL, true, 'بنصب الفاء والثاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:nisf'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('73:20:10') AND text = 'وَنِصۡفِهِۦ وَثُلُثِهِۦ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('73:20:10'), 'وَنِصۡفِهِۦ وَثُلُثِهِۦ', 'farsh', NULL, false, 'بخفض الفاء والثاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:nisf'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 967);

-- 73:20:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('73:20:11') AND text = hafs_text('73:20:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('73:20:11'), hafs_text('73:20:11'), 'farsh', NULL, true, 'بنصب الفاء والثاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:nisf'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('73:20:11') AND text = 'وَنِصۡفِهِۦ وَثُلُثِهِۦ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('73:20:11'), 'وَنِصۡفِهِۦ وَثُلُثِهِۦ', 'farsh', NULL, false, 'بخفض الفاء والثاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:nisf'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 967);

-- 74:5:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:5:1') AND text = hafs_text('74:5:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:5:1'), hafs_text('74:5:1'), 'farsh', NULL, true, 'بضم الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:rujz'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:5:1') AND text = 'وَٱلرِّجۡزَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:5:1'), 'وَٱلرِّجۡزَ', 'farsh', NULL, false, 'بكسر الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:rujz'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 967) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 968);

-- 74:33:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:33:2') AND text = hafs_text('74:33:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:33:2'), hafs_text('74:33:2'), 'farsh', NULL, true, 'إذ أدبر بإسكان الذال وهمزة مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:adbar'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:33:2') AND text = 'إِذَا دَبَرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:33:2'), 'إِذَا دَبَرَ', 'farsh', NULL, false, 'إذا دبر بألف بعد الذال وحذف الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:adbar'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 968);

-- 74:33:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:33:3') AND text = hafs_text('74:33:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:33:3'), hafs_text('74:33:3'), 'farsh', NULL, true, 'إذ أدبر بإسكان الذال وهمزة مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:adbar'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:33:3') AND text = 'إِذَا دَبَرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:33:3'), 'إِذَا دَبَرَ', 'farsh', NULL, false, 'إذا دبر بألف بعد الذال وحذف الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:adbar'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 968);

-- 74:50:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:50:3') AND text = hafs_text('74:50:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:50:3'), hafs_text('74:50:3'), 'farsh', NULL, true, 'بكسر الفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:mustanfira'), '2', '393', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:50:3') AND text = 'مُّسۡتَنفَرَةࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:50:3'), 'مُّسۡتَنفَرَةࣱ', 'farsh', NULL, false, 'بفتح الفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:mustanfira'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 968) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 969);

-- 74:56:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:56:2') AND text = hafs_text('74:56:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:56:2'), hafs_text('74:56:2'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yadhkurun'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('74:56:2') AND text = 'تَذۡكُرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('74:56:2'), 'تَذۡكُرُونَ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yadhkurun'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 969);

-- 75:7:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('75:7:2') AND text = hafs_text('75:7:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('75:7:2'), hafs_text('75:7:2'), 'farsh', NULL, true, 'بكسر الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:bariqa'), '2', '393', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('75:7:2') AND text = 'بَرَقَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('75:7:2'), 'بَرَقَ', 'farsh', NULL, false, 'بفتح الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:bariqa'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 969);

-- 75:20:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('75:20:3') AND text = hafs_text('75:20:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('75:20:3'), hafs_text('75:20:3'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tuhibbun'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('75:20:3') AND text = 'يُحِبُّونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('75:20:3'), 'يُحِبُّونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tuhibbun'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 969) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 970);

-- 75:21:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('75:21:1') AND text = hafs_text('75:21:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('75:21:1'), hafs_text('75:21:1'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tuhibbun'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('75:21:1') AND text = 'وَيَذَرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('75:21:1'), 'وَيَذَرُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tuhibbun'), '2', '393', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 969) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 970);

-- 75:37:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('75:37:6') AND text = hafs_text('75:37:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('75:37:6'), hafs_text('75:37:6'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yumna'), '2', '394', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الشنبوذي عن النقاش عن الأزرق الجمال عن الحلواني، ومن بعض طرق الداجوني'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لهشام من رواية الشنبوذي عن النقاش عن الأزرق الجمال عن الحلواني، ومن بعض طرق الداجوني'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية الشنبوذي عن النقاش عن الأزرق الجمال عن الحلواني، ومن بعض طرق الداجوني'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('75:37:6') AND text = 'تُمۡنَىٰ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('75:37:6'), 'تُمۡنَىٰ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:yumna'), '2', '394', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية ابن عبدان عن الحلواني وباقي طرق الداجوني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 970);

-- 76:4:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:4:4') AND text = hafs_text('76:4:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:4:4'), hafs_text('76:4:4'), 'farsh', NULL, true, 'بغير تنوين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:salasil'), '2', '394-395', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'وصلًا. لرويس من غير طريق أبي الطيب، ولهشام من رواية زيد عن الداجوني. ووقفًا: بالألف لأبي عمرو، ولروح من طريق المعدل، ولابن كثير وابن ذكوان وحفص بخلف عنهم؛ وبغير ألف بلا خلاف لحمزة وخلف، ولرويس من غير طريق أبي الطيب، ولروح من غير طريق المعدل، ولهشام من رواية زيد عن الداجوني'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'وصلًا. لرويس من غير طريق أبي الطيب، ولهشام من رواية زيد عن الداجوني. ووقفًا: بالألف لأبي عمرو، ولروح من طريق المعدل، ولابن كثير وابن ذكوان وحفص بخلف عنهم؛ وبغير ألف بلا خلاف لحمزة وخلف، ولرويس من غير طريق أبي الطيب، ولروح من غير طريق المعدل، ولهشام من رواية زيد عن الداجوني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'وصلًا. لرويس من غير طريق أبي الطيب، ولهشام من رواية زيد عن الداجوني. ووقفًا: بالألف لأبي عمرو، ولروح من طريق المعدل، ولابن كثير وابن ذكوان وحفص بخلف عنهم؛ وبغير ألف بلا خلاف لحمزة وخلف، ولرويس من غير طريق أبي الطيب، ولروح من غير طريق المعدل، ولهشام من رواية زيد عن الداجوني'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'وصلًا. لرويس من غير طريق أبي الطيب، ولهشام من رواية زيد عن الداجوني. ووقفًا: بالألف لأبي عمرو، ولروح من طريق المعدل، ولابن كثير وابن ذكوان وحفص بخلف عنهم؛ وبغير ألف بلا خلاف لحمزة وخلف، ولرويس من غير طريق أبي الطيب، ولروح من غير طريق المعدل، ولهشام من رواية زيد عن الداجوني'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'وصلًا. لرويس من غير طريق أبي الطيب، ولهشام من رواية زيد عن الداجوني. ووقفًا: بالألف لأبي عمرو، ولروح من طريق المعدل، ولابن كثير وابن ذكوان وحفص بخلف عنهم؛ وبغير ألف بلا خلاف لحمزة وخلف، ولرويس من غير طريق أبي الطيب، ولروح من غير طريق المعدل، ولهشام من رواية زيد عن الداجوني'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'وصلًا. لرويس من غير طريق أبي الطيب، ولهشام من رواية زيد عن الداجوني. ووقفًا: بالألف لأبي عمرو، ولروح من طريق المعدل، ولابن كثير وابن ذكوان وحفص بخلف عنهم؛ وبغير ألف بلا خلاف لحمزة وخلف، ولرويس من غير طريق أبي الطيب، ولروح من غير طريق المعدل، ولهشام من رواية زيد عن الداجوني'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'وصلًا. لرويس من غير طريق أبي الطيب، ولهشام من رواية زيد عن الداجوني. ووقفًا: بالألف لأبي عمرو، ولروح من طريق المعدل، ولابن كثير وابن ذكوان وحفص بخلف عنهم؛ وبغير ألف بلا خلاف لحمزة وخلف، ولرويس من غير طريق أبي الطيب، ولروح من غير طريق المعدل، ولهشام من رواية زيد عن الداجوني'::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, 'وصلًا. لرويس من غير طريق أبي الطيب، ولهشام من رواية زيد عن الداجوني. ووقفًا: بالألف لأبي عمرو، ولروح من طريق المعدل، ولابن كثير وابن ذكوان وحفص بخلف عنهم؛ وبغير ألف بلا خلاف لحمزة وخلف، ولرويس من غير طريق أبي الطيب، ولروح من غير طريق المعدل، ولهشام من رواية زيد عن الداجوني'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'وصلًا. لرويس من غير طريق أبي الطيب، ولهشام من رواية زيد عن الداجوني. ووقفًا: بالألف لأبي عمرو، ولروح من طريق المعدل، ولابن كثير وابن ذكوان وحفص بخلف عنهم؛ وبغير ألف بلا خلاف لحمزة وخلف، ولرويس من غير طريق أبي الطيب، ولروح من غير طريق المعدل، ولهشام من رواية زيد عن الداجوني'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:4:4') AND text = 'سَلَٰسِلًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:4:4'), 'سَلَٰسِلًا', 'farsh', NULL, false, 'بالتنوين وصلًا وإبداله ألفًا وقفًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:salasil'), '2', '394-395', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لرويس من طريق أبي الطيب، ولهشام من طريق الحلواني والشذائي عن الداجوني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لرويس من طريق أبي الطيب، ولهشام من طريق الحلواني والشذائي عن الداجوني'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'لرويس من طريق أبي الطيب، ولهشام من طريق الحلواني والشذائي عن الداجوني'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لرويس من طريق أبي الطيب، ولهشام من طريق الحلواني والشذائي عن الداجوني'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لرويس من طريق أبي الطيب، ولهشام من طريق الحلواني والشذائي عن الداجوني'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'لرويس من طريق أبي الطيب، ولهشام من طريق الحلواني والشذائي عن الداجوني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 971) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 972);

-- 76:15:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:15:8') AND text = hafs_text('76:15:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:15:8'), hafs_text('76:15:8'), 'farsh', NULL, true, 'بغير تنوين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qawarir1'), '2', '395', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:15:8') AND text = 'قَوَارِيرًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:15:8'), 'قَوَارِيرًا', 'farsh', NULL, false, 'بالتنوين وصلًا وإبداله ألفًا وقفًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qawarir1'), '2', '395', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 972) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 973);

-- 76:16:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:16:1') AND text = hafs_text('76:16:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:16:1'), hafs_text('76:16:1'), 'farsh', NULL, true, 'بغير تنوين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qawarir2'), '2', '395', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:16:1') AND text = 'قَوَارِيرًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:16:1'), 'قَوَارِيرًا', 'farsh', NULL, false, 'بالتنوين وصلًا وإبداله ألفًا وقفًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qawarir2'), '2', '395', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 973) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 974);

-- 76:21:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:1') AND text = hafs_text('76:21:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:1'), hafs_text('76:21:1'), 'farsh', NULL, true, 'بنصب الياء وضم الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:aliyahum'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:1') AND text = 'عَٰلِيۡهِمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:1'), 'عَٰلِيۡهِمۡ', 'farsh', NULL, false, 'بإسكان الياء وكسر الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:aliyahum'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 974);

-- 76:21:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:4') AND text = hafs_text('76:21:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:4'), hafs_text('76:21:4'), 'farsh', NULL, true, 'برفعهما' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khudr'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:4') AND text = 'خُضۡرࣱ وَإِسۡتَبۡرَقࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:4'), 'خُضۡرࣱ وَإِسۡتَبۡرَقࣲ', 'farsh', NULL, false, 'برفع خضر وخفض إستبرق' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khudr'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 974) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 975);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:4') AND text = 'خُضۡرࣲ وَإِسۡتَبۡرَقࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:4'), 'خُضۡرࣲ وَإِسۡتَبۡرَقࣱ', 'farsh', NULL, false, 'بخفض خضر ورفع إستبرق' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khudr'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 974) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 975);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:4') AND text = 'خُضۡرࣲ وَإِسۡتَبۡرَقࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:4'), 'خُضۡرࣲ وَإِسۡتَبۡرَقࣲ', 'farsh', NULL, false, 'بخفضهما' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khudr'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 974) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 975);

-- 76:21:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:5') AND text = hafs_text('76:21:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:5'), hafs_text('76:21:5'), 'farsh', NULL, true, 'برفعهما' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khudr'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:5') AND text = 'خُضۡرࣱ وَإِسۡتَبۡرَقࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:5'), 'خُضۡرࣱ وَإِسۡتَبۡرَقࣲ', 'farsh', NULL, false, 'برفع خضر وخفض إستبرق' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khudr'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 974) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 975);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:5') AND text = 'خُضۡرࣲ وَإِسۡتَبۡرَقࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:5'), 'خُضۡرࣲ وَإِسۡتَبۡرَقࣱ', 'farsh', NULL, false, 'بخفض خضر ورفع إستبرق' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khudr'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 974) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 975);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:21:5') AND text = 'خُضۡرࣲ وَإِسۡتَبۡرَقࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:21:5'), 'خُضۡرࣲ وَإِسۡتَبۡرَقࣲ', 'farsh', NULL, false, 'بخفضهما' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:khudr'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 974) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 975);

-- 76:30:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:30:2') AND text = hafs_text('76:30:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:30:2'), hafs_text('76:30:2'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tashaun'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية المشارقة عن الحلواني والمغاربة عن الداجوني، ولابن ذكوان من طريق الطبري عن النقاش والكارزيني عن ابن الأخرم والصوري إلا من طريق زيد؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية المشارقة عن الحلواني والمغاربة عن الداجوني، ولابن ذكوان من طريق الطبري عن النقاش والكارزيني عن ابن الأخرم والصوري إلا من طريق زيد؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لهشام من رواية المشارقة عن الحلواني والمغاربة عن الداجوني، ولابن ذكوان من طريق الطبري عن النقاش والكارزيني عن ابن الأخرم والصوري إلا من طريق زيد؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لهشام من رواية المشارقة عن الحلواني والمغاربة عن الداجوني، ولابن ذكوان من طريق الطبري عن النقاش والكارزيني عن ابن الأخرم والصوري إلا من طريق زيد؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لهشام من رواية المشارقة عن الحلواني والمغاربة عن الداجوني، ولابن ذكوان من طريق الطبري عن النقاش والكارزيني عن ابن الأخرم والصوري إلا من طريق زيد؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية المشارقة عن الحلواني والمغاربة عن الداجوني، ولابن ذكوان من طريق الطبري عن النقاش والكارزيني عن ابن الأخرم والصوري إلا من طريق زيد؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية المشارقة عن الحلواني والمغاربة عن الداجوني، ولابن ذكوان من طريق الطبري عن النقاش والكارزيني عن ابن الأخرم والصوري إلا من طريق زيد؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية المشارقة عن الحلواني والمغاربة عن الداجوني، ولابن ذكوان من طريق الطبري عن النقاش والكارزيني عن ابن الأخرم والصوري إلا من طريق زيد؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية المشارقة عن الحلواني والمغاربة عن الداجوني، ولابن ذكوان من طريق الطبري عن النقاش والكارزيني عن ابن الأخرم والصوري إلا من طريق زيد؛ والوجهان صحيحان عن ابن عامر'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('76:30:2') AND text = 'يَشَآءُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('76:30:2'), 'يَشَآءُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:tashaun'), '2', '396', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية المغاربة عن الحلواني والمشارقة عن الداجوني، ولابن ذكوان من رواية الأخفش إلا من الطريقين المذكورين ومن طريق زيد عن الصوري؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية المغاربة عن الحلواني والمشارقة عن الداجوني، ولابن ذكوان من رواية الأخفش إلا من الطريقين المذكورين ومن طريق زيد عن الصوري؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية المغاربة عن الحلواني والمشارقة عن الداجوني، ولابن ذكوان من رواية الأخفش إلا من الطريقين المذكورين ومن طريق زيد عن الصوري؛ والوجهان صحيحان عن ابن عامر'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لهشام من رواية المغاربة عن الحلواني والمشارقة عن الداجوني، ولابن ذكوان من رواية الأخفش إلا من الطريقين المذكورين ومن طريق زيد عن الصوري؛ والوجهان صحيحان عن ابن عامر'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 975) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 976);

-- 77:11:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:11:3') AND text = hafs_text('77:11:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:11:3'), hafs_text('77:11:3'), 'farsh', NULL, true, 'بهمزة مضمومة وتشديد القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:uqqitat'), '2', '396-397', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لابن جماز من رواية الدوري عن إسماعيل'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لابن جماز من رواية الدوري عن إسماعيل'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لابن جماز من رواية الدوري عن إسماعيل'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لابن جماز من رواية الدوري عن إسماعيل'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لابن جماز من رواية الدوري عن إسماعيل'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لابن جماز من رواية الدوري عن إسماعيل'::text),
         (person('ابن جماز'), riwaya('أبو جعفر', 'ابن جماز'), NULL::int, true, 'لابن جماز من رواية الدوري عن إسماعيل'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لابن جماز من رواية الدوري عن إسماعيل'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لابن جماز من رواية الدوري عن إسماعيل'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:11:3') AND text = 'وُقِّتَتۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:11:3'), 'وُقِّتَتۡ', 'farsh', NULL, false, 'بواو مضمومة مكان الهمزة وتشديد القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:uqqitat'), '2', '396-397', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 976) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 977);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:11:3') AND text = 'وُقِتَتۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:11:3'), 'وُقِتَتۡ', 'farsh', NULL, false, 'بواو مضمومة مكان الهمزة وتخفيف القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:uqqitat'), '2', '396-397', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن وردان'), riwaya('أبو جعفر', 'ابن وردان'), NULL::int, false, 'لابن جماز من رواية الهاشمي عن إسماعيل'::text),
         (person('ابن جماز'), riwaya('أبو جعفر', 'ابن جماز'), NULL::int, true, 'لابن جماز من رواية الهاشمي عن إسماعيل'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 976) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 977);

-- 77:23:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:23:1') AND text = hafs_text('77:23:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:23:1'), hafs_text('77:23:1'), 'farsh', NULL, true, 'بتخفيف الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qadarna'), '2', '397', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:23:1') AND text = 'فَقَدَّرۡنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:23:1'), 'فَقَدَّرۡنَا', 'farsh', NULL, false, 'بتشديد الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:qadarna'), '2', '397', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 978);

-- 77:30:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:30:1') AND text = hafs_text('77:30:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:30:1'), hafs_text('77:30:1'), 'farsh', NULL, true, 'بكسر اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:intaliqu'), '2', '397', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:30:1') AND text = 'ٱنطَلَقُوٓاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:30:1'), 'ٱنطَلَقُوٓاْ', 'farsh', NULL, false, 'بفتح اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:intaliqu'), '2', '397', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 977);

-- 77:33:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:33:2') AND text = hafs_text('77:33:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:33:2'), hafs_text('77:33:2'), 'farsh', NULL, true, 'بكسر الجيم وحذف الألف بعد اللام على التوحيد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:jimalat'), '2', '397', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:33:2') AND text = 'جِمَٰلَٰتࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:33:2'), 'جِمَٰلَٰتࣱ', 'farsh', NULL, false, 'بكسر الجيم وألف بعد اللام على الجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:jimalat'), '2', '397', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 978);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('77:33:2') AND text = 'جُمَٰلَٰتࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('77:33:2'), 'جُمَٰلَٰتࣱ', 'farsh', NULL, false, 'بضم الجيم وألف بعد اللام على الجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '247_nashr_mulk_mursalat:jimalat'), '2', '397', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 978);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '247_nashr_mulk_mursalat:%';
