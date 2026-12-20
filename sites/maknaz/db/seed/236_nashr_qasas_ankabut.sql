-- مولَّد بـ scripts/gen_farsh.py من data/farsh/236_nashr_qasas_ankabut.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (٣٧): القصص والعنكبوت
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '341', '(وَاخْتَلَفُوا) فِي: وَنُرِيَ فِرْعَوْنَ وَهَامَانَ وَجُنُودَهُمَا فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِالْيَاءِ وَفَتْحِهَا، وَإِمَالَةِ فَتْحَةِ الرَّاءِ بَعْدَهَا وَرَفْعِ الْأَسْمَاءِ الثَّلَاثَةِ، وَقَرَأَ الْبَاقُونَ بِالنُّونِ وَضَمِّهَا وَكَسْرِ الرَّاءِ وَفَتْحِ الْيَاءِ، وَنَصْبِ الْأَسْمَاءِ الثَّلَاثَةِ.', '236_nashr_qasas_ankabut:nuri');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '341', '(وَاخْتَلَفُوا) فِي: وَحَزَنًا فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِضَمِّ الْحَاءِ، وَإِسْكَانِ الزَّايِ وَقَرَأَ الْبَاقُونَ بِفَتْحِهِمَا', '236_nashr_qasas_ankabut:hazan');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '341', '(وَاخْتَلَفُوا) فِي: يُصْدِرَ الرِّعَاءُ فَقَرَأَ أَبُو جَعْفَرٍ وَابْنُ عَامِرٍ بِفَتْحِ الْيَاءِ وَضَمِّ الدَّالِ، وَقَرَأَ الْبَاقُونَ بِضَمِّ الْيَاءِ وَكَسْرِ الدَّالِ', '236_nashr_qasas_ankabut:yasdur');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '341', '(وَاخْتَلَفُوا) فِي: جَذْوَةٍ فَقَرَأَ عَاصِمٌ بِفَتْحِ الْجِيمِ، وَقَرَأَ حَمْزَةُ وَخَلَفٌ بِضَمِّهَا، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '236_nashr_qasas_ankabut:jadhwa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '341', '(وَاخْتَلَفُوا) فِي: الرَّهْبِ فَقَرَأَ الْمَدَنِيَّانِ، وَالْبَصْرِيَّانِ، وَابْنُ كَثِيرٍ بِفَتْحِ الرَّاءِ وَالْهَاءِ، وَرَوَاهُ حَفْصٌ بِفَتْحِ الرَّاءِ، وَإِسْكَانِ الْهَاءِ، وَقَرَأَ الْبَاقُونَ بِضَمِّ الرَّاءِ، وَإِسْكَانِ الْهَاءِ', '236_nashr_qasas_ankabut:rahb');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '341', '(وَاخْتَلَفُوا) فِي: يُصَدِّقُنِي فَقَرَأَ عَاصِمٌ وَحَمْزَةُ بِرَفْعِ الْقَافِ، وَقَرَأَ الْبَاقُونَ بِالْجَزْمِ.', '236_nashr_qasas_ankabut:yusaddiq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '341', '(وَاخْتَلَفُوا) فِي: وَقَالَ مُوسَى فَقَرَأَ ابْنُ كَثِيرٍ بِغَيْرِ وَاوٍ قَبْلَ (قَالَ) ... وَقَرَأَ الْبَاقُونَ بِالْوَاوِ', '236_nashr_qasas_ankabut:waqala');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '341-342', '(وَاخْتَلَفُوا) فِي: قَالُوا سِحْرَانِ فَقَرَأَ الْكُوفِيُّونَ سِحْرَانِ بِكَسْرِ السِّينِ، وَإِسْكَانِ الْحَاءِ مِنْ غَيْرِ أَلِفٍ قَبْلَهَا، وَقَرَأَ الْبَاقُونَ بِفَتْحِ السِّينِ وَأَلِفٍ بَعْدَهَا وَكَسْرِ الْحَاءِ.', '236_nashr_qasas_ankabut:sihran');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '342', '(وَاخْتَلَفُوا) فِي: يُجْبَى فَقَرَأَ الْمَدَنِيَّانِ وَرُوَيْسٌ بِالتَّاءِ عَلَى التَّأْنِيثِ، وَقَرَأَ الْبَاقُونَ بِالْيَاءِ عَلَى التَّذْكِيرِ', '236_nashr_qasas_ankabut:yujba');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '342', '(وَاخْتَلَفُوا) فِي: أَفَلَا تَعْقِلُونَ، فَرَوَى الدُّورِيُّ عَنْ أَبِي عَمْرٍو بِالْغَيْبِ، وَاخْتُلِفَ عَنِ السُّوسِيِّ عَنْهُ، فَالَّذِي قَطَعَ لَهُ بِهِ كَثِيرٌ مِنَ الْأَئِمَّةِ أَصْحَابِ الْكُتُبِ - الْغَيْبُ ... وَقَطَعَ لَهُ آخَرُونَ بِالْخِطَابِ كَالْأُسْتَاذِ أَبِي طَاهِرِ بْنِ سَوَّارٍ وَالْحَافِظِ أَبِي الْعَلَاءِ ... وَبِهِمَا آخُذُ فِي رِوَايَةِ السُّوسِيِّ لِثُبُوتِ ذَلِكَ عِنْدِي عَنْهُ نَصًّا وَأَدَاءً، وَبِالْخِطَابِ قَرَأَ الْبَاقُونَ', '236_nashr_qasas_ankabut:taqilun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '342', '(وَاخْتَلَفُوا) فِي: لَخَسَفَ بِنَا فَقَرَأَ يَعْقُوبُ وَحَفْصٌ بِفَتْحِ الْخَاءِ وَالسِّينِ، وَقَرَأَ الْبَاقُونَ بِضَمِّ الْخَاءِ وَكَسْرِ السِّينِ', '236_nashr_qasas_ankabut:khusif');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '343', '(وَاخْتَلَفُوا) فِي: أَوَلَمْ يَرَوْا كَيْفَ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِالْخِطَابِ، وَاخْتُلِفَ عَنْ أَبِي بَكْرٍ، فَرَوَى عَنْهُ يَحْيَى بْنُ آدَمَ كَذَلِكَ ... وَرَوَى عَنْهُ الْعُلَيْمِيُّ بِالْغَيْبِ ... وَبِذَلِكَ قَرَأَ الْبَاقُونَ.', '236_nashr_qasas_ankabut:yaraw');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '343', '(وَاخْتَلَفُوا) فِي: النَّشْأَةَ هُنَا وَالنَّجْمِ وَالْوَاقِعَةِ فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو عَمْرٍو فِي الثَّلَاثَةِ بِأَلِفٍ بَعْدَ الشِّينِ، وَقَرَأَ الْبَاقُونَ بِإِسْكَانِ الشِّينِ مِنْ غَيْرِ أَلِفٍ فِيهَا', '236_nashr_qasas_ankabut:nashaa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '343', '(وَاخْتَلَفُوا) فِي: مَوَدَّةَ بَيْنِكُمْ فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو عَمْرٍو وَالْكِسَائِيُّ وَرُوَيْسٌ بِرَفْعِ مَوَدَّةَ مِنْ غَيْرِ تَنْوِينٍ وَخَفْضِ بَيْنِكُمْ، وَكَذَا قَرَأَ حَمْزَةُ وَحَفْصٌ وَرَوْحٌ إِلَّا أَنَّهُمْ نَصَبُوا مَوَدَّةَ، وَقَرَأَ الْبَاقُونَ بِنَصْبِهَا مُنَوَّنَةً، وَنَصْبِ " بَيْنَكُمْ "', '236_nashr_qasas_ankabut:mawadda');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '343', '(وَاخْتَلَفُوا) فِي: إِنَّا مُنْزِلُونَ فَقَرَأَ ابْنُ عَامِرٍ بِتَشْدِيدِ الزَّايِ وَقَرَأَ الْبَاقُونَ بِتَخْفِيفِهَا', '236_nashr_qasas_ankabut:munzilun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '343', '(وَاخْتَلَفُوا) فِي: يَعْلَمُ مَا يَدْعُونَ فَقَرَأَ عَاصِمٌ، وَالْبَصْرِيَّانِ يَدْعُونَ بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '236_nashr_qasas_ankabut:yadun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '343', '(وَاخْتَلَفُوا) فِي: آيَاتٌ مِنْ رَبِّهِ فَقَرَأَ ابْنُ كَثِيرٍ وَحَمْزَةُ وَالْكِسَائِيِّ وَخَلَفٌ وَأَبُو بَكْرٍ (آيَةٌ) بِالتَّوْحِيدِ، وَقَرَأَ الْبَاقُونَ بِالْجَمْعِ.', '236_nashr_qasas_ankabut:ayat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '343', '(وَاخْتَلَفُوا) فِي: وَيَقُولُ ذُوقُوا فَقَرَأَ نَافِعٌ، وَالْكُوفِيُّونَ بِالْيَاءِ، وَقَرَأَ الْبَاقُونَ بِالنُّونِ.', '236_nashr_qasas_ankabut:naqul');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '343', '(وَاخْتَلَفُوا) فِي: يَرْجِعُونَ، فَرَوَى أَبُو بَكْرٍ بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ، وَيَعْقُوبُ عَلَى أَصْلِهِ فِي فَتْحِ التَّاءِ وَكَسْرِ الْجِيمِ.', '236_nashr_qasas_ankabut:turjaun57');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '343-344', '(وَاخْتَلَفُوا) فِي: لَنُبَوِّئَنَّهُمْ مِنَ الْجَنَّةِ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ بِالثَّاءِ الْمُثَلَّثَةِ سَاكِنَةً بَعْدَ النُّونِ وَإِبْدَالِ الْهَمْزَةِ يَاءً ... وَقَرَأَ الْبَاقُونَ بِالْبَاءِ الْمُوَحَّدَةِ وَالْهَمْزِ ... وَتَقَدَّمَ إِبْدَالُ هَمْزَتِهِ لِأَبِي جَعْفَرٍ فِي الْهَمْزِ الْمُفْرَدِ.', '236_nashr_qasas_ankabut:nubawwi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '344', '(وَاخْتَلَفُوا) فِي: وَلِيَتَمَتَّعُوا فَقَرَأَ ابْنُ كَثِيرٍ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَقَالُونُ بِإِسْكَانِ اللَّامِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '236_nashr_qasas_ankabut:walyatamattau');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 536, 'حَقًّا وَضُمَّ اشْدُدْ لِبَاقٍ واشْدُدُوا', 'مُنَزَّلِينَ مُنْزِلُونَ كَبَّدُوا', '[{"ramz": "حقا", "persons": ["ابن كثير", "أبو عمرو", "يعقوب"]}, {"ramz": "كبدوا", "persons": ["ابن عامر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 723, 'رَوَى الخِطَابُ وَاْلأَخِيْرُ كَمْ ظَرُفْ', 'فَتًى تَرَوْا كَيْفَ شَفَا وَالْخُلْفَ صِفْ', '[{"ramz": "روى", "persons": ["الكسائي", "خلف"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "ظرف", "persons": ["يعقوب"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "صف", "persons": ["شعبة"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 800, 'دَانٍ شَفَا يَدْعُوا كَلُقْمَانَ حِمَا', 'صَحْبٌ وَالاُخْرَى ظَنَّ عَنْكَبَا نَمَا', '[{"ramz": "دان", "persons": ["ابن كثير"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "ظن", "persons": ["يعقوب"]}, {"ramz": "نما", "persons": ["عاصم"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 801, 'حِمًا أَمَانَاتٍ مَعًا وَحِّدْ دَعَمْ', 'صَلاَتِهِمْ شَفَا وَعَظْمُ العَظْمِ كَمْ', '[{"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "دعم", "persons": ["ابن كثير"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "كم", "persons": ["ابن عامر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 836, 'عُدْ يَفْعَلُوا حَقًّا وَخُلْفٌ صُرِفَا', 'كَمْ نُرِيَ الْيَا مَعَ فَتْحَيْهِ شَفَا', '[{"ramz": "عد", "persons": ["حفص"]}, {"ramz": "حقا", "persons": ["ابن كثير", "أبو عمرو", "يعقوب"]}, {"ramz": "صرفا", "persons": ["شعبة"], "khulf": true}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 837, 'وَرَفْعُهُمُ بَعْدُ الثَّلاَثَ وَحَزَنْ', 'ضُمَّ وَسَكِّنْ عَنْهُمُ يَصْدُرَ حَنْ', '[{"ramz": "حن", "persons": ["أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 838, 'ثِبْ كِدْ بِفَتْحِ الضَّمِّ وَالكَسْرُ يُضَمْ', 'وَجَذْوَةٍ ضُمَّ فَتىً وَالفَتْحَ نَمْ', '[{"ramz": "ثب", "persons": ["أبو جعفر"]}, {"ramz": "كد", "persons": ["ابن عامر"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "نم", "persons": ["عاصم"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 839, 'وَالرَّهْبِ ضُمَّ صُحْبَةٌ كَمْ سَكَّنَا', 'كَنْزٌ يُصَدِّقْ رَفْعُ جَزْمٍ نَلْ فَنَا', '[{"ramz": "صحبة", "persons": ["شعبة", "حمزة", "الكسائي", "خلف"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "كنز", "persons": ["ابن عامر", "عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "فنا", "persons": ["حمزة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 840, 'وَقَالَ مُوسَى الوَاوَ دَعْ دُمْ سَاحِرًا', 'سِحْرَانِ كُوفٍ يَعْقِلُوا طِبْ يَاسِرا', '[{"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "كوف", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "طب", "persons": ["الدوري"]}, {"ramz": "ياسرا", "persons": ["السوسي"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 841, 'خُلْفٌ وَيُجْبَى أَنَّثُوا مَدًا غَبَا', 'وَخُسِفَ الْمَجْهُولُ سَمِّ عَنْ ظَبَا', '[{"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "غبا", "persons": ["رويس"]}, {"ramz": "عن", "persons": ["حفص"]}, {"ramz": "ظبا", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 842, 'وَالنَّشْأَةَ امْدُدْ حَيْثُ جَا حِفْظٌ دَنَا', 'مَوَدَّةً رَفْعٌ غِنًا حَبْرٌ رَنَا', '[{"ramz": "حفظ", "persons": ["أبو عمرو"]}, {"ramz": "دنا", "persons": ["ابن كثير"]}, {"ramz": "غنا", "persons": ["رويس"]}, {"ramz": "حبر", "persons": ["ابن كثير", "أبو عمرو"]}, {"ramz": "رنا", "persons": ["الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 843, 'وَنَوِّنِ انْصِبْ بَيْنَكُمْ عَمَّ صَفَا', 'آيَاتٌ التَّوْحِيدُ صُحْبَةٌ دَفَا', '[{"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "صفا", "persons": ["شعبة", "خلف"]}, {"ramz": "صحبة", "persons": ["شعبة", "حمزة", "الكسائي", "خلف"]}, {"ramz": "دفا", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 844, 'نَقُولُ بَعْدُ الْيَا كَفَى اتْلُ يُرْجَعُوا', 'صَدْرٌ وَتَحْتُ صَفْوُ حُلْوٍ شَرَعُوا', '[{"ramz": "كفى", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "اتل", "persons": ["نافع"]}, {"ramz": "صدر", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 845, 'لَنُثْوِيَنَّ الْبَاءَ ثَلِّثْ مُبْدِلاَ', 'شَفَا وَسَكِّنْ كَسْرَ وَلْ شَفَا بَلاَ', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "بلا", "persons": ["قالون"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 846, 'دُمْ ثَانِ عَاقِبَةُ رَفْعُهَا سَمَا', 'لِلْعَالَمِينَ اكْسِرْ عِدًا تُرْبُوا ظَمَا', '[{"ramz": "دم", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 28:6:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:6:5') AND text = hafs_text('28:6:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:6:5'), hafs_text('28:6:5'), 'farsh', NULL, true, 'بالنون المضمومة وكسر الراء وفتح الياء ونصب ما بعده' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nuri'), '2', '341', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:6:5') AND text = 'وَيَرَىٰ فِرۡعَوۡنُ وَهَٰمَٰنُ وَجُنُودُهُمَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:6:5'), 'وَيَرَىٰ فِرۡعَوۡنُ وَهَٰمَٰنُ وَجُنُودُهُمَا', 'farsh', NULL, false, 'بالياء المفتوحة وفتح الراء وألف بعدها ورفع ما بعده' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nuri'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 836) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 837);

-- 28:6:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:6:6') AND text = hafs_text('28:6:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:6:6'), hafs_text('28:6:6'), 'farsh', NULL, true, 'بالنون المضمومة وكسر الراء وفتح الياء ونصب ما بعده' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nuri'), '2', '341', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:6:6') AND text = 'وَيَرَىٰ فِرۡعَوۡنُ وَهَٰمَٰنُ وَجُنُودُهُمَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:6:6'), 'وَيَرَىٰ فِرۡعَوۡنُ وَهَٰمَٰنُ وَجُنُودُهُمَا', 'farsh', NULL, false, 'بالياء المفتوحة وفتح الراء وألف بعدها ورفع ما بعده' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nuri'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 836) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 837);

-- 28:6:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:6:7') AND text = hafs_text('28:6:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:6:7'), hafs_text('28:6:7'), 'farsh', NULL, true, 'بالنون المضمومة وكسر الراء وفتح الياء ونصب ما بعده' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nuri'), '2', '341', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:6:7') AND text = 'وَيَرَىٰ فِرۡعَوۡنُ وَهَٰمَٰنُ وَجُنُودُهُمَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:6:7'), 'وَيَرَىٰ فِرۡعَوۡنُ وَهَٰمَٰنُ وَجُنُودُهُمَا', 'farsh', NULL, false, 'بالياء المفتوحة وفتح الراء وألف بعدها ورفع ما بعده' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nuri'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 836) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 837);

-- 28:6:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:6:8') AND text = hafs_text('28:6:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:6:8'), hafs_text('28:6:8'), 'farsh', NULL, true, 'بالنون المضمومة وكسر الراء وفتح الياء ونصب ما بعده' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nuri'), '2', '341', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:6:8') AND text = 'وَيَرَىٰ فِرۡعَوۡنُ وَهَٰمَٰنُ وَجُنُودُهُمَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:6:8'), 'وَيَرَىٰ فِرۡعَوۡنُ وَهَٰمَٰنُ وَجُنُودُهُمَا', 'farsh', NULL, false, 'بالياء المفتوحة وفتح الراء وألف بعدها ورفع ما بعده' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nuri'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 836) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 837);

-- 28:8:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:8:7') AND text = hafs_text('28:8:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:8:7'), hafs_text('28:8:7'), 'farsh', NULL, true, 'بفتح الحاء والزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:hazan'), '2', '341', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:8:7') AND text = 'وَحُزۡنًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:8:7'), 'وَحُزۡنًا', 'farsh', NULL, false, 'بضم الحاء وإسكان الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:hazan'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 837);

