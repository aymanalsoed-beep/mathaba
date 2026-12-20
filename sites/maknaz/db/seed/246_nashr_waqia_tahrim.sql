-- مولَّد بـ scripts/gen_farsh.py من data/farsh/246_nashr_waqia_tahrim.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (٤٧): الواقعة إلى التحريم
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '383', '(وَاخْتَلَفُوا) فِي: حُورٌ عِينٌ فَقَرَأَ أَبُو جَعْفَرٍ، وَحَمْزَةُ، وَالْكِسَائِيُّ بِخَفْضِ الِاسْمَيْنِ، وَقَرَأَهُمَا الْبَاقُونَ بِالرَّفْعِ', '246_nashr_waqia_tahrim:hur');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '383', '(وَاخْتَلَفُوا) فِي شُرْبَ الْهِيمِ فَقَرَأَ الْمَدَنِيَّانِ وَعَاصِمٌ وَحَمْزَةُ بِضَمِّ الشِّينِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '246_nashr_waqia_tahrim:shurb');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '383', '(وَاخْتَلَفُوا) فِي: نَحْنُ قَدَّرْنَا فَقَرَأَ ابْنُ كَثِيرٍ بِتَخْفِيفِ الدَّالِ، وَقَرَأَ الْبَاقُونَ بِتَشْدِيدِهَا', '246_nashr_waqia_tahrim:qadarna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '383', '(وَاخْتَلَفُوا) فِي: بِمَوَاقِعِ النُّجُومِ فَقَرَأَ حَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ، " بِمَوْقِعِ " بِإِسْكَانِ الْوَاوِ مِنْ غَيْرِ أَلِفٍ عَلَى التَّوْحِيدِ. وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْوَاوِ وَأَلِفٍ بَعْدَهَا عَلَى الْجَمْعِ', '246_nashr_waqia_tahrim:mawaqi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '383', '(وَاخْتَلَفُوا) فِي: فَرَوْحٌ، فَرَوَى رُوَيْسٌ بِضَمِّ الرَّاءِ، وَانْفَرَدَ بِذَلِكَ ابْنُ مِهْرَانَ عَنْ رَوْحٍ. وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '246_nashr_waqia_tahrim:rawh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '384', '(وَاخْتَلَفُوا) فِي: وَقَدْ أَخَذَ مِيثَاقَكُمْ فَقَرَأَ أَبُو عَمْرٍو بِضَمِّ الْهَمْزَةِ وَكَسْرِ الْخَاءِ " مِيثَاقُكُمْ " بِالرَّفْعِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْهَمْزَةِ وَالْخَاءِ، وَنَصْبِ مِيثَاقَكُمْ', '246_nashr_waqia_tahrim:akhadha');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '384', '(وَاخْتَلَفُوا) فِي: وَكُلًّا وَعَدَ اللَّهُ فَقَرَأَ ابْنُ عَامِرٍ بِرَفْعِ لَامِ " وَكُلٌّ "، وَكَذَا هُوَ فِي الْمَصَاحِفِ الشَّامِيَّةِ، وَقَرَأَ الْبَاقُونَ بِالنَّصْبِ', '246_nashr_waqia_tahrim:kull');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '384', '(وَاخْتَلَفُوا) فِي: انْظُرُونَا فَقَرَأَ حَمْزَةُ بِقَطْعِ الْهَمْزَةِ مَفْتُوحَةً وَكَسْرِ الظَّاءِ، بِمَعْنَى أَمْهِلُونَا، وَقَرَأَ الْبَاقُونَ بِوَصْلِ الْهَمْزَةِ وَضَمِّ الظَّاءِ', '246_nashr_waqia_tahrim:unzuruna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '384', '(وَاخْتَلَفُوا) فِي: لَا يُؤْخَذُ مِنْكُمْ فِدْيَةٌ فَقَرَأَ أَبُو جَعْفَرٍ، وَابْنُ عَامِرٍ وَيَعْقُوبُ بِالتَّاءِ عَلَى التَّأْنِيثِ، وَقَرَأَ الْبَاقُونَ بِالْيَاءِ عَلَى التَّذْكِيرِ', '246_nashr_waqia_tahrim:yukhadh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '384', '(وَاخْتَلَفُوا) فِي: وَمَا نَزَلَ مِنَ الْحَقِّ فَقَرَأَ نَافِعٌ وَحَفْصٌ بِتَخْفِيفِ الزَّايِ وَاخْتُلِفَ عَنْ رُوَيْسٍ، فَرَوَى أَبُو الطَّيِّبِ عَنْهُ عَنِ التَّمَّارِ كَذَلِكَ، وَرَوَى الْبَاقُونَ عَنْهُ تَشْدِيدَهَا، وَكَذَلِكَ قَرَأَ الْبَاقُونَ', '246_nashr_waqia_tahrim:nazala');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '384', '(وَاخْتَلَفُوا) فِي: وَلَا يَكُونُوا، فَرَوَى رُوَيْسٌ بِالْخِطَابِ، وَقَرَأَ الْبَاقُونَ بِالْغَيْبِ', '246_nashr_waqia_tahrim:yakunu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '384', '(وَاخْتَلَفُوا) فِي: الْمُصَّدِّقِينَ وَالْمُصَّدِّقَاتِ فَقَرَأَ ابْنُ كَثِيرٍ، وَأَبُو بَكْرٍ بِتَخْفِيفِ الصَّادِ فِيهِمَا، وَقَرَأَ الْبَاقُونَ بِتَشْدِيدِهَا مِنْهُمَا', '246_nashr_waqia_tahrim:musaddiqin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '384', '(وَاخْتَلَفُوا) فِي: بِمَا آتَاكُمْ فَقَرَأَ أَبُو عَمْرٍو بِقَصْرِ الْهَمْزَةِ، وَقَرَأَ الْبَاقُونَ بِمَدِّهَا', '246_nashr_waqia_tahrim:atakum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '384', '(وَاخْتَلَفُوا) فِي: فَإِنَّ اللَّهَ هُوَ الْغَنِيُّ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ بِغَيْرِ هُوَ، وَكَذَلِكَ هُوَ فِي مَصَاحِفِ الْمَدِينَةِ وَالشَّامِ. وَقَرَأَ الْبَاقُونَ بِزِيَادَةِ هُوَ', '246_nashr_waqia_tahrim:ghani');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '385', '(وَاخْتَلَفُوا) فِي: يُظَاهِرُونَ فَقَرَأَ عَاصِمٌ بِضَمِّ الْيَاءِ وَتَخْفِيفِ الظَّاءِ وَالْهَاءِ وَكَسْرِهَا وَأَلِفٍ بَيْنَهُمَا فِي الْمَوْضِعَيْنِ. وَقَرَأَ أَبُو جَعْفَرٍ، وَابْنُ عَامِرٍ، وَحَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ بِفَتْحِ الْيَاءِ وَتَشْدِيدِ الظَّاءِ وَأَلِفٍ بَعْدَهَا وَتَخْفِيفِ الْهَاءِ وَفَتْحِهَا. وَقَرَأَ الْبَاقُونَ كَذَلِكَ إِلَّا أَنَّهُ بِتَشْدِيدِ الْهَاءِ مِنْ غَيْرِ أَلِفٍ قَبْلَهَا', '246_nashr_waqia_tahrim:yuzahirun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '385', '(وَاخْتَلَفُوا) فِي: مَا يَكُونُ فَقَرَأَ أَبُو جَعْفَرٍ بِالتَّاءِ عَلَى التَّأْنِيثِ، وَقَرَأَ الْبَاقُونَ بِالْيَاءِ عَلَى التَّذْكِيرِ', '246_nashr_waqia_tahrim:yakun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '385', '(وَاخْتَلَفُوا) فِي: وَلَا أَكْثَرَ فَقَرَأَ يَعْقُوبُ " أَكْثَرُ " بِالرَّفْعِ، وَقَرَأَ الْبَاقُونَ بِالنَّصْبِ', '246_nashr_waqia_tahrim:akthar');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '385', '(وَاخْتَلَفُوا) فِي: وَيَتَنَاجَوْنَ فَقَرَأَ حَمْزَةُ، وَرُوَيْسٌ بِنُونٍ سَاكِنَةٍ بَعْدَ الْيَاءِ وَضَمِّ الْجِيمِ مِنْ غَيْرِ أَلِفٍ عَلَى يَفْتَعِلُونَ، زَادَ رُوَيْسٌ " فَلَا تَنْتَجُوا " بِهَذِهِ التَّرْجَمَةِ، وَقَرَأَ الْبَاقُونَ بِتَاءٍ وَنُونٍ مَفْتُوحَتَيْنِ، وَبَعْدَهَا أَلِفٌ، وَفَتْحِ الْجِيمِ عَلَى يَتَفَاعَلُونَ فِي الْحَرْفَيْنِ', '246_nashr_waqia_tahrim:yatanajawn');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '385', '(وَاخْتَلَفُوا) فِي: " الْمَجْلِسِ " فَقَرَأَ عَاصِمٌ الْمَجَالِسِ بِأَلِفٍ عَلَى الْجَمْعِ، وَقَرَأَ الْبَاقُونَ بِغَيْرِ أَلِفٍ عَلَى التَّوْحِيدِ', '246_nashr_waqia_tahrim:majalis');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '385', '(وَاخْتَلَفُوا) فِي: انْشُزُوا، فَانْشُزُوا فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ، وَحَفْصٌ بِضَمِّ الشِّينِ فِي الْحَرْفَيْنِ، وَاخْتُلِفَ عَنْ أَبِي بَكْرٍ، فَرَوَى الْجُمْهُورُ عَنْهُ بِالضَّمِّ ... وَرَوَى كَثِيرٌ مِنْهُمْ عَنْهُ الْكَسْرَ ... وَالْوَجْهَانِ صَحِيحَانِ عَنْ أَبِي بَكْرٍ ... وَبِالْكَسْرِ قَرَأَ الْبَاقُونَ', '246_nashr_waqia_tahrim:inshuzu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '386', '(وَاخْتَلَفُوا) فِي: يُخْرِبُونَ فَقَرَأَ أَبُو عَمْرٍو بِالتَّشْدِيدِ، وَقَرَأَ الْبَاقُونَ بِالتَّخْفِيفِ', '246_nashr_waqia_tahrim:yukhribun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '386', '(وَاخْتَلَفُوا) فِي: كَيْ لَا يَكُونَ دُولَةً فَقَرَأَ أَبُو جَعْفَرٍ " تَكُونَ " بِالتَّأْنِيثِ " دُولَةٌ " بِالرَّفْعِ، وَاخْتُلِفَ عَنْ هِشَامٍ، فَرَوَى الْحُلْوَانِيُّ عَنْهُ مِنْ أَكْثَرِ طُرُقِهِ كَذَلِكَ ... وَرَوَى الْأَزْرَقُ الْجَمَّالُ، وَغَيْرُهُ عَنِ الْحُلْوَانِيِّ التَّذْكِيرَ مَعَ الرَّفْعِ ... التَّذْكِيرُ وَالنَّصْبُ هُوَ رِوَايَةُ الدَّاجُونِيِّ عَنْ أَصْحَابِهِ عَنْ هِشَامٍ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '246_nashr_waqia_tahrim:dula');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '386', '(وَاخْتَلَفُوا) فِي: جُدُرٍ فَقَرَأَ ابْنُ كَثِيرٍ، وَأَبُو عَمْرٍو " جِدَارٍ " بِكَسْرِ الْجِيمِ وَفَتْحِ الدَّالِ وَأَلِفٍ بَعْدَهَا عَلَى التَّوْحِيدِ', '246_nashr_waqia_tahrim:jidar');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '387', '(وَاخْتَلَفُوا) فِي: يَفْصِلُ بَيْنَكُمْ فَقَرَأَ عَاصِمٌ، وَيَعْقُوبُ بِفَتْحِ الْيَاءِ، وَإِسْكَانِ الْفَاءِ، وَكَسْرِ الصَّادِ مُخَفَّفَةً، وَقَرَأَ حَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ بِضَمِّ الْيَاءِ وَفَتْحِ الْفَاءِ وَكَسْرِ الصَّادِ مُشَدَّدَةً، وَرَوَى ابْنُ ذَكْوَانَ بِضَمِّ الْيَاءِ وَفَتْحِ الْفَاءِ، وَالصَّادِ مُشَدَّدَةً، وَاخْتُلِفَ عَنْ هِشَامٍ، فَرَوَى عَنْهُ الْحُلْوَانِيُّ كَذَلِكَ، وَرَوَى عَنْهُ الدَّاجُونِيُّ بِضَمِّ الْيَاءِ، وَإِسْكَانِ الْفَاءِ وَفَتْحِ الصَّادِ مُخَفَّفَةً، وَكَذَلِكَ قَرَأَ الْبَاقُونَ', '246_nashr_waqia_tahrim:yafsil');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '387', '(وَاخْتَلَفُوا) فِي: وَلَا تُمْسِكُوا فَقَرَأَ الْبَصْرِيَّانِ بِتَشْدِيدِ السِّينِ، وَقَرَأَ الْبَاقُونَ بِتَخْفِيفِهَا', '246_nashr_waqia_tahrim:tumsiku');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '387', '(وَاخْتَلَفُوا) فِي: مُتِمُّ نُورِهِ فَقَرَأَ ابْنُ كَثِيرٍ، وَحَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ، وَحَفْصٌ مُتِمُّ بِغَيْرِ تَنْوِينٍ نُورِهِ بِالْخَفْضِ، وَقَرَأَ الْبَاقُونَ بِالتَّنْوِينِ وَالنَّصْبِ', '246_nashr_waqia_tahrim:mutimm');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '387', '(وَاخْتَلَفُوا) فِي: أَنْصَارَ اللَّهِ فَقَرَأَ ابْنُ عَامِرٍ وَيَعْقُوبُ، وَالْكُوفِيُّونَ أَنْصَارَ بِغَيْرِ تَنْوِينٍ اللَّهِ بِغَيْرِ لَامٍ عَلَى الْإِضَافَةِ ... وَقَرَأَ الْبَاقُونَ بِالتَّنْوِينِ، وَلَامِ الْجَرِّ', '246_nashr_waqia_tahrim:ansar');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '388', '(وَاخْتَلَفُوا) فِي: لَوَّوْا فَقَرَأَ نَافِعٌ، وَرَوْحٌ بِتَخْفِيفِ الْوَاوِ الْأُولَى، وَقَرَأَ الْبَاقُونَ بِتَشْدِيدِهَا', '246_nashr_waqia_tahrim:lawwaw');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '388', '(وَاخْتَلَفُوا) فِي: وَأَكُنْ مِنَ الصَّالِحِينَ فَقَرَأَ أَبُو عَمْرٍو " وَأَكُونَ " بِالْوَاوِ، وَنَصْبِ النُّونِ، وَقَرَأَ الْبَاقُونَ بِجَزْمِ النُّونِ مِنْ غَيْرِ وَاوٍ', '246_nashr_waqia_tahrim:akun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '388', '(وَاخْتَلَفُوا) فِي: خَبِيرٌ بِمَا تَعْمَلُونَ آخِرَهَا، فَرَوَى أَبُو بَكْرٍ " بِمَا يَعْلَمُونَ " بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '246_nashr_waqia_tahrim:tamalun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '388', '(وَاخْتَلَفُوا) فِي: يَوْمَ يَجْمَعُكُمْ فَقَرَأَ يَعْقُوبُ بِالنُّونِ، وَانْفَرَدَ ابْنُ مِهْرَانَ بِالْيَاءِ عَنْ رَوْحٍ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '246_nashr_waqia_tahrim:yajmaukum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '388', '(وَاخْتَلَفُوا) فِي: بَالِغُ أَمْرِهِ، فَرَوَى حَفْصٌ بَالِغُ بِغَيْرِ تَنْوِينٍ أَمْرِهِ بِالْخَفْضِ، وَقَرَأَ الْبَاقُونَ بِالتَّنْوِينِ وَالنَّصْبِ', '246_nashr_waqia_tahrim:baligh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '388', '(وَاخْتَلَفُوا) فِي: وُجْدِكُمْ، فَرَوَى رَوْحٌ بِكَسْرِ الْوَاوِ، وَانْفَرَدَ ابْنُ مِهْرَانَ بِالْخِلَافِ عَنْهُ، وَقَرَأَ الْبَاقُونَ بِضَمِّهَا', '246_nashr_waqia_tahrim:wujd');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '388', '(وَاخْتَلَفُوا) فِي: عَرَّفَ بَعْضَهُ فَقَرَأَ الْكِسَائِيُّ بِتَخْفِيفِ الرَّاءِ، وَقَرَأَ الْبَاقُونَ بِتَشْدِيدِهَا', '246_nashr_waqia_tahrim:arrafa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '388-389', '(وَاخْتَلَفُوا) فِي: نَصُوحًا، فَرَوَى أَبُو بَكْرٍ بِضَمِّ النُّونِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '246_nashr_waqia_tahrim:nasuha');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 940, 'حُورٌ وَعِينٌ خَفْضُ رَفْعٍ ثُبْ رِضَا', 'وَشَرْبَ فَاضْمُمْهُ مَدًا نَصْرٍ فَضَا', '[{"ramz": "ثب", "persons": ["أبو جعفر"]}, {"ramz": "رضا", "persons": ["حمزة", "الكسائي"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "نصر", "persons": ["عاصم"]}, {"ramz": "فضا", "persons": ["حمزة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 941, 'خِفُّ قَدَرْنَا دِنْ فَرَوحُ اضْمُمْ غِذَا', 'بِمَوْقِعٍ شَفَا اضْمُمْ اكْسِرْ أَخَذَا', '[{"ramz": "دن", "persons": ["ابن كثير"]}, {"ramz": "غذا", "persons": ["رويس"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 942, 'مِيثَاقَ فَارْفَعْ حُزْ وَكُلُّ كَثُرَا', 'قَطْعَ انْظُرُونَا وَاكْسِرِ الضَّمَّ فَرَا', '[{"ramz": "حز", "persons": ["أبو عمرو"]}, {"ramz": "كثرا", "persons": ["ابن عامر"]}, {"ramz": "فرا", "persons": ["حمزة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 943, 'يُؤْخَذُ أَنِّثْ كَمْ ثَوى خِفُّ نَزَلْ', 'إِذْ عَنْ غَلاَ الخُلْفُ وَخَفِّفْ صِفْ دَخَلْ', '[{"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "ثوى", "persons": ["أبو جعفر", "يعقوب"]}, {"ramz": "إذ", "persons": ["نافع"]}, {"ramz": "عن", "persons": ["حفص"]}, {"ramz": "غلا", "persons": ["رويس"], "khulf": true}, {"ramz": "صف", "persons": ["شعبة"]}, {"ramz": "دخل", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 944, 'صَادَيْ مُصَدِّقْ وَيَكُونُوا خَاطِبَنْ', 'غَوْثًا أَتَاكُمُ اقْصُرَنْ حُزْ وَاحْذِفَنْ', '[{"ramz": "غوثا", "persons": ["رويس"]}, {"ramz": "حز", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 945, 'قَبْلَ الْغَنِىُّ هُوَ عَمَّ، وَامْدُدِ', 'وَخِفُّ هَا يَظَّهَّرُوا كَنْزٌ ثُدِي', '[{"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "كنز", "persons": ["ابن عامر", "عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "ثدي", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 946, 'وَضُمَّ وَاكْسِرْ خَفِّفِ الظَّا نَلْ مَعَا', 'يَكُونُ أَنِّثْ ثِقْ وَأَكْثَرَ ارْفَعَا', '[{"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "ثق", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 947, 'ظِلًاّ وَيَنْتَجُوا كَيَنْتَهُوا غَدَا', 'فُزْ تَنتَجُوا غِثْ وَالمْجَالِسِ امْدُدَا', '[{"ramz": "ظلا", "persons": ["يعقوب"]}, {"ramz": "غدا", "persons": ["رويس"]}, {"ramz": "فز", "persons": ["حمزة"]}, {"ramz": "غث", "persons": ["رويس"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 948, 'نَلْ وَانْشِزُوا مَعًا فَضَمُّ الكَسْرِ عَمْ', 'عَنْ صَفْوِ خُلْفٍ يُخْرِبُونَ الثِّقْلَ حُمْ', '[{"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "عن", "persons": ["حفص"]}, {"ramz": "صفو", "persons": ["شعبة"], "khulf": true}, {"ramz": "حم", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 949, 'يَكُونَ أَنِّثْ دُولَةٌ ثِقْ لِي اخْتُلِفْ', 'وَامْنَعْ مَعَ التَّأْنِيثِ نَصْبًا لَوْ وُصِفْ', '[{"ramz": "ثق", "persons": ["أبو جعفر"]}, {"ramz": "لي", "persons": ["هشام"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 950, 'وَجُدُرٍ جِدَارِ حَبْرٍ فَتْحُ ضَمْ', 'يُفْصَلُ نَلْ ظُبىً وَثِقْلُ الصَّادِ لَمْ', '[{"ramz": "حبر", "persons": ["ابن كثير", "أبو عمرو"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "ظبى", "persons": ["يعقوب"]}, {"ramz": "لم", "persons": ["هشام"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 951, 'خُلْفٌ شَفَا مِنْهُ افْتَحَوا عَمَّ حُلاَ', 'دُمْ تُمْسِكُوا الثِّقْلُ حِمًا مُتِمُّ لاَ', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "منه", "persons": ["ابن ذكوان"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "حلا", "persons": ["أبو عمرو"]}, {"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 952, 'تُنَوِّنِ اخْفِضْ نُورَهُ صَحْبٌ دَرَى', 'أَنْصَارَ نَوِّنْ لاَمَ للهِ اكْسِرَا', '[{"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "درى", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 953, 'حِرْمٌ حَلاَ خَفِّفْ لَوَوْا إِذْ شِمْ أكُنْ', 'لِلْجَزْمِ فَانْصِبْ حُزْ وَيَعْمَلُونَ صُنْ', '[{"ramz": "حرم", "persons": ["نافع", "ابن كثير", "أبو جعفر"]}, {"ramz": "حلا", "persons": ["أبو عمرو"]}, {"ramz": "إذ", "persons": ["نافع"]}, {"ramz": "شم", "persons": ["روح"]}, {"ramz": "حز", "persons": ["أبو عمرو"]}, {"ramz": "صن", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 954, 'يَجْمَعُكمْ نُونٌ ظُبًا بَالِغُ لاَ', 'تُنَوِّنُوا وَأَمْرَهُ اخْفِضُوا عَلاَ', '[{"ramz": "ظبا", "persons": ["يعقوب"]}, {"ramz": "علا", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 956, 'ضَمَّ نَصُوحًا صِفْ تَفَاوُتٍ قَصَرْ', 'ثَقِّلْ رِضًا وَتَدَّعُو تَدْعُوْ ظَهَرْ', '[{"ramz": "صف", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 955, 'وُجْدِ اكْسِرِ الضَّمَّ شَذَا خَفَّ عَرَفْ', 'رُمْ وَكِتَابِهِ اجْمَعُوا حِمًا عَطَفْ', '[{"ramz": "شذا", "persons": ["روح"]}, {"ramz": "رم", "persons": ["الكسائي"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "عطف", "persons": ["حفص"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 56:22:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:22:1') AND text = hafs_text('56:22:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:22:1'), hafs_text('56:22:1'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:hur'), '2', '383', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:22:1') AND text = 'وَحُورٍ عِينࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:22:1'), 'وَحُورٍ عِينࣲ', 'farsh', NULL, false, 'بالخفض' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:hur'), '2', '383', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 940);

-- 56:22:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:22:2') AND text = hafs_text('56:22:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:22:2'), hafs_text('56:22:2'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:hur'), '2', '383', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:22:2') AND text = 'وَحُورٍ عِينࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:22:2'), 'وَحُورٍ عِينࣲ', 'farsh', NULL, false, 'بالخفض' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:hur'), '2', '383', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 940);

-- 56:55:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:55:2') AND text = hafs_text('56:55:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:55:2'), hafs_text('56:55:2'), 'farsh', NULL, true, 'بضم الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:shurb'), '2', '383', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:55:2') AND text = 'شَرۡبَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:55:2'), 'شَرۡبَ', 'farsh', NULL, false, 'بفتح الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:shurb'), '2', '383', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 940);

-- 56:60:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:60:2') AND text = hafs_text('56:60:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:60:2'), hafs_text('56:60:2'), 'farsh', NULL, true, 'بتشديد الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:qadarna'), '2', '383', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:60:2') AND text = 'قَدَرۡنَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:60:2'), 'قَدَرۡنَا', 'farsh', NULL, false, 'بتخفيف الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:qadarna'), '2', '383', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 941);

-- 56:75:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:75:3') AND text = hafs_text('56:75:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:75:3'), hafs_text('56:75:3'), 'farsh', NULL, true, 'بفتح الواو وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:mawaqi'), '2', '383', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:75:3') AND text = 'بِمَوۡقِعِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:75:3'), 'بِمَوۡقِعِ', 'farsh', NULL, false, 'بإسكان الواو بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:mawaqi'), '2', '383', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 941);

-- 56:89:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:89:1') AND text = hafs_text('56:89:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:89:1'), hafs_text('56:89:1'), 'farsh', NULL, true, 'بفتح الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:rawh'), '2', '383', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:89:1') AND text = 'فَرُوحࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:89:1'), 'فَرُوحࣱ', 'farsh', NULL, false, 'بضم الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:rawh'), '2', '383', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 941);

