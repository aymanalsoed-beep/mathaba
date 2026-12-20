-- مولَّد بـ scripts/gen_farsh.py من data/farsh/244_nashr_ahqaf_dhariyat.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (٤٥): الأحقاف إلى الذاريات
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '372-373', '(وَاخْتَلَفُوا) فِي: لِيُنْذِرَ الَّذِينَ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ عَامِرٍ وَيَعْقُوبُ بِالْخِطَابِ، وَاخْتُلِفَ عَنِ الْبَزِّيِّ، فَرَوَى عَبْدُ الْعَزِيزِ الْفَارِسِيُّ وَالشَّنَبُوذِيُّ عَنِ النَّقَّاشِ كَذَلِكَ، وَهُوَ رِوَايَةُ الْخُزَاعِيِّ وَاللِّهْبِيَّيْنِ، وَابْنِ هَارُونَ عَنِ الْبَزِّيِّ ... وَرَوَى الطَّبَرِيُّ وَالْفَحَّامُ وَالْحَمَّامِيُّ عَنِ النَّقَّاشِ وَابْنُ بَنَانٍ عَنْ أَبِي رَبِيعَةَ وَابْنُ الْحُبَابِ عَنِ الْبَزِّيِّ بِالْغَيْبِ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '244_nashr_ahqaf_dhariyat:linudhir');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '373', '(وَاخْتَلَفُوا) فِي: بِوَالِدَيْهِ حُسْنًا فَقَرَأَ الْكُوفِيُّونَ إِحْسَانًا بِزِيَادَةِ هَمْزَةٍ مَكْسُورَةٍ قَبْلَ الْحَاءِ ... وَقَرَأَ الْبَاقُونَ بِضَمِّ الْحَاءِ، وَإِسْكَانِ السِّينِ مِنْ غَيْرِ هَمْزَةٍ، وَلَا أَلِفٍ', '244_nashr_ahqaf_dhariyat:husna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '373', '(وَاخْتَلَفُوا) فِي: وَفِصَالُهُ فَقَرَأَ يَعْقُوبُ وَفَصْلُهُ بِفَتْحِ الْفَاءِ، وَإِسْكَانِ الصَّادِ مِنْ غَيْرِ أَلِفٍ، وَقَرَأَ الْبَاقُونَ بِكَسْرِ الْفَاءِ وَفَتْحِ الصَّادِ وَأَلِفٍ بَعْدَهَا', '244_nashr_ahqaf_dhariyat:fisal');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '373', '(وَاخْتَلَفُوا) فِي: نَتَقَبَّلُ عَنْهُمْ أَحْسَنَ، وَنَتَجاوَزُ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِنُونٍ مَفْتُوحَةٍ فِيهِمَا أَحْسَنَ بِالنَّصْبِ، وَقَرَأَ الْبَاقُونَ بِالْيَاءِ مَضْمُومَةً فِيهِمَا أَحْسَنُ بِالرَّفْعِ', '244_nashr_ahqaf_dhariyat:nataqabbal');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '373', '(وَاخْتَلَفُوا) فِي: وَلِيُوَفِّيَهُمْ فَقَرَأَ ابْنُ كَثِيرٍ، وَالْبَصْرِيَّانِ، وَعَاصِمٌ بِالْيَاءِ. وَاخْتُلِفَ عَنْ هِشَامٍ، فَرَوَى الْحُلْوَانِيُّ عَنْهُ كَذَلِكَ، وَرَوَى الدَّاجُونِيُّ عَنْ أَصْحَابِهِ عَنْهُ بِالنُّونِ، وَكَذَلِكَ قَرَأَ الْبَاقُونَ', '244_nashr_ahqaf_dhariyat:liyuwaffi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '373', '(وَاخْتَلَفُوا) فِي: لَا يُرَى إِلَّا مَسَاكِنُهُمْ فَقَرَأَ يَعْقُوبُ وَحَمْزَةُ وَعَاصِمٌ وَخَلَفٌ، يُرَى بِيَاءٍ مَضْمُومَةٍ عَلَى الْغَيْبِ مَسَاكِنُهُمْ بِالرَّفْعِ، وَقَرَأَ الْبَاقُونَ بِالتَّاءِ وَفَتْحِهَا عَلَى الْخِطَابِ، وَنَصْبِ مَسَاكِنُهُمْ', '244_nashr_ahqaf_dhariyat:yura');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '374', 'اخْتَلَفُوا فِي وَالَّذِينَ قُتِلُوا فَقَرَأَ الْبَصْرِيَّانِ وَحَفْصٌ قُتِلُوا بِضَمِّ الْقَافِ وَكَسْرِ التَّاءِ مِنْ غَيْرِ أَلِفٍ بَيْنَهُمَا، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْقَافِ وَالتَّاءِ وَأَلِفٍ بَيْنَهُمَا', '244_nashr_ahqaf_dhariyat:qutilu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '374', '(وَاخْتَلَفُوا) فِي: غَيْرِ آسِنٍ فَقَرَأَ ابْنُ كَثِيرٍ بِغَيْرِ مَدٍّ بَعْدَ الْهَمْزَةِ، وَقَرَأَ الْبَاقُونَ بِالْمَدِّ', '244_nashr_ahqaf_dhariyat:asin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '374', '(وَاخْتَلَفُوا) فِي: إِنْ تَوَلَّيْتُمْ، فَرَوَى رُوَيْسٌ بِضَمِّ التَّاءِ وَكَسْرِ اللَّامِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهِنَّ', '244_nashr_ahqaf_dhariyat:tawallaytum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '374', '(وَاخْتَلَفُوا) فِي: وَتُقَطِّعُوا فَقَرَأَ يَعْقُوبُ بِفَتْحِ التَّاءِ، وَإِسْكَانِ الْقَافِ وَفَتْحِ الطَّاءِ مُخَفَّفَةً. وَقَرَأَ الْبَاقُونَ بِضَمِّ التَّاءِ وَفَتْحِ الْقَافِ وَكَسْرِ الطَّاءِ مُشَدَّدَةً', '244_nashr_ahqaf_dhariyat:tuqattiu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '374', '(وَاخْتَلَفُوا) فِي: وَأُمْلِي لَهُمْ فَقَرَأَ الْبَصْرِيَّانِ بِضَمِّ الْهَمْزَةِ وَكَسْرِ اللَّامِ. وَفَتَحَ الْيَاءَ أَبُو عَمْرٍو وَأَسْكَنَهَا يَعْقُوبُ. وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْهَمْزَةِ وَاللَّامِ وَقَلْبِ الْيَاءِ أَلِفًا', '244_nashr_ahqaf_dhariyat:umli');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '374', '(وَاخْتَلَفُوا) فِي: إِسْرَارَهُمْ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِكَسْرِ الْهَمْزَةِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '244_nashr_ahqaf_dhariyat:israr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '375', '(وَاخْتَلَفُوا) فِي: وَلَنَبْلُوَنَّكُمْ حَتَّى نَعْلَمَ، وَنَبْلُوَ فَقَرَأَ أَبُو بَكْرٍ بِالْيَاءِ فِي الثَّلَاثَةِ، وَقَرَأَهُنَّ الْبَاقُونَ بِالنُّونِ. (وَاخْتَلَفُوا) فِي: وَنَبْلُوَ أَخْبَارَكُمْ، فَرَوَى رُوَيْسٌ بِإِسْكَانِ الْوَاوِ ... وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '244_nashr_ahqaf_dhariyat:nablu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '375', '(وَاخْتَلَفُوا) فِي: لِتُؤْمِنُوا بِاللَّهِ وَرَسُولِهِ وَتُعَزِّرُوهُ وَتُوَقِّرُوهُ وَتُسَبِّحُوهُ فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو عَمْرٍو بِالْغَيْبِ فِي الْأَرْبَعَةِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '244_nashr_ahqaf_dhariyat:tuminu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '375', '(وَاخْتَلَفُوا) فِي: فَسَيُؤْتِيهِ أَجْرًا فَقَرَأَ أَبُو عَمْرٍو، وَالْكُوفِيُّونَ وَرُوَيْسٌ بِالْيَاءِ ... وَقَرَأَ الْبَاقُونَ بِالنُّونِ', '244_nashr_ahqaf_dhariyat:fasayutihi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '375', '(وَاخْتَلَفُوا) فِي: ضَرًّا فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِضَمِّ الضَّادِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '244_nashr_ahqaf_dhariyat:darr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '375', '(وَاخْتَلَفُوا) فِي: كَلَامَ اللَّهِ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ، كَلِمَ بِكَسْرِ اللَّامِ مِنْ غَيْرِ أَلِفٍ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ اللَّامِ وَأَلِفٍ بَعْدَهَا', '244_nashr_ahqaf_dhariyat:kalam');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '375', '(وَاخْتَلَفُوا) فِي: بِمَا تَعْمَلُونَ بَصِيرًا فَقَرَأَ أَبُو عَمْرٍو بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '244_nashr_ahqaf_dhariyat:tamalun_basira');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '375', '(وَاخْتَلَفُوا) فِي: شَطْأَهُ فَقَرَأَ ابْنُ كَثِيرٍ وَابْنُ ذَكْوَانَ بِفَتْحِ الطَّاءِ. وَقَرَأَ الْبَاقُونَ بِإِسْكَانِهَا', '244_nashr_ahqaf_dhariyat:shata');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '375', '(وَاخْتَلَفُوا) فِي: فَآزَرَهُ، فَرَوَى ابْنُ ذَكْوَانَ بِقَصْرِ الْهَمْزَةِ، وَاخْتُلِفَ عَنْ هِشَامٍ، فَرَوَى الدَّاجُونِيُّ عَنْ أَصْحَابِهِ عَنْهُ كَذَلِكَ، وَرَوَى الْحُلْوَانِيُّ عَنْهُ الْمَدَّ، وَبِهِ قَرَأَ الْبَاقُونَ', '244_nashr_ahqaf_dhariyat:azar');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '375-376', '(وَاخْتَلَفُوا) فِي: لَا تُقَدِّمُوا فَقَرَأَ يَعْقُوبُ بِفَتْحِ التَّاءِ وَالدَّالِ، وَقَرَأَ الْبَاقُونَ بِضَمِّ التَّاءِ وَكَسْرِ الدَّالِ', '244_nashr_ahqaf_dhariyat:tuqaddimu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '376', '(وَاخْتَلَفُوا) فِي: الْحُجُرَاتِ فَقَرَأَ أَبُو جَعْفَرٍ بِفَتْحِ الْجِيمِ، وَقَرَأَ الْبَاقُونَ بِضَمِّهَا', '244_nashr_ahqaf_dhariyat:hujurat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '376', '(وَاخْتَلَفُوا) فِي: بَيْنَ أَخَوَيْكُمْ فَقَرَأَ يَعْقُوبُ بِكَسْرِ الْهَمْزَةِ، وَإِسْكَانِ الْخَاءِ وَتَاءٍ مَكْسُورَةٍ عَلَى الْجَمْعِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْهَمْزَةِ وَالْخَاءِ وَيَاءٍ سَاكِنَةٍ عَلَى التَّثْنِيَةِ', '244_nashr_ahqaf_dhariyat:akhawayn');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '376', '(وَاخْتَلَفُوا) فِي: لَا يَلِتْكُمْ فَقَرَأَ الْبَصْرِيَّانِ يَأْلِتْكُمْ بِهَمْزَةٍ سَاكِنَةٍ بَيْنَ الْيَاءِ وَاللَّامِ، وَيُبْدِلُهَا أَبُو عَمْرٍو عَلَى أَصْلِهِ فِي الْهَمْزِ السَّاكِنِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِ اللَّامِ مِنْ غَيْرِ هَمْزٍ', '244_nashr_ahqaf_dhariyat:yalit');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '376', '(وَاخْتَلَفُوا) فِي: بَصِيرٌ بِمَا تَعْمَلُونَ فَقَرَأَ ابْنُ كَثِيرٍ بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '244_nashr_ahqaf_dhariyat:basir_tamalun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '376', '(وَاخْتَلَفُوا) فِي: يَوْمَ يَقُولُ فَقَرَأَ نَافِعٌ وَأَبُو بَكْرٍ بِالْيَاءِ، وَقَرَأَ الْبَاقُونَ بِالنُّونِ', '244_nashr_ahqaf_dhariyat:yaqul');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '376', '(وَاخْتَلَفُوا) فِي: تُوعَدُونَ فَقَرَأَ ابْنُ كَثِيرٍ بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '244_nashr_ahqaf_dhariyat:tuadun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '376', '(وَاخْتَلَفُوا) فِي: وَأَدْبَارَ السُّجُودِ فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ كَثِيرٍ وَحَمْزَةُ وَخَلَفٌ بِكَسْرِ الْهَمْزَةِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '244_nashr_ahqaf_dhariyat:adbar');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '377', '(وَاخْتَلَفُوا) فِي: مِثْلَ مَا فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَأَبُو بَكْرٍ بِالرَّفْعِ، وَقَرَأَ الْبَاقُونَ بِالنَّصْبِ', '244_nashr_ahqaf_dhariyat:mithl');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '377', '(وَاخْتَلَفُوا) فِي: الصَّاعِقَةُ فَقَرَأَ الْكِسَائِيُّ الصَّعْقَةُ بِإِسْكَانِ الْعَيْنِ مِنْ غَيْرِ أَلِفٍ، وَقَرَأَ الْبَاقُونَ بِكَسْرِ الْعَيْنِ وَأَلِفٍ قَبْلَهَا', '244_nashr_ahqaf_dhariyat:saiqa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '377', '(وَاخْتَلَفُوا) فِي: وَقَوْمَ نُوحٍ فَقَرَأَ أَبُو عَمْرٍو وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِخَفْضِ الْمِيمِ، وَقَرَأَ الْبَاقُونَ بِنَصْبِهَا', '244_nashr_ahqaf_dhariyat:qawm');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 863, 'مَدًا سُكُونُ الْهَمْزِ لِي الخُلْفُ مُلاَ', 'تُبُيِّنَتْ مَعْ إِنْ تُوُلِّيْتُمْ غَلاَ', '[{"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "لي", "persons": ["هشام"], "khulf": true}, {"ramz": "ملا", "persons": ["ابن ذكوان"]}, {"ramz": "غلا", "persons": ["رويس"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 880, 'نَنْكُسْهُ ضُمَّ حَرِّكِ اشْدُدْ كَسْرَ ضَمْ', 'نَلْ فُزْ لِيُنْذِرَ الخِطَابُ ظَلَّ عَمْ', '[{"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "فز", "persons": ["حمزة"]}, {"ramz": "ظل", "persons": ["يعقوب"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 881, 'وَحَرْفَ الاَحْقَافِ لَهُمْ والْخُلْفُ هَلْ', 'بِقَادِرٍ يَقْدِرُ غُصْ الاحْقَافِ ظَلْ', '[{"ramz": "هل", "persons": ["البزي"], "khulf": true}, {"ramz": "غص", "persons": ["رويس"]}, {"ramz": "ظل", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 889, 'خُلْفٌ مَدَا وَيُوعَدُونَ حُزْ دَعَا', 'وَقَافَ دِنْ غَسَّاقٌ الثِقْلُ مَعَا', '[{"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "حز", "persons": ["أبو عمرو"]}, {"ramz": "دعا", "persons": ["ابن كثير"]}, {"ramz": "دن", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 918, 'وَحُسْنًا احْسَانًا كَفَا وَفَصْلُ فِي', 'فِصَالُ ظَبْىٌ نَتَقَبَّلُ يَا صَفِي', '[{"ramz": "كفا", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "ظبي", "persons": ["يعقوب"]}, {"ramz": "صفي", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 919, 'كَهْفٌ سَمَا مَعْ نَتَجَاوَزْ وَاضْمُمَا', 'أَحْسَنُ رَفْعُهُمْ وَنَلْ حَقٌّ لَمَا', '[{"ramz": "كهف", "persons": ["ابن عامر"]}, {"ramz": "سما", "persons": ["نافع", "ابن كثير", "أبو عمرو", "أبو جعفر", "يعقوب"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "حق", "persons": ["ابن كثير", "أبو عمرو", "يعقوب"]}, {"ramz": "لما", "persons": ["هشام"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 920, 'خُلْفٌ نُوَفِّيَهُمُ الْيَا وَتَرَى', 'لِلْغَيْبِ ضُمَّ بَعْدَهُ ارْفَعْ ظَهَرَا', '[{"ramz": "ظهرا", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 921, 'نَصٌّ فَتىً وَقَاتَلُوا ضُمَّ اكْسِرِ', 'وَاقْصُرْ عُلاَ حِمًا وَآسِنِ اقْصُرِ', '[{"ramz": "نص", "persons": ["عاصم"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "علا", "persons": ["حفص"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 922, 'دُمْ آنِفًا خُلْفٌ هُدًا والْحَضْرَمِي', 'تُقَطِّعُوا كَتَفْعَلُوا أَمْلَى اضْمُمِ', '[{"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "هدا", "persons": ["البزي"], "khulf": true}, {"ramz": "الحضرمي", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 923, 'وَاكْسِرْ حِمًا وَحَرِّكِ اليَاءَ حُلاَ', 'أَسْرَارَ فَاكْسِرْ صَحْبُ يَعْلَمْ وَكِلاَ', '[{"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "حلا", "persons": ["أبو عمرو"]}, {"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 924, 'نَبْلُو بِيَا صِفْ سَكِّنِ الثَّانِي غَلاَ', 'لِيُؤْمِنُوا مَعَ الثَّلاَثِ دُمْ حَلاَ', '[{"ramz": "صف", "persons": ["شعبة"]}, {"ramz": "غلا", "persons": ["رويس"]}, {"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "حلا", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 925, 'نُؤْتِيْهِ يَا غِثْ حُزْ كَفَا ضَرًّا فَضُمْ', 'شَفَا اقْصُرِ اكْسِرْ كَلِمَ اللهُ لَهُمْ', '[{"ramz": "غث", "persons": ["رويس"]}, {"ramz": "حز", "persons": ["أبو عمرو"]}, {"ramz": "كفا", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "لهم", "persons": ["هشام"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 926, 'مَا يَعْمَلوُا حُطْ شَطْأَهُ حَرِّكْ دَلا', 'مِزْ آزَرَ اقْصُرِ مَاجِدًا وَالْخُلْفُ لَاَ', '[{"ramz": "حط", "persons": ["أبو عمرو"]}, {"ramz": "دلا", "persons": ["ابن كثير"]}, {"ramz": "مز", "persons": ["ابن ذكوان"]}, {"ramz": "ماجدا", "persons": ["ابن ذكوان"]}, {"ramz": "لا", "persons": ["هشام"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 927, 'تَقَدَّمُوا ضُمُّوا اكْسِرُوا لاَ الحَضْرمِي', 'إِخْوَتِكُمْ جَمْعُ مُثَنَّاهُ ظَمِي', '[{"ramz": "ظمي", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 928, 'وَالحُجُرَاتِ فَتْحُ ضَمِّ الجِيمِ ثَرْ', 'يَأْلِتْكُمُ البَصْرِي وَيَعْلَمُونَ دَرْ', '[{"ramz": "ثر", "persons": ["أبو جعفر"]}, {"ramz": "البصري", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "در", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 929, 'نَقُولُ يَا إِذْ صَحَّ أَدْبَارَ كَسَرْ', 'حِرْمٌ فَتىً مِثْلُ ارْفَعُوا شَفَا صَدَرْ', '[{"ramz": "إذ", "persons": ["نافع"]}, {"ramz": "صح", "persons": ["شعبة"]}, {"ramz": "حرم", "persons": ["نافع", "ابن كثير", "أبو جعفر"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "صدر", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 930, 'صَاعِقَةُ الصَّعْقَةُ رُمْ قَوْمُ اخْفِضَنْ', 'حَسْبُ فَتىً رَاضٍ وَأَتْبَعْنَا حَسَنْ', '[{"ramz": "رم", "persons": ["الكسائي"]}, {"ramz": "حسب", "persons": ["أبو عمرو"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "راض", "persons": ["الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 46:12:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:12:12') AND text = hafs_text('46:12:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:12:12'), hafs_text('46:12:12'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:linudhir'), '2', '372-373', v.n
       FROM w CROSS JOIN (VALUES
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'للبزي من رواية الطبري والفحام والحمامي عن النقاش، وابن بنان عن أبي ربيعة، وابن الحباب'::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, false, 'للبزي من رواية الطبري والفحام والحمامي عن النقاش، وابن بنان عن أبي ربيعة، وابن الحباب'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'للبزي من رواية الطبري والفحام والحمامي عن النقاش، وابن بنان عن أبي ربيعة، وابن الحباب'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'للبزي من رواية الطبري والفحام والحمامي عن النقاش، وابن بنان عن أبي ربيعة، وابن الحباب'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'للبزي من رواية الطبري والفحام والحمامي عن النقاش، وابن بنان عن أبي ربيعة، وابن الحباب'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'للبزي من رواية الطبري والفحام والحمامي عن النقاش، وابن بنان عن أبي ربيعة، وابن الحباب'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'للبزي من رواية الطبري والفحام والحمامي عن النقاش، وابن بنان عن أبي ربيعة، وابن الحباب'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:12:12') AND text = 'لِّتُنذِرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:12:12'), 'لِّتُنذِرَ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:linudhir'), '2', '372-373', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'للبزي من رواية عبد العزيز الفارسي والشنبوذي عن النقاش، ورواية الخزاعي واللهبيين وابن هارون'::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, true, 'للبزي من رواية عبد العزيز الفارسي والشنبوذي عن النقاش، ورواية الخزاعي واللهبيين وابن هارون'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'للبزي من رواية عبد العزيز الفارسي والشنبوذي عن النقاش، ورواية الخزاعي واللهبيين وابن هارون'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'للبزي من رواية عبد العزيز الفارسي والشنبوذي عن النقاش، ورواية الخزاعي واللهبيين وابن هارون'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'للبزي من رواية عبد العزيز الفارسي والشنبوذي عن النقاش، ورواية الخزاعي واللهبيين وابن هارون'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 880) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 881);

-- 46:15:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:15:4') AND text = hafs_text('46:15:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:15:4'), hafs_text('46:15:4'), 'farsh', NULL, true, 'إحسانًا بهمزة مكسورة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:husna'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:15:4') AND text = 'حُسۡنًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:15:4'), 'حُسۡنًا', 'farsh', NULL, false, 'حُسنًا بضم الحاء وإسكان السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:husna'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 918);

-- 46:15:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:15:11') AND text = hafs_text('46:15:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:15:11'), hafs_text('46:15:11'), 'farsh', NULL, true, 'بكسر الفاء وفتح الصاد وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:fisal'), '2', '373', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:15:11') AND text = 'وَفَصۡلُهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:15:11'), 'وَفَصۡلُهُۥ', 'farsh', NULL, false, 'بفتح الفاء وإسكان الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:fisal'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 918);

-- 46:16:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:16:3') AND text = hafs_text('46:16:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:16:3'), hafs_text('46:16:3'), 'farsh', NULL, true, 'بالنون مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nataqabbal'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:16:3') AND text = 'يُتَقَبَّلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:16:3'), 'يُتَقَبَّلُ', 'farsh', NULL, false, 'بالياء مضمومة مبنيًّا للمفعول' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nataqabbal'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 918) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 919);