-- 28:29:23
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:29:23') AND text = hafs_text('28:29:23') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:29:23'), hafs_text('28:29:23'), 'farsh', NULL, true, 'بفتح الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:jadhwa'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:29:23') AND text = 'جُذۡوَةٖ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:29:23'), 'جُذۡوَةٖ', 'farsh', NULL, false, 'بضم الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:jadhwa'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 838);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:29:23') AND text = 'جِذۡوَةٖ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:29:23'), 'جِذۡوَةٖ', 'farsh', NULL, false, 'بكسر الجيم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:jadhwa'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 838);

-- 28:32:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:32:14') AND text = hafs_text('28:32:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:32:14'), hafs_text('28:32:14'), 'farsh', NULL, true, 'بفتح الراء وسكون الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:rahb'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:32:14') AND text = 'ٱلرَّهَبِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:32:14'), 'ٱلرَّهَبِ', 'farsh', NULL, false, 'بفتح الراء والهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:rahb'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 839);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:32:14') AND text = 'ٱلرُّهۡبِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:32:14'), 'ٱلرُّهۡبِ', 'farsh', NULL, false, 'بضم الراء وسكون الهاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:rahb'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 839);

-- 28:34:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:34:10') AND text = hafs_text('28:34:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:34:10'), hafs_text('28:34:10'), 'farsh', NULL, true, 'برفع القاف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:yusaddiq'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:34:10') AND text = 'يُصَدِّقۡنِيٓ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:34:10'), 'يُصَدِّقۡنِيٓ', 'farsh', NULL, false, 'بإسكان القاف جزمًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:yusaddiq'), '2', '341', v.n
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
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 839);