-- 57:8:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:8:11') AND text = hafs_text('57:8:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:8:11'), hafs_text('57:8:11'), 'farsh', NULL, true, 'بفتح الهمزة والخاء ونصب القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:akhadha'), '2', '384', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:8:11') AND text = 'أُخِذَ مِيثَٰقُكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:8:11'), 'أُخِذَ مِيثَٰقُكُمۡ', 'farsh', NULL, false, 'بضم الهمزة وكسر الخاء ورفع القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:akhadha'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 941) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 942);

-- 57:8:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:8:12') AND text = hafs_text('57:8:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:8:12'), hafs_text('57:8:12'), 'farsh', NULL, true, 'بفتح الهمزة والخاء ونصب القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:akhadha'), '2', '384', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:8:12') AND text = 'أُخِذَ مِيثَٰقُكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:8:12'), 'أُخِذَ مِيثَٰقُكُمۡ', 'farsh', NULL, false, 'بضم الهمزة وكسر الخاء ورفع القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:akhadha'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 941) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 942);

-- 57:10:30
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:10:30') AND text = hafs_text('57:10:30') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:10:30'), hafs_text('57:10:30'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:kull'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:10:30') AND text = 'وَكُلࣱّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:10:30'), 'وَكُلࣱّ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:kull'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 942);

