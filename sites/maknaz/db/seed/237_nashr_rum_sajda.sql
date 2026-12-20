-- مولَّد بـ scripts/gen_farsh.py من data/farsh/237_nashr_rum_sajda.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (٣٨): الروم ولقمان والسجدة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '344', '(وَاخْتَلَفُوا) فِي: عَاقِبَةَ الَّذِينَ أَسَاءُوا فَقَرَأَ الْمَدَنِيَّانِ، وَابْنُ كَثِيرٍ، وَالْبَصْرِيَّانِ بِالرَّفْعِ، وَقَرَأَ الْبَاقُونَ بِالنَّصْبِ.', '237_nashr_rum_sajda:aqiba');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '344', '(وَاخْتَلَفُوا) فِي: إِلَيْهِ يُرْجَعُونَ فَقَرَأَ أَبُو عَمْرٍو وَأَبُو بَكْرٍ وَرَوْحٌ بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ. وَيَعْقُوبُ عَلَى أَصْلِهِ', '237_nashr_rum_sajda:turjaun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '344', '(وَاخْتَلَفُوا) فِي: لِلْعَالِمِينَ، فَرَوَى حَفْصٌ بِكَسْرِ اللَّامِ', '237_nashr_rum_sajda:alamin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '344', '(وَاخْتَلَفُوا) فِي: لِيَرْبُوَ فَقَرَأَ الْمَدَنِيَّانِ وَيَعْقُوبُ بِالْخِطَابِ وَضَمِّ التَّاءِ، وَإِسْكَانِ الْوَاوِ، وَقَرَأَ الْبَاقُونَ بِالْغَيْبِ وَفَتْحِ الْيَاءِ وَالْوَاوِ.', '237_nashr_rum_sajda:liyarbu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '345', '(وَاخْتَلَفُوا) فِي: لِيُذِيقَهُمْ، فَرَوَى رَوْحٌ بِالنُّونِ (وَاخْتُلِفَ) عَنْ قُنْبُلٍ، فَرَوَى عَنْهُ ابْنُ مُجَاهِدٍ ... وَرَوَى الشَّطَوِيُّ عَنِ ابْنِ شَنَبُوذَ عَنْهُ بِالْيَاءِ، وَكَذَا رَوَاهُ سَائِرُ الرُّوَاةِ عَنِ ابْنِ شَنَبُوذَ، وَعَنْ قُنْبُلٍ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '237_nashr_rum_sajda:nudhiq');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '345', '(وَاخْتَلَفُوا) فِي: آثَارِ رَحْمَةِ اللَّهِ فَقَرَأَ الْمَدَنِيَّانِ، وَالْبَصْرِيَّانِ، وَابْنُ كَثِيرٍ وَأَبُو بَكْرٍ (أَثَرِ) بِقَصْرِ الْهَمْزَةِ وَحَذْفِ الْأَلِفِ بَعْدَ الثَّاءِ عَلَى التَّوْحِيدِ، وَقَرَأَ الْبَاقُونَ بِمَدِّ الْهَمْزَةِ وَأَلِفٍ بَعْدَ الثَّاءِ عَلَى الْجَمْعِ', '237_nashr_rum_sajda:athar');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '345', '(وَاخْتَلَفُوا) فِي: مِنْ ضَعْفٍ، وَمِنْ بَعْدِ ضَعْفٍ، وَضِعْفًا فَقَرَأَ عَاصِمٌ وَحَمْزَةُ بِفَتْحِ الضَّادِ فِي الثَّلَاثَةِ، وَاخْتُلِفَ عَنْ حَفْصٍ ... وَقَدْ صَحَّ عَنْهُ الْفَتْحُ وَالضَّمُّ جَمِيعًا ... (قُلْتُ) : وَبِالْوَجْهَيْنِ قَرَأْتُ لَهُ، وَبِهِمَا آخُذُ، وَقَرَأَ الْبَاقُونَ بِضَمِّ الضَّادِ فِيهَا', '237_nashr_rum_sajda:daf');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '346', '(وَاخْتَلَفُوا) فِي: لَا يَنْفَعُ فَقَرَأَ الْكُوفِيُّونَ بِالْيَاءِ عَلَى التَّذْكِيرِ، وَقَرَأَ الْبَاقُونَ بِالتَّاءِ عَلَى التَّأْنِيثِ', '237_nashr_rum_sajda:yanfa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '346', '(وَاخْتَلَفُوا) فِي: هُدًى وَرَحْمَةً فَقَرَأَ حَمْزَةُ بِالرَّفْعِ، وَقَرَأَ الْبَاقُونَ بِالنَّصْبِ', '237_nashr_rum_sajda:rahma');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '346', '(وَاخْتَلَفُوا) فِي: وَيَتَّخِذَهَا فَقَرَأَ يَعْقُوبُ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ وَحَفْصٌ بِالنَّصْبِ، وَقَرَأَ الْبَاقُونَ بِالرَّفْعِ', '237_nashr_rum_sajda:yattakhidh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '346', '(وَاخْتَلَفُوا) فِي: وَلَا تُصَعِّرْ خَدَّكَ فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو جَعْفَرٍ وَابْنُ عَامِرٍ وَعَاصِمٌ وَيَعْقُوبُ بِتَشْدِيدِ الْعَيْنِ مِنْ غَيْرِ أَلِفٍ. وَقَرَأَ الْبَاقُونَ بِتَخْفِيفِهَا وَأَلِفٍ قَبْلَهَا.', '237_nashr_rum_sajda:tusair');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '346-347', '(وَاخْتَلَفُوا) فِي: عَلَيْكُمْ نِعَمَهُ فَقَرَأَ الْمَدَنِيَّانِ، وَأَبُو عَمْرٍو وَحَفْصٌ بِفَتْحِ الْعَيْنِ وَهَاءٍ مَضْمُومَةٍ عَلَى التَّذْكِيرِ وَالْجَمْعِ، وَقَرَأَ الْبَاقُونَ بِإِسْكَانِ الْعَيْنِ وَتَاءٍ مُنَوَّنَةٍ عَلَى التَّأْنِيثِ وَالتَّوْحِيدِ.', '237_nashr_rum_sajda:niam');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '347', '(وَاخْتَلَفُوا) فِي: وَالْبَحْرُ يَمُدُّهُ فَقَرَأَ الْبَصْرِيَّانِ بِنَصْبِ الرَّاءِ، وَقَرَأَ الْبَاقُونَ بِالرَّفْعِ', '237_nashr_rum_sajda:bahr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '347', '(وَاخْتَلَفُوا) فِي: خَلَقَهُ فَقَرَأَ نَافِعٌ، وَالْكُوفِيُّونَ بِفَتْحِ اللَّامِ، وَقَرَأَ الْبَاقُونَ بِإِسْكَانِهَا', '237_nashr_rum_sajda:khalaqa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '347', '(وَاخْتَلَفُوا) فِي: مَا أُخْفِيَ فَقَرَأَ يَعْقُوبُ وَحَمْزَةُ بِإِسْكَانِ الْيَاءِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا', '237_nashr_rum_sajda:ukhfi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '347', '(وَاخْتَلَفُوا) فِي: لَمَّا صَبَرُوا فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ وَرُوَيْسٌ بِكَسْرِ اللَّامِ وَتَخْفِيفِ الْمِيمِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ اللَّامِ وَتَشْدِيدِ الْمِيمِ.', '237_nashr_rum_sajda:lamma');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 663, 'ضُعْفًا فَحَرِّكْ لاَ تُنَوِّنْ مُدَّ ثُبْ', 'وَالضَّمَّ فافْتَحْ نَلْ فَتىً وَالرُّومُ صِبْ', '[{"ramz": "ثب", "persons": ["أبو جعفر"]}, {"ramz": "نل", "persons": ["عاصم"]}, {"ramz": "فتى", "persons": ["حمزة", "خلف"]}, {"ramz": "صب", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 664, 'عَنْ خُلْفِ فَوْزٍ أَنْ يَكُونَ أَنِّثَا', 'ثَبْتُ حِمًا أَسْرَى أُسَارَى ثَلِّثَا', '[{"ramz": "عن", "persons": ["حفص"], "khulf": true}, {"ramz": "فوز", "persons": ["حمزة"]}, {"ramz": "ثبت", "persons": ["أبو جعفر"]}, {"ramz": "حما", "persons": ["أبو عمرو", "يعقوب"]}, {"ramz": "ثلثا", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 844, 'نَقُولُ بَعْدُ الْيَا كَفَى اتْلُ يُرْجَعُوا', 'صَدْرٌ وَتَحْتُ صَفْوُ حُلْوٍ شَرَعُوا', '[{"ramz": "كفى", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "اتل", "persons": ["نافع"]}, {"ramz": "صدر", "persons": ["شعبة"]}, {"ramz": "صفو", "persons": ["شعبة"]}, {"ramz": "حلو", "persons": ["أبو عمرو"]}, {"ramz": "شرعوا", "persons": ["روح"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 846, 'دُمْ ثَانِ عَاقِبَةُ رَفْعُهَا سَمَا', 'لِلْعَالَمِينَ اكْسِرْ عِدًا تُرْبُوا ظَمَا', '[{"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "سما", "persons": ["نافع", "ابن كثير", "أبو عمرو", "أبو جعفر", "يعقوب"]}, {"ramz": "عدا", "persons": ["حفص"]}, {"ramz": "ظما", "persons": ["يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 847, 'مَدًا خِطَابٌ ضُمَّ أَسْكِنْ وَشَهُمْ', 'زَيْنُ خِلاَفِ النُّونِ مِنْ نُذِيقَهُمْ', '[{"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "وشهم", "persons": ["روح"]}, {"ramz": "زين", "persons": ["قنبل"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 849, 'وَرَحْمَةٌ فَوْزٌ وَرَفْعُ يَتَّخِذْ', 'فَانْصِبْ ظُبىً صَحْبٍ تُصَاعِرْ حَلَّ إِذْ', '[{"ramz": "فوز", "persons": ["حمزة"]}, {"ramz": "ظبى", "persons": ["يعقوب"]}, {"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "حل", "persons": ["أبو عمرو"]}, {"ramz": "إذ", "persons": ["نافع"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 850, 'شَفَا فَخَفِّفْ مُدَّ نِعْمَةً نِعَمْ', 'عُدْ حُزْ مَدًا وَالبَحْرُ لاَ الْبَصْرِي وَسَمْ', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}, {"ramz": "عد", "persons": ["حفص"]}, {"ramz": "حز", "persons": ["أبو عمرو"]}, {"ramz": "مدا", "persons": ["نافع", "أبو جعفر"]}, {"ramz": "البصري", "persons": ["أبو عمرو", "يعقوب"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 851, 'أُخْفِيَ سَكِّنْ فِي ظُبىً وَإِذْ كَفَى', 'خَلَقَهُ حَرِّكْ لِمَا اكْسِرْ خَفِّفَا', '[{"ramz": "في", "persons": ["حمزة"]}, {"ramz": "ظبى", "persons": ["يعقوب"]}, {"ramz": "إذ", "persons": ["نافع"]}, {"ramz": "كفى", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 852, 'غَيْثُ رِضىً وَيَعْمَلُو مَعًا حَوَى', 'تَظَّاهَروُنَ الضَّمَّ وَالكَسْرَ نَوَى', '[{"ramz": "غيث", "persons": ["رويس"]}, {"ramz": "رضى", "persons": ["حمزة", "الكسائي"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 848, 'آثَارِ فَاجْمَعْ كَهْفُ صَحْبٍ يَنْفَعُ', 'كَفَى وَفِي الطَّوْلِ فَكُوفٍ نَافِعُ', '[{"ramz": "كهف", "persons": ["ابن عامر"]}, {"ramz": "صحب", "persons": ["حفص", "حمزة", "الكسائي", "خلف"]}, {"ramz": "كفى", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "فكوف", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}, {"ramz": "نافع", "persons": ["نافع"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 30:10:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:10:3') AND text = hafs_text('30:10:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:10:3'), hafs_text('30:10:3'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:aqiba'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:10:3') AND text = 'عَٰقِبَةُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:10:3'), 'عَٰقِبَةُ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:aqiba'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 846);

-- 30:11:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:11:8') AND text = hafs_text('30:11:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:11:8'), hafs_text('30:11:8'), 'farsh', NULL, true, 'بتاء الخطاب مبنيًّا للمفعول' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:turjaun'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:11:8') AND text = 'يُرۡجَعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:11:8'), 'يُرۡجَعُونَ', 'farsh', NULL, false, 'بياء الغيبة مبنيًّا للمفعول' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:turjaun'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 844);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:11:8') AND text = 'تَرۡجِعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:11:8'), 'تَرۡجِعُونَ', 'farsh', NULL, false, 'بتاء الخطاب مبنيًّا للفاعل' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:turjaun'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 844);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:11:8') AND text = 'يَرۡجِعُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:11:8'), 'يَرۡجِعُونَ', 'farsh', NULL, false, 'بياء الغيبة مبنيًّا للفاعل' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:turjaun'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 844);

-- 30:22:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:22:13') AND text = hafs_text('30:22:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:22:13'), hafs_text('30:22:13'), 'farsh', NULL, true, 'بكسر اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:alamin'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:22:13') AND text = 'لِّلۡعَٰلَمِينَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:22:13'), 'لِّلۡعَٰلَمِينَ', 'farsh', NULL, false, 'بفتح اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:alamin'), '2', '344', v.n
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
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 846);

-- 30:39:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:39:5') AND text = hafs_text('30:39:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:39:5'), hafs_text('30:39:5'), 'farsh', NULL, true, 'بالياء المفتوحة وفتح الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:liyarbu'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:39:5') AND text = 'لِّتُرۡبُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:39:5'), 'لِّتُرۡبُواْ', 'farsh', NULL, false, 'بالتاء المضمومة وإسكان الواو' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:liyarbu'), '2', '344', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 846) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 847);

