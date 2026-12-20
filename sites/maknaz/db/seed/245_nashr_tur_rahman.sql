-- مولَّد بـ scripts/gen_farsh.py من data/farsh/245_nashr_tur_rahman.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (٤٦): الطور والنجم والقمر والرحمن
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '377', '(وَاخْتَلَفُوا) فِي: وَاتَّبَعَتْهُمْ فَقَرَأَ أَبُو عَمْرٍو وَأَتْبَعْنَاهُمْ بِقَطْعِ الْهَمْزَةِ وَفَتْحِهَا، وَإِسْكَانِ التَّاءِ وَالْعَيْنِ وَنُونٍ وَأَلِفٍ بَعْدَهَا، وَقَرَأَ الْبَاقُونَ بِوَصْلِ الْهَمْزَةِ وَتَشْدِيدِ التَّاءِ وَفَتْحِ الْعَيْنِ وَتَاءٍ سَاكِنَةٍ بَعْدَهَا', '245_nashr_tur_rahman:ittabaat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '377', '(وَاخْتَلَفُوا) فِي: ذُرِّيَّتُهُمْ بِإِيمَانٍ فَقَرَأَ الْبَصْرِيَّانِ، وَابْنُ عَامِرٍ بِأَلِفٍ عَلَى الْجَمْعِ، وَقَرَأَ الْبَاقُونَ بِغَيْرِ أَلِفٍ عَلَى التَّوْحِيدِ، وَكَسَرَ التَّاءَ أَبُو عَمْرٍو وَحْدَهُ، وَضَمَّهَا الْبَاقُونَ', '245_nashr_tur_rahman:dhurriyya');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '377', '(وَاخْتَلَفُوا) فِي: أَلَتْنَاهُمْ فَقَرَأَ ابْنُ كَثِيرٍ بِكَسْرِ اللَّامِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا (وَاخْتُلِفَ) عَنْ قُنْبُلٍ فِي حَذْفِ الْهَمْزَةِ، فَرَوَى ابْنُ شَنَبُوذَ عَنْهُ إِسْقَاطَ الْهَمْزَةِ وَاللَّفْظَ بِلَامٍ مَكْسُورَةٍ، وَهِيَ رِوَايَةُ الْحُلْوَانِيِّ عَنِ الْقَوَّاسِ ... وَرَوَى ابْنُ مُجَاهِدٍ إِثْبَاتَ الْهَمْزَةِ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '245_nashr_tur_rahman:alatna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '378', '(وَاخْتَلَفُوا) فِي: نَدْعُوهُ إِنَّهُ فَقَرَأَ الْمَدَنِيَّانِ، وَالْكِسَائِيُّ بِفَتْحِ الْهَمْزَةِ، وَقَرَأَ الْبَاقُونَ بِكَسْرِهَا', '245_nashr_tur_rahman:annahu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '379', '(وَاخْتَلَفُوا) فِي: يُصْعَقُونَ فَقَرَأَ ابْنُ عَامِرٍ وَعَاصِمٌ بِضَمِّ الْيَاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '245_nashr_tur_rahman:yusaqun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '379', '(وَاخْتَلَفُوا) فِي: مَا كَذَبَ الْفُؤَادُ فَقَرَأَ أَبُو جَعْفَرٍ وَهِشَامٌ بِتَشْدِيدِ الذَّالِ، وَقَرَأَ الْبَاقُونَ بِتَخْفِيفِهَا', '245_nashr_tur_rahman:kadhaba');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '379', '(وَاخْتَلَفُوا) فِي: أَفَتُمَارُونَهُ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَيَعْقُوبُ، أَفَتَمْرُونَهُ بِفَتْحِ التَّاءِ، وَإِسْكَانِ الْمِيمِ مِنْ غَيْرِ أَلِفٍ، وَقَرَأَ الْبَاقُونَ بِضَمِّ التَّاءِ وَفَتْحِ الْمِيمِ وَأَلِفٍ بَعْدَهَا', '245_nashr_tur_rahman:tumarunahu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '379', '(وَاخْتَلَفُوا) فِي: اللَّاتَ، فَرَوَى رُوَيْسٌ بِتَشْدِيدِ التَّاءِ وَبِمَدٍّ لِلسَّاكِنَيْنِ ... وَقَرَأَ الْبَاقُونَ بِتَخْفِيفِهَا', '245_nashr_tur_rahman:lat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '379', '(وَاخْتَلَفُوا) فِي: مَنَاةَ فَقَرَأَ ابْنُ كَثِيرٍ بِهَمْزَةٍ بَعْدَ الْأَلِفِ (، فَيَمُدُّ) لِلِاتِّصَالِ. وَقَرَأَ الْبَاقُونَ بِغَيْرِ هَمْزٍ', '245_nashr_tur_rahman:manat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '380', '(وَاخْتَلَفُوا) فِي: مُسْتَقِرٌّ وَلَقَدْ فَقَرَأَ أَبُو جَعْفَرٍ بِخَفْضِ الرَّاءِ، وَقَرَأَ الْبَاقُونَ بِرَفْعِهَا', '245_nashr_tur_rahman:mustaqirr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '380', '(وَاخْتَلَفُوا) فِي: خُشَّعًا أَبْصَارُهُمْ فَقَرَأَ الْبَصْرِيَّانِ، وَحَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ " خَاشِعًا " بِفَتْحِ الْخَاءِ وَأَلِفٍ بَعْدَهَا وَكَسْرِ الشِّينِ مُخَفَّفَةً، وَقَرَأَ الْبَاقُونَ بِضَمِّ الْخَاءِ وَفَتْحِ الشِّينِ مُشَدَّدَةً مِنْ غَيْرِ أَلِفٍ', '245_nashr_tur_rahman:khushsha');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '380', '(وَاخْتَلَفُوا) فِي: سَيَعْلَمُونَ غَدًا فَقَرَأَ ابْنُ عَامِرٍ، وَحَمْزَةُ بِالْخِطَابِ، وَقَرَأَ الْبَاقُونَ بِالْغَيْبِ', '245_nashr_tur_rahman:satalamun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '380', '(وَاخْتَلَفُوا) وَالْحَبُّ ذُو الْعَصْفِ وَالرَّيْحَانُ فَقَرَأَ ابْنُ عَامِرٍ بِنَصْبِ الثَّلَاثَةِ الْأَسْمَاءِ ... وَقَرَأَ حَمْزَةُ، وَالْكِسَائِيُّ، وَخَلَفٌ " وَالرَّيْحَانِ " بِخَفْضِ النُّونِ، وَقَرَأَ الْبَاقُونَ بِرَفْعِ الْأَسْمَاءِ الثَّلَاثَةِ', '245_nashr_tur_rahman:habb');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '380-381', '(وَاخْتَلَفُوا) فِي: يَخْرُجُ مِنْهُمَا فَقَرَأَ الْمَدَنِيَّانِ، وَالْبَصْرِيَّانِ بِضَمِّ الْيَاءِ وَفَتْحِ الرَّاءِ. وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْيَاءِ وَضَمِّ الرَّاءِ', '245_nashr_tur_rahman:yakhruj');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '381', '(وَاخْتَلَفُوا) فِي: الْمُنْشَآتُ فَقَرَأَ حَمْزَةُ بِكَسْرِ الشِّينِ، وَاخْتُلِفَ عَنْ أَبِي بَكْرٍ، فَقَطَعَ لَهُ جُمْهُورُ الْعِرَاقِيِّينَ مِنْ طَرِيقَيْهِ كَذَلِكَ ... وَقَطَعَ آخَرُونَ بِالْفَتْحِ عَنِ الْعُلَيْمِيِّ، وَقَطَعَ بِالْوَجْهَيْنِ جَمِيعًا لِأَبِي بَكْرٍ الْجُمْهُورُ مِنَ الْمَغَارِبَةِ، وَالْمِصْرِيِّينَ ... وَالْوَجْهَانِ صَحِيحَانِ عَنْ أَبِي بَكْرٍ، وَبِالْفَتْحِ قَرَأَ الْبَاقُونَ', '245_nashr_tur_rahman:munshaat');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '381', '(وَاخْتَلَفُوا) فِي: سَنَفْرُغُ لَكُمْ فَقَرَأَ حَمْزَةُ، وَالْكِسَائِيُّ، وَخَلْفٌ بِالْيَاءِ، وَقَرَأَ الْبَاقُونَ بِالنُّونِ', '245_nashr_tur_rahman:nafrugh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '381', '(وَاخْتَلَفُوا) فِي: شُوَاظٌ فَقَرَأَ ابْنُ كَثِيرٍ بِكَسْرِ الشِّينِ، وَقَرَأَ الْبَاقُونَ بِضَمِّهَا', '245_nashr_tur_rahman:shuwaz');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '381', '(وَاخْتَلَفُوا) فِي: وَنُحَاسٌ فَقَرَأَ ابْنُ كَثِيرٍ، وَأَبُو عَمْرٍو، وَرَوْحٌ بِخَفْضِ السِّينِ، وَقَرَأَ الْبَاقُونَ بِرَفْعِهَا', '245_nashr_tur_rahman:nuhas');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '381-382', '(وَاخْتَلَفُوا) فِي: لَمْ يَطْمِثْهُنَّ فِي الْمَوْضِعَيْنِ، فَقَرَأَ الْكِسَائِيُّ بِضَمِّ الْمِيمِ عَلَى اخْتِلَافٍ عَنْهُ فِي ذَلِكَ ... (قُلْتُ) : وَالْوَجْهَانِ ثَابِتَانِ مِنَ التَّخْيِيرِ، وَغَيْرِهِ نَصًّا وَأَدَاءً، قَرَأْنَا بِهِمَا، وَبِهِمَا نَأْخُذُ ... وَبِالْكَسْرِ فِيهِمَا قَرَأَ الْبَاقُونَ', '245_nashr_tur_rahman:yatmith');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '382', '(وَاخْتَلَفُوا) فِي: ذِي الْجَلَالِ فَقَرَأَ ابْنُ عَامِرٍ " ذُو الْجَلَالِ " بِوَاوٍ بَعْدَ الذَّالِ نَعْتًا لِلرَّبِّ، وَكَذَلِكَ هُوَ فِي مَصَاحِفِهِمْ', '245_nashr_tur_rahman:dhul_jalal');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 931, 'بِاْتَّبَعَتْ ذُرِّيَّةُ امْدُدْ كَمْ حِمَا', 'وَكَسْرُ رَفْعِ التَّا حَلاَ وَاكْسِرْ دُمَا', '[{"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "حلا", "persons": ["أبو عمرو"]}, {"ramz": "دما", "persons": ["ابن كثير"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 932, 'لاَمَ أَلِتْنَا حَذْفُ هَمْزٍ خُلْفُ زُمْ', 'وَإِنَّهُ افْتَحْ رُمْ مَدًا يَصْعَقُ ضُمْ', '[{"ramz": "زم", "persons": ["قنبل"], "khulf": true}, {"ramz": "رم", "persons": ["الكسائي"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 933, 'كَمْ نَالَ كَذَّبَ الثَّقِيلُ لِي ثَنَا', 'تَمْرُوا تُمَارُوا حَبْرُ عَمَّ نَصُّنَا', '[{"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "نال", "persons": ["عاصم"]}, {"ramz": "لي", "persons": ["هشام"]}, {"ramz": "ثنا", "persons": ["أبو جعفر"]}, {"ramz": "حبر", "persons": ["ابن كثير", "أبو عمرو"]}, {"ramz": "عم", "persons": ["نافع", "ابن عامر", "أبو جعفر"]}, {"ramz": "نصنا", "persons": ["عاصم"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 934, 'تَا اْللاَّتَ شَدِّدْ غَرْ مَنَاةَ الْهَمْزَ زِدْ', 'دِلْ مُسْتَقِرٌّ خَفْضُ رَفْعِهِ ثَمِدْ', '[{"ramz": "غر", "persons": ["رويس"]}, {"ramz": "دل", "persons": ["ابن كثير"]}, {"ramz": "ثمد", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 935, 'وَخَاشِعًا فِى خُشَّعًا شَفَا حِمَا', 'سَيَعْلَمُونَ خَاطَبُوا فَصْلًا كَمَا', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "فصلا", "persons": ["حمزة"]}, {"ramz": "كما", "persons": ["ابن عامر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 936, 'وَالحَبُّ ذُو الرَّيْحَانِ نَصْبُ الرَّفْعِ كَمْ', 'وَخَفْضُ نُونِهَا شَفَا يَخْرُجُ ضَمْ', '[{"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 937, 'مَعْ فَتْحِ ضَمٍ إِذْ حِمًا ثِقْ وَكسَرْ', 'فِي الْمُنْشَئَاتُ الشِّينَ صِفْ خُلْفًا فَخَرْ', '[{"ramz": "إذ", "persons": ["نافع"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "ثق", "persons": ["أبو جعفر"]}, {"ramz": "صف", "persons": ["شعبة"], "khulf": true}, {"ramz": "فخر", "persons": ["حمزة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 938, 'سَنَفْرُغُ الْيَاءُ شَفَا وَكَسْرُ ضَمْ', 'شُوَاظُ دُمْ نُحَاسُ جَرُّ الرَّفْعِ شِمْ', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "شم", "persons": ["روح"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 939, 'حَبْرٌ كِلاَ يَطْمِثْ بِضَمِّ الْكَسْرِ رُمْ', 'خُلْفٌ وَيَا ذِي آخِرًا وَاوٌ كَرُمْ', '[{"ramz": "حبر", "persons": ["ابن كثير", "أبو عمرو"]}, {"ramz": "رم", "persons": ["الكسائي"], "khulf": true}, {"ramz": "كرم", "persons": ["ابن عامر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 52:21:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:21:3') AND text = hafs_text('52:21:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:21:3'), hafs_text('52:21:3'), 'farsh', NULL, true, 'بوصل الهمزة وتشديد التاء وتاء ساكنة بعد العين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:ittabaat'), '2', '377', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:21:3') AND text = 'وَأَتۡبَعۡنَٰهُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:21:3'), 'وَأَتۡبَعۡنَٰهُمۡ', 'farsh', NULL, false, 'بهمزة قطع وإسكان التاء والعين ونون وألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:ittabaat'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 931);

-- 52:21:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:21:4') AND text = hafs_text('52:21:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:21:4'), hafs_text('52:21:4'), 'farsh', NULL, true, 'بالتوحيد ورفع التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:dhurriyya'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:21:4') AND text = 'ذُرِّيَّٰتِهِم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:21:4'), 'ذُرِّيَّٰتِهِم', 'farsh', NULL, false, 'بالجمع وكسر التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:dhurriyya'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 931);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:21:4') AND text = 'ذُرِّيَّٰتُهُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:21:4'), 'ذُرِّيَّٰتُهُم', 'farsh', NULL, false, 'بالجمع ورفع التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:dhurriyya'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 931);

-- 52:21:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:21:10') AND text = hafs_text('52:21:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:21:10'), hafs_text('52:21:10'), 'farsh', NULL, true, 'بفتح اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:alatna'), '2', '377', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:21:10') AND text = 'أَلِتۡنَٰهُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:21:10'), 'أَلِتۡنَٰهُم', 'farsh', NULL, false, 'بكسر اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:alatna'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من رواية ابن مجاهد'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 931) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 932);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:21:10') AND text = 'لِتۡنَٰهُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:21:10'), 'لِتۡنَٰهُم', 'farsh', NULL, false, 'بحذف الهمزة وكسر اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:alatna'), '2', '377', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من رواية ابن شنبوذ، وهي رواية الحلواني عن القواس'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 931) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 932);

-- 52:28:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:28:6') AND text = hafs_text('52:28:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:28:6'), hafs_text('52:28:6'), 'farsh', NULL, true, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:annahu'), '2', '378', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:28:6') AND text = 'أَنَّهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:28:6'), 'أَنَّهُۥ', 'farsh', NULL, false, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:annahu'), '2', '378', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 932);

