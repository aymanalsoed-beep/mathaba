-- مولَّد بـ scripts/gen_farsh.py من data/farsh/241_nashr_saffat_sad.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (٤٢): بقية الصافات وص
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '357', 'عَنِ ابْنِ عَامِرٍ فِي وَإِنَّ إِلْيَاسَ، فَرَوَى الْبَغْدَادِيُّونَ عَنْ أَصْحَابِهِمْ عَنْ أَصْحَابِ ابْنِ ذَكْوَانَ كَالصُّورِيِّ وَالتَّغْلِبِيِّ وَأَحْمَدَ بْنِ أَنَسٍ وَالتِّرْمِذِيِّ وَابْنِ الْمُعَلَّى بِوَصْلِ هَمْزَةِ إِلْيَاسَ ... وَكَذَا كَانَ يَأْخُذُ الدَّاجُونِيُّ، وَهُوَ إِمَامُ قِرَاءَةِ الشَّامِيِّينَ عَنْ أَصْحَابِهِ فِي رِوَايَتَيْ هِشَامٍ وَابْنِ ذَكْوَانَ', '241_nashr_saffat_sad:ilyas');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '360', '(وَاخْتَلَفُوا) فِي: اللَّهَ رَبَّكُمْ وَرَبَّ فَقَرَأَ يَعْقُوبُ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِالنَّصْبِ فِي الْأَسْمَاءِ الثَّلَاثَةِ، وَقَرَأَ الْبَاقُونَ بِرَفْعِهَا', '241_nashr_saffat_sad:allah_rabb');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '360', '(وَاخْتَلَفُوا) فِي: إِلْ يَاسِينَ فَقَرَأَ نَافِعٌ وَابْنُ عَامِرٍ وَيَعْقُوبُ، آلِ يَاسِينَ بِفَتْحِ الْهَمْزَةِ وَمَدٍّ، وَقَطْعِ اللَّامِ مِنَ الْيَاءِ وَحْدَهَا مِثْلَ آلِ يَعْقُوبَ ... وَقَرَأَ الْبَاقُونَ بِكَسْرِ الْهَمْزَةِ، وَإِسْكَانِ اللَّامِ بَعْدَهَا وَوَصْلِهَا بِالْيَاءِ كَلِمَةً وَاحِدَةً فِي الْحَالَيْنِ', '241_nashr_saffat_sad:ilyasin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '360', '(وَاخْتَلَفُوا) فِي: اصْطَفَى فَقَرَأَ أَبُو جَعْفَرٍ بِوَصْلِ الْهَمْزَةِ عَلَى لَفْظِ الْخَبَرِ، فَيَبْتَدِئُ بِهَمْزَةٍ مَكْسُورَةٍ. وَاخْتُلِفَ عَنْ وَرْشٍ، فَرَوَى الْأَصْبَهَانِيُّ عَنْهُ كَذَلِكَ ... وَرَوَى عَنْهُ الْأَزْرَقُ بِقَطْعِ الْهَمْزَةِ عَلَى لَفْظِ الِاسْتِفْهَامِ، وَكَذَلِكَ قَرَأَ الْبَاقُونَ', '241_nashr_saffat_sad:istafa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '361', '(وَاخْتَلَفُوا) فِي: فَوَاقٍ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ، وَخَلَفٌ بِضَمِّ الْفَاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '241_nashr_saffat_sad:fawaq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '361', '(وَاخْتَلَفُوا) فِي: لِيَدَّبَّرُوا فَقَرَأَ أَبُو جَعْفَرٍ بِالْخِطَابِ مَعَ تَخْفِيفِ الدَّالِ، وَقَرَأَ الْبَاقُونَ بِالْغَيْبِ وَالتَّشْدِيدِ', '241_nashr_saffat_sad:liyaddabbaru');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '361', '(وَاخْتَلَفُوا) فِي: بِنُصْبٍ وَعَذَابٍ فَقَرَأَ أَبُو جَعْفَرٍ بِضَمِّ النُّونِ وَالصَّادِ، وَقَرَأَ يَعْقُوبُ بِفَتْحِهَا، وَقَرَأَ الْبَاقُونَ بِضَمِّ النُّونِ، وَإِسْكَانِ الصَّادِ', '241_nashr_saffat_sad:nusb');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '361', '(وَاخْتَلَفُوا) فِي: وَاذْكُرْ عِبَادَنَا فَقَرَأَ ابْنُ كَثِيرٍ عَبْدَنَا بِغَيْرِ أَلِفٍ عَلَى التَّوْحِيدِ، وَقَرَأَ الْبَاقُونَ بِالْأَلِفِ عَلَى الْجَمْعِ', '241_nashr_saffat_sad:ibadana');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '361', '(وَاخْتَلَفُوا) فِي: بِخَالِصَةٍ ذِكْرَى فَقَرَأَ الْمَدَنِيَّانِ بِخَالِصَةٍ بِغَيْرِ تَنْوِينٍ عَلَى الْإِضَافَةِ (وَاخْتُلِفَ) عَنْ هِشَامٍ، فَرَوَى عَنْهُ الْحُلْوَانِيُّ كَذَلِكَ، وَهِيَ رِوَايَةُ ابْنِ عَبَّادٍ عَنْهُ، وَرَوَى عَنْهُ الدَّاجُونِيُّ وَسَائِرُ أَصْحَابِهِ بِالتَّنْوِينِ، وَكَذَلِكَ قَرَأَ الْبَاقُونَ', '241_nashr_saffat_sad:khalisa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '361', '(وَاخْتَلَفُوا) فِي: هَذَا مَا تُوعَدُونَ فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو عَمْرٍو بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '241_nashr_saffat_sad:tuadun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '361', '(وَاخْتَلَفُوا) فِي: غَسَّاقٌ هُنَا وَغَسَّاقًا فِي النَّبَأِ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِتَشْدِيدِ السِّينِ فِي الْمَوْضِعَيْنِ. وَقَرَأَ الْبَاقُونَ بِتَخْفِيفِهَا فِيهَا', '241_nashr_saffat_sad:ghassaq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '361', '(وَاخْتَلَفُوا) فِي: وَآخَرُ مِنْ شَكْلِهِ فَقَرَأَ الْبَصْرِيَّانِ بِضَمِّ الْهَمْزَةِ مِنْ غَيْرِ مَدٍّ عَلَى الْجَمْعِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْهَمْزَةِ وَأَلِفٍ بَعْدَهَا عَلَى التَّوْحِيدِ', '241_nashr_saffat_sad:akhar');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '361-362', '(وَاخْتَلَفُوا) فِي: مِنَ الْأَشْرَارِ أَأَتَّخَذْنَاهُمْ فَقَرَأَ الْبَصْرِيَّانِ، وَحَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ بِوَصْلِ هَمْزِ أَأَتَّخَذْنَاهُمْ عَلَى الْخَبَرِ وَالِابْتِدَاءِ بِكَسْرِ الْهَمْزَةِ، وَقَرَأَ الْبَاقُونَ بِقَطْعِ الْهَمْزَةِ مَفْتُوحَةً عَلَى الِاسْتِفْهَامِ', '241_nashr_saffat_sad:ittakhadh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '362', '(وَاخْتَلَفُوا) فِي: إِلَّا أَنَّمَا أَنَا فَقَرَأَ أَبُو جَعْفَرٍ بِكَسْرِ هَمْزَةِ أَنَّمَا عَلَى الْحِكَايَةِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '241_nashr_saffat_sad:annama');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '362', '(وَاخْتَلَفُوا) فِي: قَالَ فَالْحَقُّ فَقَرَأَ عَاصِمٌ وَحَمْزَةُ وَخَلَفٌ بِالرَّفْعِ، وَقَرَأَ الْبَاقُونَ بِالنَّصْبِ', '241_nashr_saffat_sad:haqq');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 885, 'إلْيَاسَ وَصْلُ الهَمْزِ خُلْفُ لَفْظِ مَنْ', 'أَللهُ رْبُّ رَبُّ غَيْرُ صَحْبِ ظَنْ', '[{"ramz": "لفظ", "persons": ["هشام"], "khulf": true}, {"ramz": "من", "persons": ["ابن ذكوان"], "khulf": true}, {"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "ظن", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 886, 'وَآلِ يَاسِينَ بِإِلْيَاسِينَ كَمْ', 'أَتَى ظُبىً وَصْلُ اصْطَفَى جُدْ خُلْفَ ثَمْ', '[{"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "أتى", "persons": ["نافع"]}, {"ramz": "ظبى", "persons": ["يعقوب"]}, {"ramz": "جد", "persons": ["ورش"]}, {"ramz": "ثم", "persons": ["أبو جعفر"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 887, 'فَوَاقٍ الضَّمُّ شَفَا خَاطِبْ وَخِفْ', 'يَدَّبَّرُوا ثِقْ عَبْدَنَا وَحِّدْ دَنِفْ', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "ثق", "persons": ["أبو جعفر"]}, {"ramz": "دنف", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 888, 'وَقَبْلُ ضَمَّا نَصْبُ ثُبْ ضُمَّ اسْكِنَا', 'لاَ الْحَضْرَمِيْ خالِصَةٌ أَضِفْ لَنَا', '[{"ramz": "ثب", "persons": ["أبو جعفر"]}, {"ramz": "لنا", "persons": ["هشام"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 889, 'خُلْفٌ مَدَا وَيُوعَدُونَ حُزْ دَعَا', 'وَقَافَ دِنْ غَسَّاقٌ الثِقْلُ مَعَا', '[{"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "حز", "persons": ["أبو عمرو"]}, {"ramz": "دعا", "persons": ["ابن كثير"]}, {"ramz": "دن", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 890, 'صَحْبٌ وَآخَرُ اضْمُمِ اقْصُرْهُ حِمَا', 'قَطْعُ اتَّخَذْنَا عَمَّ نَلْ دُمْ أَنَّمَا', '[{"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "دم", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 891, 'فَاكْسِرْ ثَنَا فَالْحَقُّ نَلْ فَتىً أَمَنْ', 'خَفَّ اتْلُ فُزْ دُمْ سَالِمًا مُدَّ اكْسِرَنْ', '[{"ramz": "ثنا", "persons": ["أبو جعفر"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "اتل", "persons": ["نافع"]}, {"ramz": "فز", "persons": ["حمزة"]}, {"ramz": "دم", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 37:123:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:123:2') AND text = hafs_text('37:123:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:123:2'), hafs_text('37:123:2'), 'farsh', NULL, true, 'بهمزة قطع مكسورة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ilyas'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لابن عامر الوجهان، وابن الجزري يأخذ بهما'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:123:2') AND text = 'ٱلۡيَاسَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:123:2'), 'ٱلۡيَاسَ', 'farsh', NULL, false, 'بهمزة وصل' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ilyas'), '2', '357', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لابن ذكوان من رواية البغداديين عن أصحابه، وبه أخذ الداجوني في روايتي هشام وابن ذكوان'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, true, 'لابن ذكوان من رواية البغداديين عن أصحابه، وبه أخذ الداجوني في روايتي هشام وابن ذكوان'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 885);

-- 37:126:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:126:1') AND text = hafs_text('37:126:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:126:1'), hafs_text('37:126:1'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:allah_rabb'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:126:1') AND text = 'ٱللَّهُ رَبُّكُمۡ وَرَبُّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:126:1'), 'ٱللَّهُ رَبُّكُمۡ وَرَبُّ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:allah_rabb'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 885);

-- 37:126:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:126:2') AND text = hafs_text('37:126:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:126:2'), hafs_text('37:126:2'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:allah_rabb'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:126:2') AND text = 'ٱللَّهُ رَبُّكُمۡ وَرَبُّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:126:2'), 'ٱللَّهُ رَبُّكُمۡ وَرَبُّ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:allah_rabb'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 885);

-- 37:126:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:126:3') AND text = hafs_text('37:126:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:126:3'), hafs_text('37:126:3'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:allah_rabb'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:126:3') AND text = 'ٱللَّهُ رَبُّكُمۡ وَرَبُّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:126:3'), 'ٱللَّهُ رَبُّكُمۡ وَرَبُّ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:allah_rabb'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 885);

-- 37:130:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:130:3') AND text = hafs_text('37:130:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:130:3'), hafs_text('37:130:3'), 'farsh', NULL, true, 'بكسر الهمزة وإسكان اللام موصولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ilyasin'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:130:3') AND text = 'ءَالِ يَاسِينَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:130:3'), 'ءَالِ يَاسِينَ', 'farsh', NULL, false, 'بفتح الهمزة ومدها وكسر اللام مفصولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ilyasin'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 886);

-- 37:130:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:130:4') AND text = hafs_text('37:130:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:130:4'), hafs_text('37:130:4'), 'farsh', NULL, true, 'بكسر الهمزة وإسكان اللام موصولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ilyasin'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:130:4') AND text = 'ءَالِ يَاسِينَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:130:4'), 'ءَالِ يَاسِينَ', 'farsh', NULL, false, 'بفتح الهمزة ومدها وكسر اللام مفصولة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ilyasin'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 886);