-- 46:16:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:16:5') AND text = hafs_text('46:16:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:16:5'), hafs_text('46:16:5'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nataqabbal'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:16:5') AND text = 'أَحۡسَنُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:16:5'), 'أَحۡسَنُ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nataqabbal'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 919);

-- 46:16:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:16:8') AND text = hafs_text('46:16:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:16:8'), hafs_text('46:16:8'), 'farsh', NULL, true, 'بالنون مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nataqabbal'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:16:8') AND text = 'وَيُتَجَاوَزُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:16:8'), 'وَيُتَجَاوَزُ', 'farsh', NULL, false, 'بالياء مضمومة مبنيًّا للمفعول' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nataqabbal'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 918) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 919);

-- 46:19:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:19:5') AND text = hafs_text('46:19:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:19:5'), hafs_text('46:19:5'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:liyuwaffi'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الحلواني'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:19:5') AND text = 'وَلِنُوَفِّيَهُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:19:5'), 'وَلِنُوَفِّيَهُمۡ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:liyuwaffi'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني عن أصحابه'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الداجوني عن أصحابه'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية الداجوني عن أصحابه'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني عن أصحابه'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني عن أصحابه'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني عن أصحابه'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني عن أصحابه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 919) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 920);

-- 46:25:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:25:8') AND text = hafs_text('46:25:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:25:8'), hafs_text('46:25:8'), 'farsh', NULL, true, 'بياء مضمومة ورفع مساكنهم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yura'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:25:8') AND text = 'تَرَىٰٓ إِلَّا مَسَٰكِنَهُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:25:8'), 'تَرَىٰٓ إِلَّا مَسَٰكِنَهُمۡ', 'farsh', NULL, false, 'بتاء مفتوحة ونصب مساكنهم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yura'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 920) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 921);