-- 52:45:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:45:7') AND text = hafs_text('52:45:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:45:7'), hafs_text('52:45:7'), 'farsh', NULL, true, 'بضم الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:yusaqun'), '2', '379', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('52:45:7') AND text = 'يَصۡعَقُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('52:45:7'), 'يَصۡعَقُونَ', 'farsh', NULL, false, 'بفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:yusaqun'), '2', '379', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 932) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 933);

-- 53:11:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:11:2') AND text = hafs_text('53:11:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:11:2'), hafs_text('53:11:2'), 'farsh', NULL, true, 'بتخفيف الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:kadhaba'), '2', '379', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:11:2') AND text = 'كَذَّبَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:11:2'), 'كَذَّبَ', 'farsh', NULL, false, 'بتشديد الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:kadhaba'), '2', '379', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 933);

-- 53:12:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:12:1') AND text = hafs_text('53:12:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:12:1'), hafs_text('53:12:1'), 'farsh', NULL, true, 'بضم التاء وفتح الميم وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:tumarunahu'), '2', '379', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:12:1') AND text = 'أَفَتَمۡرُونَهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:12:1'), 'أَفَتَمۡرُونَهُۥ', 'farsh', NULL, false, 'بفتح التاء وإسكان الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:tumarunahu'), '2', '379', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 933);