-- 37:153:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:153:1') AND text = hafs_text('37:153:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:153:1'), hafs_text('37:153:1'), 'farsh', NULL, true, 'بهمزة قطع مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:istafa'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, true, 'لورش من رواية الأزرق'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لورش من رواية الأزرق'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('37:153:1') AND text = 'ٱصۡطَفَى' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('37:153:1'), 'ٱصۡطَفَى', 'farsh', NULL, false, 'بهمزة وصل' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:istafa'), '2', '360', v.n
       FROM w CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), NULL::int, true, 'لورش من رواية الأصبهاني'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لورش من رواية الأصبهاني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 886);

-- 38:15:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:15:10') AND text = hafs_text('38:15:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:15:10'), hafs_text('38:15:10'), 'farsh', NULL, true, 'بفتح الفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:fawaq'), '2', '361', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:15:10') AND text = 'فُوَاقࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:15:10'), 'فُوَاقࣲ', 'farsh', NULL, false, 'بضم الفاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:fawaq'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 887);

-- 38:29:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:29:5') AND text = hafs_text('38:29:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:29:5'), hafs_text('38:29:5'), 'farsh', NULL, true, 'بالياء وتشديد الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:liyaddabbaru'), '2', '361', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:29:5') AND text = 'لِّتَدَبَّرُوٓاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:29:5'), 'لِّتَدَبَّرُوٓاْ', 'farsh', NULL, false, 'بالتاء وتخفيف الدال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:liyaddabbaru'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 887);