-- 57:13:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:13:7') AND text = hafs_text('57:13:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:13:7'), hafs_text('57:13:7'), 'farsh', NULL, true, 'بهمزة وصل وضم الظاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:unzuruna'), '2', '384', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:13:7') AND text = 'أَنظِرُونَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:13:7'), 'أَنظِرُونَا', 'farsh', NULL, false, 'بهمزة قطع مفتوحة وكسر الظاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:unzuruna'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 942);

-- 57:15:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:15:3') AND text = hafs_text('57:15:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:15:3'), hafs_text('57:15:3'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yukhadh'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:15:3') AND text = 'تُؤۡخَذُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:15:3'), 'تُؤۡخَذُ', 'farsh', NULL, false, 'بالتاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yukhadh'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 943);

-- 57:16:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:16:11') AND text = hafs_text('57:16:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:16:11'), hafs_text('57:16:11'), 'farsh', NULL, true, 'بتخفيف الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:nazala'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لرويس من رواية أبي الطيب عن التمار'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لرويس من رواية أبي الطيب عن التمار'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'لرويس من رواية أبي الطيب عن التمار'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:16:11') AND text = 'نَزَّلَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:16:11'), 'نَزَّلَ', 'farsh', NULL, false, 'بتشديد الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:nazala'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لرويس من رواية الباقين عنه'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لرويس من رواية الباقين عنه'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لرويس من رواية الباقين عنه'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'لرويس من رواية الباقين عنه'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لرويس من رواية الباقين عنه'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لرويس من رواية الباقين عنه'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لرويس من رواية الباقين عنه'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, true, 'لرويس من رواية الباقين عنه'::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, 'لرويس من رواية الباقين عنه'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لرويس من رواية الباقين عنه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 943);