-- 53:19:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:19:2') AND text = hafs_text('53:19:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:19:2'), hafs_text('53:19:2'), 'farsh', NULL, true, 'بتخفيف التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:lat'), '2', '379', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:19:2') AND text = 'ٱللَّاتَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:19:2'), 'ٱللَّاتَّ', 'farsh', NULL, false, 'بتشديد التاء مع المد المشبع للساكن' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:lat'), '2', '379', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 934);

-- 53:20:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:20:1') AND text = hafs_text('53:20:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:20:1'), hafs_text('53:20:1'), 'farsh', NULL, true, 'بغير همز' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:manat'), '2', '379', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('53:20:1') AND text = 'وَمَنَآءَةَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('53:20:1'), 'وَمَنَآءَةَ', 'farsh', NULL, false, 'بهمزة مفتوحة بعد الألف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:manat'), '2', '379', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 934);

-- 54:3:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('54:3:6') AND text = hafs_text('54:3:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('54:3:6'), hafs_text('54:3:6'), 'farsh', NULL, true, 'برفع الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:mustaqirr'), '2', '380', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('54:3:6') AND text = 'مُّسۡتَقِرࣲّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('54:3:6'), 'مُّسۡتَقِرࣲّ', 'farsh', NULL, false, 'بخفض الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:mustaqirr'), '2', '380', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 934);