-- 30:41:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:41:10') AND text = hafs_text('30:41:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:41:10'), hafs_text('30:41:10'), 'farsh', NULL, true, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:nudhiq'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('عاصم'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لقنبل من رواية ابن شنبوذ'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:41:10') AND text = 'لِنُذِيقَهُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:41:10'), 'لِنُذِيقَهُم', 'farsh', NULL, false, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:nudhiq'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), NULL::int, true, 'لقنبل من رواية ابن مجاهد'::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, 'لقنبل من رواية ابن مجاهد'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 847);

-- 30:50:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:50:3') AND text = hafs_text('30:50:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:50:3'), hafs_text('30:50:3'), 'farsh', NULL, true, 'بالجمع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:athar'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:50:3') AND text = 'أَثَرِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:50:3'), 'أَثَرِ', 'farsh', NULL, false, 'بالإفراد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:athar'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 848);

-- 30:54:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:54:5') AND text = hafs_text('30:54:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:54:5'), hafs_text('30:54:5'), 'farsh', NULL, true, 'بفتح الضاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:daf'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:54:5') AND text = 'ضُعۡفࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:54:5'), 'ضُعۡفࣲ', 'farsh', NULL, false, 'بضم الضاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:daf'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 663) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 664);

-- 30:54:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:54:10') AND text = hafs_text('30:54:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:54:10'), hafs_text('30:54:10'), 'farsh', NULL, true, 'بفتح الضاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:daf'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:54:10') AND text = 'ضُعۡفࣲ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:54:10'), 'ضُعۡفࣲ', 'farsh', NULL, false, 'بضم الضاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:daf'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 663) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 664);