-- 57:16:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:16:15') AND text = hafs_text('57:16:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:16:15'), hafs_text('57:16:15'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yakunu'), '2', '384', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:16:15') AND text = 'تَكُونُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:16:15'), 'تَكُونُواْ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yakunu'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 944);

-- 57:18:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:18:2') AND text = hafs_text('57:18:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:18:2'), hafs_text('57:18:2'), 'farsh', NULL, true, 'بتشديد الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:musaddiqin'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:18:2') AND text = 'ٱلۡمُصَدِّقِينَ وَٱلۡمُصَدِّقَٰتِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:18:2'), 'ٱلۡمُصَدِّقِينَ وَٱلۡمُصَدِّقَٰتِ', 'farsh', NULL, false, 'بتخفيف الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:musaddiqin'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 943) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 944);

-- 57:18:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:18:3') AND text = hafs_text('57:18:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:18:3'), hafs_text('57:18:3'), 'farsh', NULL, true, 'بتشديد الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:musaddiqin'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:18:3') AND text = 'ٱلۡمُصَدِّقِينَ وَٱلۡمُصَدِّقَٰتِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:18:3'), 'ٱلۡمُصَدِّقِينَ وَٱلۡمُصَدِّقَٰتِ', 'farsh', NULL, false, 'بتخفيف الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:musaddiqin'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 943) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 944);