-- 54:7:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('54:7:1') AND text = hafs_text('54:7:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('54:7:1'), hafs_text('54:7:1'), 'farsh', NULL, true, 'بضم الخاء وفتح الشين مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:khushsha'), '2', '380', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('54:7:1') AND text = 'خَٰشِعًا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('54:7:1'), 'خَٰشِعًا', 'farsh', NULL, false, 'بفتح الخاء وألف بعدها وكسر الشين مخففة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:khushsha'), '2', '380', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 935);

-- 54:26:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('54:26:1') AND text = hafs_text('54:26:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('54:26:1'), hafs_text('54:26:1'), 'farsh', NULL, true, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:satalamun'), '2', '380', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('54:26:1') AND text = 'سَتَعۡلَمُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('54:26:1'), 'سَتَعۡلَمُونَ', 'farsh', NULL, false, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:satalamun'), '2', '380', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 935);

-- 55:12:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:12:1') AND text = hafs_text('55:12:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:12:1'), hafs_text('55:12:1'), 'farsh', NULL, true, 'برفع الباء والذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:habb'), '2', '380', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:12:1') AND text = 'وَٱلۡحَبَّ ذَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:12:1'), 'وَٱلۡحَبَّ ذَا', 'farsh', NULL, false, 'بنصب الباء والذال وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:habb'), '2', '380', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 936);