-- 46:25:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:25:9') AND text = hafs_text('46:25:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:25:9'), hafs_text('46:25:9'), 'farsh', NULL, true, 'بياء مضمومة ورفع مساكنهم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yura'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:25:9') AND text = 'تَرَىٰٓ إِلَّا مَسَٰكِنَهُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:25:9'), 'تَرَىٰٓ إِلَّا مَسَٰكِنَهُمۡ', 'farsh', NULL, false, 'بتاء مفتوحة ونصب مساكنهم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yura'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 920) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 921);

-- 46:25:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:25:10') AND text = hafs_text('46:25:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:25:10'), hafs_text('46:25:10'), 'farsh', NULL, true, 'بياء مضمومة ورفع مساكنهم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yura'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('46:25:10') AND text = 'تَرَىٰٓ إِلَّا مَسَٰكِنَهُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('46:25:10'), 'تَرَىٰٓ إِلَّا مَسَٰكِنَهُمۡ', 'farsh', NULL, false, 'بتاء مفتوحة ونصب مساكنهم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yura'), '2', '373', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 920) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 921);

-- 47:4:32
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:4:32') AND text = hafs_text('47:4:32') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:4:32'), hafs_text('47:4:32'), 'farsh', NULL, true, 'بضم القاف وكسر التاء بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:qutilu'), '2', '374', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:4:32') AND text = 'قَٰتَلُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:4:32'), 'قَٰتَلُواْ', 'farsh', NULL, false, 'بفتح القاف والتاء وألف بينهما' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:qutilu'), '2', '374', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 921);