-- 57:23:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:23:9') AND text = hafs_text('57:23:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:23:9'), hafs_text('57:23:9'), 'farsh', NULL, true, 'بمد الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:atakum'), '2', '384', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:23:9') AND text = 'أَتَىٰكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:23:9'), 'أَتَىٰكُمۡ', 'farsh', NULL, false, 'بقصر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:atakum'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 944);

-- 57:24:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:24:10') AND text = hafs_text('57:24:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:24:10'), hafs_text('57:24:10'), 'farsh', NULL, true, 'بإثبات «هو»' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:ghani'), '2', '384', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:24:10') AND text = 'ٱلۡغَنِيُّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:24:10'), 'ٱلۡغَنِيُّ', 'farsh', NULL, false, 'بحذف «هو»' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:ghani'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 944) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 945);

-- 57:24:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:24:11') AND text = hafs_text('57:24:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:24:11'), hafs_text('57:24:11'), 'farsh', NULL, true, 'بإثبات «هو»' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:ghani'), '2', '384', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('57:24:11') AND text = 'ٱلۡغَنِيُّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('57:24:11'), 'ٱلۡغَنِيُّ', 'farsh', NULL, false, 'بحذف «هو»' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:ghani'), '2', '384', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 944) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 945);

-- 58:2:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:2:2') AND text = hafs_text('58:2:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:2:2'), hafs_text('58:2:2'), 'farsh', NULL, true, 'بضم الياء وتخفيف الظاء وألف بعدها وكسر الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yuzahirun'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:2:2') AND text = 'يَظَّٰهَرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:2:2'), 'يَظَّٰهَرُونَ', 'farsh', NULL, false, 'بفتح الياء وتشديد الظاء وألف بعدها وتخفيف الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yuzahirun'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 945) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 946);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:2:2') AND text = 'يَظَّهَّرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:2:2'), 'يَظَّهَّرُونَ', 'farsh', NULL, false, 'بفتح الياء وتشديد الظاء والهاء بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yuzahirun'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 945) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 946);