-- 30:54:17
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:54:17') AND text = hafs_text('30:54:17') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:54:17'), hafs_text('30:54:17'), 'farsh', NULL, true, 'بفتح الضاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:daf'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('حمزة'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:54:17') AND text = 'ضُعۡفࣰا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:54:17'), 'ضُعۡفࣰا', 'farsh', NULL, false, 'بضم الضاد' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:daf'), '2', '345', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, true, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('الكسائي'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('يعقوب'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text),
         (person('خلف'), NULL::int, NULL::int, false, 'لحفص الوجهان، الفتح رواية عن عاصم والضم اختيارًا'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 663) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 664);

-- 30:57:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:57:3') AND text = hafs_text('30:57:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:57:3'), hafs_text('30:57:3'), 'farsh', NULL, true, 'بياء التذكير' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:yanfa'), '2', '346', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:57:3') AND text = 'تَنفَعُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:57:3'), 'تَنفَعُ', 'farsh', NULL, false, 'بتاء التأنيث' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:yanfa'), '2', '346', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 848);

-- 31:3:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:3:2') AND text = hafs_text('31:3:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:3:2'), hafs_text('31:3:2'), 'farsh', NULL, true, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:rahma'), '2', '346', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:3:2') AND text = 'وَرَحۡمَةࣱ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:3:2'), 'وَرَحۡمَةࣱ', 'farsh', NULL, false, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:rahma'), '2', '346', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 849);