-- 28:37:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:37:1') AND text = hafs_text('28:37:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:37:1'), hafs_text('28:37:1'), 'farsh', NULL, true, 'بالواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:waqala'), '2', '341', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:37:1') AND text = 'قَالَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:37:1'), 'قَالَ', 'farsh', NULL, false, 'بحذف الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:waqala'), '2', '341', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 840);

-- 28:48:21
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:48:21') AND text = hafs_text('28:48:21') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:48:21'), hafs_text('28:48:21'), 'farsh', NULL, true, 'بكسر السين وإسكان الحاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:sihran'), '2', '341-342', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:48:21') AND text = 'سَٰحِرَانِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:48:21'), 'سَٰحِرَانِ', 'farsh', NULL, false, 'بفتح السين وألف بعدها وكسر الحاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:sihran'), '2', '341-342', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 840);

-- 28:57:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:57:14') AND text = hafs_text('28:57:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:57:14'), hafs_text('28:57:14'), 'farsh', NULL, true, 'بالياء التحتية' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:yujba'), '2', '342', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:57:14') AND text = 'تُجۡبَىٰٓ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:57:14'), 'تُجۡبَىٰٓ', 'farsh', NULL, false, 'بالتاء الفوقية' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:yujba'), '2', '342', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 841);