-- 58:3:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:3:2') AND text = hafs_text('58:3:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:3:2'), hafs_text('58:3:2'), 'farsh', NULL, true, 'بضم الياء وتخفيف الظاء وألف بعدها وكسر الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yuzahirun'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:3:2') AND text = 'يَظَّٰهَرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:3:2'), 'يَظَّٰهَرُونَ', 'farsh', NULL, false, 'بفتح الياء وتشديد الظاء وألف بعدها وتخفيف الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yuzahirun'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 945) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 946);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:3:2') AND text = 'يَظَّهَّرُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:3:2'), 'يَظَّهَّرُونَ', 'farsh', NULL, false, 'بفتح الياء وتشديد الظاء والهاء بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yuzahirun'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 945) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 946);

-- 58:7:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:7:13') AND text = hafs_text('58:7:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:7:13'), hafs_text('58:7:13'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yakun'), '2', '385', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:7:13') AND text = 'تَكُونُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:7:13'), 'تَكُونُ', 'farsh', NULL, false, 'بالتاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yakun'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 946);

-- 58:7:30
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:7:30') AND text = hafs_text('58:7:30') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:7:30'), hafs_text('58:7:30'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:akthar'), '2', '385', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:7:30') AND text = 'أَكۡثَرُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:7:30'), 'أَكۡثَرُ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:akthar'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 946) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 947);

-- 58:8:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:8:13') AND text = hafs_text('58:8:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:8:13'), hafs_text('58:8:13'), 'farsh', NULL, true, 'بتاء ونون مفتوحتين وألف بعد النون وفتح الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yatanajawn'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:8:13') AND text = 'وَيَنۡتَجُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:8:13'), 'وَيَنۡتَجُونَ', 'farsh', NULL, false, 'بنون ساكنة فتاء مفتوحة وضم الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yatanajawn'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 947);

-- 58:9:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:9:7') AND text = hafs_text('58:9:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:9:7'), hafs_text('58:9:7'), 'farsh', NULL, true, 'بتاءين ونون مفتوحة وألف وفتح الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yatanajawn'), '2', '385', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:9:7') AND text = 'تَنۡتَجُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:9:7'), 'تَنۡتَجُواْ', 'farsh', NULL, false, 'بتاء فنون ساكنة فتاء وضم الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yatanajawn'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 947);