-- 47:15:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:15:11') AND text = hafs_text('47:15:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:15:11'), hafs_text('47:15:11'), 'farsh', NULL, true, 'بمد الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:asin'), '2', '374', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:15:11') AND text = 'أَسِنࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:15:11'), 'أَسِنࣲ', 'farsh', NULL, false, 'بقصر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:asin'), '2', '374', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 921) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 922);

-- 47:22:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:22:4') AND text = hafs_text('47:22:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:22:4'), hafs_text('47:22:4'), 'farsh', NULL, true, 'بفتح التاء والواو واللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tawallaytum'), '2', '374', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:22:4') AND text = 'تُوُلِّيتُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:22:4'), 'تُوُلِّيتُمۡ', 'farsh', NULL, false, 'بضم التاء والواو وكسر اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tawallaytum'), '2', '374', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 863);

-- 47:22:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:22:9') AND text = hafs_text('47:22:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:22:9'), hafs_text('47:22:9'), 'farsh', NULL, true, 'بضم التاء وفتح القاف وكسر الطاء مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuqattiu'), '2', '374', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:22:9') AND text = 'وَتَقۡطَعُوٓاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:22:9'), 'وَتَقۡطَعُوٓاْ', 'farsh', NULL, false, 'بفتح التاء وإسكان القاف وفتح الطاء مخففة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuqattiu'), '2', '374', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 922);