-- 38:41:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:41:10') AND text = hafs_text('38:41:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:41:10'), hafs_text('38:41:10'), 'farsh', NULL, true, 'بضم النون وإسكان الصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:nusb'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:41:10') AND text = 'بِنُصُبࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:41:10'), 'بِنُصُبࣲ', 'farsh', NULL, false, 'بضم النون والصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:nusb'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 888);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:41:10') AND text = 'بِنَصَبࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:41:10'), 'بِنَصَبࣲ', 'farsh', NULL, false, 'بفتح النون والصاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:nusb'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 888);

-- 38:45:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:45:2') AND text = hafs_text('38:45:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:45:2'), hafs_text('38:45:2'), 'farsh', NULL, true, 'بالجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ibadana'), '2', '361', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:45:2') AND text = 'عَبۡدَنَآ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:45:2'), 'عَبۡدَنَآ', 'farsh', NULL, false, 'بالإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ibadana'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 887);

-- 38:46:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:46:3') AND text = hafs_text('38:46:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:46:3'), hafs_text('38:46:3'), 'farsh', NULL, true, 'بالتنوين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:khalisa'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني وسائر أصحابه'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني وسائر أصحابه'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الداجوني وسائر أصحابه'::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, 'لهشام من رواية الداجوني وسائر أصحابه'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني وسائر أصحابه'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني وسائر أصحابه'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني وسائر أصحابه'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني وسائر أصحابه'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لهشام من رواية الداجوني وسائر أصحابه'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:46:3') AND text = 'بِخَالِصَةِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:46:3'), 'بِخَالِصَةِ', 'farsh', NULL, false, 'بحذف التنوين على الإضافة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:khalisa'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'لهشام من رواية الحلواني'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لهشام من رواية الحلواني'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 888) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 889);