-- 31:6:13
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:6:13') AND text = hafs_text('31:6:13') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:6:13'), hafs_text('31:6:13'), 'farsh', NULL, true, 'بنصب الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:yattakhidh'), '2', '346', v.n
       FROM w CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:6:13') AND text = 'وَيَتَّخِذُهَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:6:13'), 'وَيَتَّخِذُهَا', 'farsh', NULL, false, 'برفع الذال' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:yattakhidh'), '2', '346', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 849);

-- 31:18:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:18:2') AND text = hafs_text('31:18:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:18:2'), hafs_text('31:18:2'), 'farsh', NULL, true, 'بحذف الألف وتشديد العين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:tusair'), '2', '346', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:18:2') AND text = 'تُصَٰعِرۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:18:2'), 'تُصَٰعِرۡ', 'farsh', NULL, false, 'بألف بعد الصاد وتخفيف العين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:tusair'), '2', '346', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 849) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 850);

-- 31:20:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:20:15') AND text = hafs_text('31:20:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:20:15'), hafs_text('31:20:15'), 'farsh', NULL, true, 'بفتح العين وهاء مضمومة جمعًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:niam'), '2', '346-347', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:20:15') AND text = 'نِعۡمَةࣰ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:20:15'), 'نِعۡمَةࣰ', 'farsh', NULL, false, 'بإسكان العين وتاء منونة منصوبة إفرادًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:niam'), '2', '346-347', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 850);