-- 28:60:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:60:15') AND text = hafs_text('28:60:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:60:15'), hafs_text('28:60:15'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:taqilun'), '2', '342', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text),
         (person('السوسي'), riwaya('أبو عمرو', 'السوسي'), NULL::int, true, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'للسوسي من طريق ابن سوار وأبي العلاء، والوجهان مأخوذ بهما له'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:60:15') AND text = 'يَعۡقِلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:60:15'), 'يَعۡقِلُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:taqilun'), '2', '342', v.n
       FROM w CROSS JOIN (VALUES
         (person('الدوري'), riwaya('أبو عمرو', 'الدوري'), NULL::int, false, 'للسوسي من طريق كثير من أصحاب الكتب كالداني وابن غلبون وابن شريح ومكي'::text),
         (person('السوسي'), riwaya('أبو عمرو', 'السوسي'), NULL::int, true, 'للسوسي من طريق كثير من أصحاب الكتب كالداني وابن غلبون وابن شريح ومكي'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 840) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 841);

-- 28:82:21
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:82:21') AND text = hafs_text('28:82:21') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:82:21'), hafs_text('28:82:21'), 'farsh', NULL, true, 'بفتح الخاء والسين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:khusif'), '2', '342', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('28:82:21') AND text = 'لَخُسِفَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('28:82:21'), 'لَخُسِفَ', 'farsh', NULL, false, 'بضم الخاء وكسر السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:khusif'), '2', '342', v.n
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
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 841);