-- 58:11:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:11:9') AND text = hafs_text('58:11:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:11:9'), hafs_text('58:11:9'), 'farsh', NULL, true, 'بفتح الجيم وألف بعدها على الجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:majalis'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:11:9') AND text = 'ٱلۡمَجۡلِسِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:11:9'), 'ٱلۡمَجۡلِسِ', 'farsh', NULL, false, 'بإسكان الجيم على الإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:majalis'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 947) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 948);

-- 58:11:16
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:11:16') AND text = hafs_text('58:11:16') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:11:16'), hafs_text('58:11:16'), 'farsh', NULL, true, 'بضم الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:inshuzu'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:11:16') AND text = 'ٱنشِزُواْ فَٱنشِزُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:11:16'), 'ٱنشِزُواْ فَٱنشِزُواْ', 'farsh', NULL, false, 'بكسر الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:inshuzu'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 948);

-- 58:11:17
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:11:17') AND text = hafs_text('58:11:17') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:11:17'), hafs_text('58:11:17'), 'farsh', NULL, true, 'بضم الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:inshuzu'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لشعبة رواية الجمهور عنه، والوجهان صحيحان عنه'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:11:17') AND text = 'ٱنشِزُواْ فَٱنشِزُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:11:17'), 'ٱنشِزُواْ فَٱنشِزُواْ', 'farsh', NULL, false, 'بكسر الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:inshuzu'), '2', '385', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لشعبة رواية كثير من العراقيين، والوجهان صحيحان عنه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 948);

-- 59:2:33
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:2:33') AND text = hafs_text('59:2:33') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:2:33'), hafs_text('59:2:33'), 'farsh', NULL, true, 'بإسكان الخاء وتخفيف الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yukhribun'), '2', '386', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:2:33') AND text = 'يُخَرِّبُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:2:33'), 'يُخَرِّبُونَ', 'farsh', NULL, false, 'بفتح الخاء وتشديد الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yukhribun'), '2', '386', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 948);

-- 59:7:19
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:7:19') AND text = hafs_text('59:7:19') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:7:19'), hafs_text('59:7:19'), 'farsh', NULL, true, 'بياء التذكير ونصب دولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:dula'), '2', '386', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الداجوني'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:7:19') AND text = 'تَكُونَ دُولَةُۢ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:7:19'), 'تَكُونَ دُولَةُۢ', 'farsh', NULL, false, 'بتاء التأنيث ورفع دولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:dula'), '2', '386', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الحلواني من أكثر طرقه'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني من أكثر طرقه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 949);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:7:19') AND text = 'يَكُونَ دُولَةُۢ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:7:19'), 'يَكُونَ دُولَةُۢ', 'farsh', NULL, false, 'بياء التذكير ورفع دولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:dula'), '2', '386', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الأزرق الجمال وغيره عن الحلواني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 949);

-- 59:7:20
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:7:20') AND text = hafs_text('59:7:20') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:7:20'), hafs_text('59:7:20'), 'farsh', NULL, true, 'بياء التذكير ونصب دولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:dula'), '2', '386', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الداجوني'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:7:20') AND text = 'تَكُونَ دُولَةُۢ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:7:20'), 'تَكُونَ دُولَةُۢ', 'farsh', NULL, false, 'بتاء التأنيث ورفع دولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:dula'), '2', '386', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الحلواني من أكثر طرقه'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني من أكثر طرقه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 949);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:7:20') AND text = 'يَكُونَ دُولَةُۢ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:7:20'), 'يَكُونَ دُولَةُۢ', 'farsh', NULL, false, 'بياء التذكير ورفع دولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:dula'), '2', '386', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الأزرق الجمال وغيره عن الحلواني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 949);

-- 59:14:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:14:11') AND text = hafs_text('59:14:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:14:11'), hafs_text('59:14:11'), 'farsh', NULL, true, 'بضم الجيم والدال على الجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:jidar'), '2', '386', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('59:14:11') AND text = 'جِدَارِۭ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('59:14:11'), 'جِدَارِۭ', 'farsh', NULL, false, 'بكسر الجيم وفتح الدال وألف بعدها على الإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:jidar'), '2', '386', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 950);

-- 60:3:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('60:3:8') AND text = hafs_text('60:3:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('60:3:8'), hafs_text('60:3:8'), 'farsh', NULL, true, 'بفتح الياء وإسكان الفاء وكسر الصاد مخففة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yafsil'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('60:3:8') AND text = 'يُفَصِّلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('60:3:8'), 'يُفَصِّلُ', 'farsh', NULL, false, 'بضم الياء وفتح الفاء وكسر الصاد مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yafsil'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 950) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 951);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('60:3:8') AND text = 'يُفَصَّلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('60:3:8'), 'يُفَصَّلُ', 'farsh', NULL, false, 'بضم الياء وفتح الفاء والصاد مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yafsil'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الحلواني'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية الحلواني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 950) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 951);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('60:3:8') AND text = 'يُفۡصَلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('60:3:8'), 'يُفۡصَلُ', 'farsh', NULL, false, 'بضم الياء وإسكان الفاء وفتح الصاد مخففة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yafsil'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الداجوني'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 950) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 951);

-- 60:10:39
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('60:10:39') AND text = hafs_text('60:10:39') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('60:10:39'), hafs_text('60:10:39'), 'farsh', NULL, true, 'بإسكان الميم وتخفيف السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:tumsiku'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('60:10:39') AND text = 'تُمَسِّكُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('60:10:39'), 'تُمَسِّكُواْ', 'farsh', NULL, false, 'بفتح الميم وتشديد السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:tumsiku'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 951);