-- 31:27:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:27:8') AND text = hafs_text('31:27:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:27:8'), hafs_text('31:27:8'), 'farsh', NULL, true, 'بالرفع' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:bahr'), '2', '347', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:27:8') AND text = 'وَٱلۡبَحۡرَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:27:8'), 'وَٱلۡبَحۡرَ', 'farsh', NULL, false, 'بالنصب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:bahr'), '2', '347', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 850);

-- 32:7:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('32:7:5') AND text = hafs_text('32:7:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('32:7:5'), hafs_text('32:7:5'), 'farsh', NULL, true, 'بفتح اللام فعلًا ماضيًا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:khalaqa'), '2', '347', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('32:7:5') AND text = 'خَلۡقَهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('32:7:5'), 'خَلۡقَهُۥ', 'farsh', NULL, false, 'بإسكان اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:khalaqa'), '2', '347', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 851);

-- 32:17:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('32:17:5') AND text = hafs_text('32:17:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('32:17:5'), hafs_text('32:17:5'), 'farsh', NULL, true, 'بفتح الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:ukhfi'), '2', '347', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('32:17:5') AND text = 'أُخۡفِيۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('32:17:5'), 'أُخۡفِيۡ', 'farsh', NULL, false, 'بإسكان الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:ukhfi'), '2', '347', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 851);

-- 32:24:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('32:24:6') AND text = hafs_text('32:24:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('32:24:6'), hafs_text('32:24:6'), 'farsh', NULL, true, 'بفتح اللام وتشديد الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:lamma'), '2', '347', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('32:24:6') AND text = 'لِمَا' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('32:24:6'), 'لِمَا', 'farsh', NULL, false, 'بكسر اللام وتخفيف الميم' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '237_nashr_rum_sajda:lamma'), '2', '347', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 851) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 852);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '237_nashr_rum_sajda:%';