-- 55:12:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:12:2') AND text = hafs_text('55:12:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:12:2'), hafs_text('55:12:2'), 'farsh', NULL, true, 'برفع الباء والذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:habb'), '2', '380', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:12:2') AND text = 'وَٱلۡحَبَّ ذَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:12:2'), 'وَٱلۡحَبَّ ذَا', 'farsh', NULL, false, 'بنصب الباء والذال وألف بعدها' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:habb'), '2', '380', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 936);

-- 55:12:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:12:4') AND text = hafs_text('55:12:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:12:4'), hafs_text('55:12:4'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:habb'), '2', '380', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:12:4') AND text = 'وَٱلرَّيۡحَانَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:12:4'), 'وَٱلرَّيۡحَانَ', 'farsh', NULL, false, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:habb'), '2', '380', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 936);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:12:4') AND text = 'وَٱلرَّيۡحَانِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:12:4'), 'وَٱلرَّيۡحَانِ', 'farsh', NULL, false, 'بالخفض' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:habb'), '2', '380', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 936);

-- 55:22:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:22:1') AND text = hafs_text('55:22:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:22:1'), hafs_text('55:22:1'), 'farsh', NULL, true, 'بفتح الياء وضم الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:yakhruj'), '2', '380-381', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:22:1') AND text = 'يُخۡرَجُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:22:1'), 'يُخۡرَجُ', 'farsh', NULL, false, 'بضم الياء وفتح الراء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:yakhruj'), '2', '380-381', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 936) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 937);