-- 38:53:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:53:3') AND text = hafs_text('38:53:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:53:3'), hafs_text('38:53:3'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:tuadun'), '2', '361', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:53:3') AND text = 'يُوعَدُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:53:3'), 'يُوعَدُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:tuadun'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 889);

-- 38:57:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:57:4') AND text = hafs_text('38:57:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:57:4'), hafs_text('38:57:4'), 'farsh', NULL, true, 'بتشديد السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ghassaq'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:57:4') AND text = 'وَغَسَاقࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:57:4'), 'وَغَسَاقࣱ', 'farsh', NULL, false, 'بتخفيف السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ghassaq'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 889) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 890);

-- 78:25:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('78:25:3') AND text = hafs_text('78:25:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('78:25:3'), hafs_text('78:25:3'), 'farsh', NULL, true, 'بتشديد السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ghassaq'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('78:25:3') AND text = 'وَغَسَاقٗا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('78:25:3'), 'وَغَسَاقٗا', 'farsh', NULL, false, 'بتخفيف السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ghassaq'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 889) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 890);

-- 38:58:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:58:1') AND text = hafs_text('38:58:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:58:1'), hafs_text('38:58:1'), 'farsh', NULL, true, 'بفتح الهمزة وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:akhar'), '2', '361', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:58:1') AND text = 'وَأُخَرُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:58:1'), 'وَأُخَرُ', 'farsh', NULL, false, 'بضم الهمزة بلا ألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:akhar'), '2', '361', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 890);

-- 38:63:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:63:1') AND text = hafs_text('38:63:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:63:1'), hafs_text('38:63:1'), 'farsh', NULL, true, 'بهمزة قطع مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ittakhadh'), '2', '361-362', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:63:1') AND text = 'ٱتَّخَذۡنَٰهُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:63:1'), 'ٱتَّخَذۡنَٰهُمۡ', 'farsh', NULL, false, 'بهمزة وصل' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:ittakhadh'), '2', '361-362', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 890);

-- 38:70:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:70:5') AND text = hafs_text('38:70:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:70:5'), hafs_text('38:70:5'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:annama'), '2', '362', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:70:5') AND text = 'إِنَّمَآ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:70:5'), 'إِنَّمَآ', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:annama'), '2', '362', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 890) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 891);

-- 38:84:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:84:2') AND text = hafs_text('38:84:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:84:2'), hafs_text('38:84:2'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:haqq'), '2', '362', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('38:84:2') AND text = 'فَٱلۡحَقَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('38:84:2'), 'فَٱلۡحَقَّ', 'farsh', NULL, false, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '241_nashr_saffat_sad:haqq'), '2', '362', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 891);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '241_nashr_saffat_sad:%';