-- 47:25:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:25:15') AND text = hafs_text('47:25:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:25:15'), hafs_text('47:25:15'), 'farsh', NULL, true, 'بفتح الهمزة واللام وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:umli'), '2', '374', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:25:15') AND text = 'وَأُمۡلِيَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:25:15'), 'وَأُمۡلِيَ', 'farsh', NULL, false, 'بضم الهمزة وكسر اللام وفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:umli'), '2', '374', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 922) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 923);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:25:15') AND text = 'وَأُمۡلِي' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:25:15'), 'وَأُمۡلِي', 'farsh', NULL, false, 'بضم الهمزة وكسر اللام وإسكان الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:umli'), '2', '374', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 922) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 923);

-- 47:26:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:26:15') AND text = hafs_text('47:26:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:26:15'), hafs_text('47:26:15'), 'farsh', NULL, true, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:israr'), '2', '374', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:26:15') AND text = 'أَسۡرَارَهُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:26:15'), 'أَسۡرَارَهُمۡ', 'farsh', NULL, false, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:israr'), '2', '374', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 923);

-- 47:31:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:31:1') AND text = hafs_text('47:31:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:31:1'), hafs_text('47:31:1'), 'farsh', NULL, true, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nablu'), '2', '375', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:31:1') AND text = 'وَلَيَبۡلُوَنَّكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:31:1'), 'وَلَيَبۡلُوَنَّكُمۡ', 'farsh', NULL, false, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nablu'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 923) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 924);