-- 29:19:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:19:2') AND text = hafs_text('29:19:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:19:2'), hafs_text('29:19:2'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:yaraw'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لأبي بكر من رواية العليمي'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لأبي بكر من رواية العليمي'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لأبي بكر من رواية العليمي'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لأبي بكر من رواية العليمي'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لأبي بكر من رواية العليمي'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لأبي بكر من رواية العليمي'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لأبي بكر من رواية العليمي'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لأبي بكر من رواية العليمي'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:19:2') AND text = 'تَرَوۡاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:19:2'), 'تَرَوۡاْ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:yaraw'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لأبي بكر من رواية يحيى بن آدم'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لأبي بكر من رواية يحيى بن آدم'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لأبي بكر من رواية يحيى بن آدم'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لأبي بكر من رواية يحيى بن آدم'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 723);

-- 29:20:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:20:12') AND text = hafs_text('29:20:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:20:12'), hafs_text('29:20:12'), 'farsh', NULL, true, 'بإسكان الشين بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nashaa'), '2', '343', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:20:12') AND text = 'ٱلنَّشَآءَةَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:20:12'), 'ٱلنَّشَآءَةَ', 'farsh', NULL, false, 'بفتح الشين وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nashaa'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 842);

-- 53:47:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:47:3') AND text = hafs_text('53:47:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:47:3'), hafs_text('53:47:3'), 'farsh', NULL, true, 'بإسكان الشين بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nashaa'), '2', '343', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:47:3') AND text = 'ٱلنَّشَآءَةَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:47:3'), 'ٱلنَّشَآءَةَ', 'farsh', NULL, false, 'بفتح الشين وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nashaa'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 842);