-- 55:24:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:24:3') AND text = hafs_text('55:24:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:24:3'), hafs_text('55:24:3'), 'farsh', NULL, true, 'بفتح الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:munshaat'), '2', '381', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لشعبة من طريق آخرين عن العليمي، والوجهان عنه عند جمهور المغاربة والمصريين، وهما صحيحان'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:24:3') AND text = 'ٱلۡمُنشِـَٔاتُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:24:3'), 'ٱلۡمُنشِـَٔاتُ', 'farsh', NULL, false, 'بكسر الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:munshaat'), '2', '381', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, true, 'لشعبة من طريقيه عند جمهور العراقيين'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لشعبة من طريقيه عند جمهور العراقيين'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 937);

-- 55:31:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:31:1') AND text = hafs_text('55:31:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:31:1'), hafs_text('55:31:1'), 'farsh', NULL, true, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:nafrugh'), '2', '381', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:31:1') AND text = 'سَيَفۡرُغُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:31:1'), 'سَيَفۡرُغُ', 'farsh', NULL, false, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:nafrugh'), '2', '381', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 938);

-- 55:35:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:35:3') AND text = hafs_text('55:35:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:35:3'), hafs_text('55:35:3'), 'farsh', NULL, true, 'بضم الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:shuwaz'), '2', '381', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:35:3') AND text = 'شِوَاظࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:35:3'), 'شِوَاظࣱ', 'farsh', NULL, false, 'بكسر الشين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:shuwaz'), '2', '381', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 938);

-- 55:35:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:35:6') AND text = hafs_text('55:35:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:35:6'), hafs_text('55:35:6'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:nuhas'), '2', '381', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:35:6') AND text = 'وَنُحَاسࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:35:6'), 'وَنُحَاسࣲ', 'farsh', NULL, false, 'بالخفض' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:nuhas'), '2', '381', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 938) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 939);

-- 55:56:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:56:5') AND text = hafs_text('55:56:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:56:5'), hafs_text('55:56:5'), 'farsh', NULL, true, 'بكسر الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:yatmith'), '2', '381-382', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), NULL::int, true, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), NULL::int, true, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:56:5') AND text = 'يَطۡمُثۡهُنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:56:5'), 'يَطۡمُثۡهُنَّ', 'farsh', NULL, false, 'بضم الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:yatmith'), '2', '381-382', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), NULL::int, true, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), NULL::int, true, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 939);

-- 55:74:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:74:2') AND text = hafs_text('55:74:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:74:2'), hafs_text('55:74:2'), 'farsh', NULL, true, 'بكسر الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:yatmith'), '2', '381-382', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), NULL::int, true, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), NULL::int, true, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:74:2') AND text = 'يَطۡمُثۡهُنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:74:2'), 'يَطۡمُثۡهُنَّ', 'farsh', NULL, false, 'بضم الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:yatmith'), '2', '381-382', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), NULL::int, true, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), NULL::int, true, 'للكسائي على اختلاف الطرق: ضم الأول فقط، أو عكسه، أو التخيير في إحداهما؛ والوجهان ثابتان'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 939);

-- 55:78:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:78:4') AND text = hafs_text('55:78:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:78:4'), hafs_text('55:78:4'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:dhul_jalal'), '2', '382', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('55:78:4') AND text = 'ذُو' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('55:78:4'), 'ذُو', 'farsh', NULL, false, 'بالواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '245_nashr_tur_rahman:dhul_jalal'), '2', '382', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 939);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '245_nashr_tur_rahman:%';