-- 47:31:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:31:3') AND text = hafs_text('47:31:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:31:3'), hafs_text('47:31:3'), 'farsh', NULL, true, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nablu'), '2', '375', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:31:3') AND text = 'يَعۡلَمَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:31:3'), 'يَعۡلَمَ', 'farsh', NULL, false, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nablu'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 923) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 924);

-- 47:31:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:31:7') AND text = hafs_text('47:31:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:31:7'), hafs_text('47:31:7'), 'farsh', NULL, true, 'بالنون وفتح الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nablu'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:31:7') AND text = 'وَيَبۡلُوَاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:31:7'), 'وَيَبۡلُوَاْ', 'farsh', NULL, false, 'بالياء وفتح الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nablu'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 923) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 924);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('47:31:7') AND text = 'وَنَبۡلُوۡاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('47:31:7'), 'وَنَبۡلُوۡاْ', 'farsh', NULL, false, 'بالنون وإسكان الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:nablu'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 923) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 924);

-- 48:9:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:9:1') AND text = hafs_text('48:9:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:9:1'), hafs_text('48:9:1'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuminu'), '2', '375', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:9:1') AND text = 'لِّيُؤۡمِنُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:9:1'), 'لِّيُؤۡمِنُواْ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuminu'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 924);