-- 56:62:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:62:3') AND text = hafs_text('56:62:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:62:3'), hafs_text('56:62:3'), 'farsh', NULL, true, 'بإسكان الشين بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nashaa'), '2', '343', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('56:62:3') AND text = 'ٱلنَّشَآءَةَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('56:62:3'), 'ٱلنَّشَآءَةَ', 'farsh', NULL, false, 'بفتح الشين وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nashaa'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 842);

-- 29:25:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:25:8') AND text = hafs_text('29:25:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:25:8'), hafs_text('29:25:8'), 'farsh', NULL, true, 'بنصب مودة بلا تنوين وجر بينكم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:mawadda'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:25:8') AND text = 'مَّوَدَّةُ بَيۡنِكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:25:8'), 'مَّوَدَّةُ بَيۡنِكُمۡ', 'farsh', NULL, false, 'برفع مودة بلا تنوين وجر بينكم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:mawadda'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 842) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 843);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:25:8') AND text = 'مَّوَدَّةࣰ بَيۡنَكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:25:8'), 'مَّوَدَّةࣰ بَيۡنَكُمۡ', 'farsh', NULL, false, 'بنصب مودة منونة ونصب بينكم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:mawadda'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 842) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 843);

-- 29:25:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:25:9') AND text = hafs_text('29:25:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:25:9'), hafs_text('29:25:9'), 'farsh', NULL, true, 'بنصب مودة بلا تنوين وجر بينكم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:mawadda'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:25:9') AND text = 'مَّوَدَّةُ بَيۡنِكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:25:9'), 'مَّوَدَّةُ بَيۡنِكُمۡ', 'farsh', NULL, false, 'برفع مودة بلا تنوين وجر بينكم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:mawadda'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 842) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 843);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:25:9') AND text = 'مَّوَدَّةࣰ بَيۡنَكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:25:9'), 'مَّوَدَّةࣰ بَيۡنَكُمۡ', 'farsh', NULL, false, 'بنصب مودة منونة ونصب بينكم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:mawadda'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 842) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 843);