-- 61:8:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('61:8:7') AND text = hafs_text('61:8:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('61:8:7'), hafs_text('61:8:7'), 'farsh', NULL, true, 'بلا تنوين وخفض نوره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:mutimm'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('61:8:7') AND text = 'مُتِمࣱّ نُورَهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('61:8:7'), 'مُتِمࣱّ نُورَهُۥ', 'farsh', NULL, false, 'بتنوين متم ونصب نوره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:mutimm'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 951) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 952);

-- 61:8:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('61:8:8') AND text = hafs_text('61:8:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('61:8:8'), hafs_text('61:8:8'), 'farsh', NULL, true, 'بلا تنوين وخفض نوره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:mutimm'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('61:8:8') AND text = 'مُتِمࣱّ نُورَهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('61:8:8'), 'مُتِمࣱّ نُورَهُۥ', 'farsh', NULL, false, 'بتنوين متم ونصب نوره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:mutimm'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 951) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 952);

-- 61:14:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('61:14:5') AND text = hafs_text('61:14:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('61:14:5'), hafs_text('61:14:5'), 'farsh', NULL, true, 'بلا تنوين ولام واحدة في لفظ الجلالة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:ansar'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('61:14:5') AND text = 'أَنصَارࣰا لِّلَّهِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('61:14:5'), 'أَنصَارࣰا لِّلَّهِ', 'farsh', NULL, false, 'بتنوين أنصار وزيادة لام مكسورة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:ansar'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 952) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 953);

-- 61:14:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('61:14:6') AND text = hafs_text('61:14:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('61:14:6'), hafs_text('61:14:6'), 'farsh', NULL, true, 'بلا تنوين ولام واحدة في لفظ الجلالة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:ansar'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('61:14:6') AND text = 'أَنصَارࣰا لِّلَّهِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('61:14:6'), 'أَنصَارࣰا لِّلَّهِ', 'farsh', NULL, false, 'بتنوين أنصار وزيادة لام مكسورة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:ansar'), '2', '387', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 952) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 953);

-- 63:5:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:5:9') AND text = hafs_text('63:5:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:5:9'), hafs_text('63:5:9'), 'farsh', NULL, true, 'بتشديد الواو الأولى' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:lawwaw'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:5:9') AND text = 'لَوَوۡاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:5:9'), 'لَوَوۡاْ', 'farsh', NULL, false, 'بتخفيف الواو الأولى' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:lawwaw'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 953);

-- 63:10:19
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:10:19') AND text = hafs_text('63:10:19') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:10:19'), hafs_text('63:10:19'), 'farsh', NULL, true, 'بحذف الواو وجزم النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:akun'), '2', '388', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:10:19') AND text = 'وَأَكُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:10:19'), 'وَأَكُونَ', 'farsh', NULL, false, 'بواو بين الكاف والنون ونصب النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:akun'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 953);

-- 63:11:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:11:11') AND text = hafs_text('63:11:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:11:11'), hafs_text('63:11:11'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:tamalun'), '2', '388', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('63:11:11') AND text = 'يَعۡمَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('63:11:11'), 'يَعۡمَلُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:tamalun'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 953);

-- 64:9:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:9:2') AND text = hafs_text('64:9:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:9:2'), hafs_text('64:9:2'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yajmaukum'), '2', '388', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('64:9:2') AND text = 'نَجۡمَعُكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('64:9:2'), 'نَجۡمَعُكُمۡ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:yajmaukum'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 954);

-- 65:3:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:3:14') AND text = hafs_text('65:3:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:3:14'), hafs_text('65:3:14'), 'farsh', NULL, true, 'بلا تنوين وخفض أمره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:baligh'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:3:14') AND text = 'بَٰلِغࣱ أَمۡرَهُۥۚ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:3:14'), 'بَٰلِغࣱ أَمۡرَهُۥۚ', 'farsh', NULL, false, 'بالتنوين ونصب أمره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:baligh'), '2', '388', v.n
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
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 954);

-- 65:3:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:3:15') AND text = hafs_text('65:3:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:3:15'), hafs_text('65:3:15'), 'farsh', NULL, true, 'بلا تنوين وخفض أمره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:baligh'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:3:15') AND text = 'بَٰلِغࣱ أَمۡرَهُۥۚ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:3:15'), 'بَٰلِغࣱ أَمۡرَهُۥۚ', 'farsh', NULL, false, 'بالتنوين ونصب أمره' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:baligh'), '2', '388', v.n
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
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 954);

-- 65:6:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:6:6') AND text = hafs_text('65:6:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:6:6'), hafs_text('65:6:6'), 'farsh', NULL, true, 'بضم الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:wujd'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('65:6:6') AND text = 'وِجۡدِكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('65:6:6'), 'وِجۡدِكُمۡ', 'farsh', NULL, false, 'بكسر الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:wujd'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 955);

-- 66:3:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:3:14') AND text = hafs_text('66:3:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:3:14'), hafs_text('66:3:14'), 'farsh', NULL, true, 'بتشديد الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:arrafa'), '2', '388', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:3:14') AND text = 'عَرَفَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:3:14'), 'عَرَفَ', 'farsh', NULL, false, 'بتخفيف الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:arrafa'), '2', '388', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 955);

-- 66:8:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:8:8') AND text = hafs_text('66:8:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:8:8'), hafs_text('66:8:8'), 'farsh', NULL, true, 'بفتح النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:nasuha'), '2', '388-389', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('66:8:8') AND text = 'نُّصُوحًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('66:8:8'), 'نُّصُوحًا', 'farsh', NULL, false, 'بضم النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '246_nashr_waqia_tahrim:nasuha'), '2', '388-389', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 956);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '246_nashr_waqia_tahrim:%';