-- 48:9:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:9:4') AND text = hafs_text('48:9:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:9:4'), hafs_text('48:9:4'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuminu'), '2', '375', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:9:4') AND text = 'وَيُعَزِّرُوهُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:9:4'), 'وَيُعَزِّرُوهُ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuminu'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 924);

-- 48:9:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:9:5') AND text = hafs_text('48:9:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:9:5'), hafs_text('48:9:5'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuminu'), '2', '375', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:9:5') AND text = 'وَيُوَقِّرُوهُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:9:5'), 'وَيُوَقِّرُوهُ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuminu'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 924);

-- 48:9:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:9:6') AND text = hafs_text('48:9:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:9:6'), hafs_text('48:9:6'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuminu'), '2', '375', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:9:6') AND text = 'وَيُسَبِّحُوهُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:9:6'), 'وَيُسَبِّحُوهُ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuminu'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 924);

-- 48:10:23
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:10:23') AND text = hafs_text('48:10:23') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:10:23'), hafs_text('48:10:23'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:fasayutihi'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:10:23') AND text = 'فَسَنُؤۡتِيهِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:10:23'), 'فَسَنُؤۡتِيهِ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:fasayutihi'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 925);

-- 48:11:27
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:11:27') AND text = hafs_text('48:11:27') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:11:27'), hafs_text('48:11:27'), 'farsh', NULL, true, 'بفتح الضاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:darr'), '2', '375', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:11:27') AND text = 'ضُرًّا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:11:27'), 'ضُرًّا', 'farsh', NULL, false, 'بضم الضاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:darr'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 925);

-- 48:15:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:15:13') AND text = hafs_text('48:15:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:15:13'), hafs_text('48:15:13'), 'farsh', NULL, true, 'بفتح اللام وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:kalam'), '2', '375', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:15:13') AND text = 'كَلِمَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:15:13'), 'كَلِمَ', 'farsh', NULL, false, 'بكسر اللام بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:kalam'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 925);

-- 48:24:18
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:24:18') AND text = hafs_text('48:24:18') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:24:18'), hafs_text('48:24:18'), 'farsh', NULL, true, 'بالتاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tamalun_basira'), '2', '375', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:24:18') AND text = 'يَعۡمَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:24:18'), 'يَعۡمَلُونَ', 'farsh', NULL, false, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tamalun_basira'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 926);

-- 48:29:34
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:29:34') AND text = hafs_text('48:29:34') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:29:34'), hafs_text('48:29:34'), 'farsh', NULL, true, 'بإسكان الطاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:shata'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:29:34') AND text = 'شَطَـَٔهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:29:34'), 'شَطَـَٔهُۥ', 'farsh', NULL, false, 'بفتح الطاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:shata'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 926);