-- 29:34:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:34:2') AND text = hafs_text('29:34:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:34:2'), hafs_text('29:34:2'), 'farsh', NULL, true, 'بإسكان النون وتخفيف الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:munzilun'), '2', '343', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:34:2') AND text = 'مُنَزِّلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:34:2'), 'مُنَزِّلُونَ', 'farsh', NULL, false, 'بفتح النون وتشديد الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:munzilun'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 536);

-- 29:42:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:42:5') AND text = hafs_text('29:42:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:42:5'), hafs_text('29:42:5'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:yadun'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:42:5') AND text = 'تَدۡعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:42:5'), 'تَدۡعُونَ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:yadun'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 800) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 801);

-- 29:50:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:50:5') AND text = hafs_text('29:50:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:50:5'), hafs_text('29:50:5'), 'farsh', NULL, true, 'بالجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:ayat'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:50:5') AND text = 'ءَايَةࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:50:5'), 'ءَايَةࣱ', 'farsh', NULL, false, 'بالإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:ayat'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 843);

-- 29:55:9
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:55:9') AND text = hafs_text('29:55:9') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:55:9'), hafs_text('29:55:9'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:naqul'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:55:9') AND text = 'وَنَقُولُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:55:9'), 'وَنَقُولُ', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:naqul'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 844);

-- 29:57:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:57:7') AND text = hafs_text('29:57:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:57:7'), hafs_text('29:57:7'), 'farsh', NULL, true, 'بتاء الخطاب مبنيًّا للمفعول' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:turjaun57'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:57:7') AND text = 'يُرۡجَعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:57:7'), 'يُرۡجَعُونَ', 'farsh', NULL, false, 'بياء الغيبة مبنيًّا للمفعول' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:turjaun57'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 844);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:57:7') AND text = 'تَرۡجِعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:57:7'), 'تَرۡجِعُونَ', 'farsh', NULL, false, 'بتاء الخطاب مبنيًّا للفاعل' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:turjaun57'), '2', '343', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 844);

-- 29:58:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:58:5') AND text = hafs_text('29:58:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:58:5'), hafs_text('29:58:5'), 'farsh', NULL, true, 'بالباء الموحدة وتشديد الواو وبعدها همزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nubawwi'), '2', '343-344', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:58:5') AND text = 'لَنُثۡوِيَنَّهُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:58:5'), 'لَنُثۡوِيَنَّهُم', 'farsh', NULL, false, 'بالثاء المثلثة الساكنة وتخفيف الواو وبعدها ياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nubawwi'), '2', '343-344', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 845);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:58:5') AND text = 'لَنُبَوِّيَنَّهُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:58:5'), 'لَنُبَوِّيَنَّهُم', 'farsh', NULL, false, 'بالباء وتشديد الواو وإبدال الهمزة ياء مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:nubawwi'), '2', '343-344', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 845);

-- 29:66:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:66:4') AND text = hafs_text('29:66:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:66:4'), hafs_text('29:66:4'), 'farsh', NULL, true, 'بكسر اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:walyatamattau'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('29:66:4') AND text = 'وَلۡيَتَمَتَّعُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('29:66:4'), 'وَلۡيَتَمَتَّعُواْ', 'farsh', NULL, false, 'بإسكان اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '236_nashr_qasas_ankabut:walyatamattau'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 845) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 846);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '236_nashr_qasas_ankabut:%';