-- 48:29:35
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:29:35') AND text = hafs_text('48:29:35') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:29:35'), hafs_text('48:29:35'), 'farsh', NULL, true, 'بمد الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:azar'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الحلواني'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('48:29:35') AND text = 'فَأَزَرَهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('48:29:35'), 'فَأَزَرَهُۥ', 'farsh', NULL, false, 'بقصر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:azar'), '2', '375', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الداجوني عن أصحابه'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية الداجوني عن أصحابه'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 926);

-- 49:1:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:1:5') AND text = hafs_text('49:1:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:1:5'), hafs_text('49:1:5'), 'farsh', NULL, true, 'بضم التاء وكسر الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuqaddimu'), '2', '375-376', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:1:5') AND text = 'تَقَدَّمُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:1:5'), 'تَقَدَّمُواْ', 'farsh', NULL, false, 'بفتح التاء والدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuqaddimu'), '2', '375-376', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 927);

-- 49:4:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:4:6') AND text = hafs_text('49:4:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:4:6'), hafs_text('49:4:6'), 'farsh', NULL, true, 'بضم الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:hujurat'), '2', '376', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:4:6') AND text = 'ٱلۡحُجَرَٰتِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:4:6'), 'ٱلۡحُجَرَٰتِ', 'farsh', NULL, false, 'بفتح الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:hujurat'), '2', '376', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 928);

-- 49:10:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:10:6') AND text = hafs_text('49:10:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:10:6'), hafs_text('49:10:6'), 'farsh', NULL, true, 'أخويكم على التثنية' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:akhawayn'), '2', '376', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:10:6') AND text = 'إِخۡوَتِكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:10:6'), 'إِخۡوَتِكُمۡ', 'farsh', NULL, false, 'إخوتكم على الجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:akhawayn'), '2', '376', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 927);

-- 49:14:20
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:14:20') AND text = hafs_text('49:14:20') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:14:20'), hafs_text('49:14:20'), 'farsh', NULL, true, 'بغير همز' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yalit'), '2', '376', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:14:20') AND text = 'يَأۡلِتۡكُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:14:20'), 'يَأۡلِتۡكُم', 'farsh', NULL, false, 'بهمزة ساكنة بعد الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yalit'), '2', '376', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 928);

-- 49:18:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:18:10') AND text = hafs_text('49:18:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:18:10'), hafs_text('49:18:10'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:basir_tamalun'), '2', '376', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('49:18:10') AND text = 'يَعۡمَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('49:18:10'), 'يَعۡمَلُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:basir_tamalun'), '2', '376', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 928);

-- 50:30:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('50:30:2') AND text = hafs_text('50:30:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('50:30:2'), hafs_text('50:30:2'), 'farsh', NULL, true, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yaqul'), '2', '376', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('50:30:2') AND text = 'يَقُولُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('50:30:2'), 'يَقُولُ', 'farsh', NULL, false, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:yaqul'), '2', '376', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 929);

-- 50:32:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('50:32:3') AND text = hafs_text('50:32:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('50:32:3'), hafs_text('50:32:3'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuadun'), '2', '376', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('50:32:3') AND text = 'يُوعَدُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('50:32:3'), 'يُوعَدُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:tuadun'), '2', '376', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 889);

-- 50:40:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('50:40:4') AND text = hafs_text('50:40:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('50:40:4'), hafs_text('50:40:4'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:adbar'), '2', '376', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('50:40:4') AND text = 'وَإِدۡبَٰرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('50:40:4'), 'وَإِدۡبَٰرَ', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:adbar'), '2', '376', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 929);

-- 51:23:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('51:23:6') AND text = hafs_text('51:23:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('51:23:6'), hafs_text('51:23:6'), 'farsh', NULL, true, 'بنصب اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:mithl'), '2', '377', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('51:23:6') AND text = 'مِّثۡلُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('51:23:6'), 'مِّثۡلُ', 'farsh', NULL, false, 'برفع اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:mithl'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 929);

-- 51:44:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('51:44:6') AND text = hafs_text('51:44:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('51:44:6'), hafs_text('51:44:6'), 'farsh', NULL, true, 'بإثبات الألف وكسر العين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:saiqa'), '2', '377', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('51:44:6') AND text = 'ٱلصَّعۡقَةُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('51:44:6'), 'ٱلصَّعۡقَةُ', 'farsh', NULL, false, 'بحذف الألف وإسكان العين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:saiqa'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 930);

-- 51:46:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('51:46:1') AND text = hafs_text('51:46:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('51:46:1'), hafs_text('51:46:1'), 'farsh', NULL, true, 'بنصب الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:qawm'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('51:46:1') AND text = 'وَقَوۡمِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('51:46:1'), 'وَقَوۡمِ', 'farsh', NULL, false, 'بخفض الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '244_nashr_ahqaf_dhariyat:qawm'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 930);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '244_nashr_ahqaf_dhariyat:%';
