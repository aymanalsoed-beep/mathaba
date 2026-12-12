-- مولَّد بـ scripts/gen_farsh.py من data/farsh/214_nashr_al_imran_3.json — لا يُحرَّر يدويًا
-- الطيبة من النشر (١٥): خاتمة آل عمران مع قتلوا ويحزن وتخفيف رويس
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '243', '(وَاخْتَلَفُوا) فِي: لَوْ أَطَاعُونَا مَا قُتِلُوا وَبَعْدَهُ (قُتِلُوا فِي سَبِيلِ اللَّهِ) وَآخِرِ السُّورَةِ (وَقَاتَلُوا وَقُتِلُوا) ، وَفِي الْأَنْعَامِ قَتَلُوا أَوْلَادَهُمْ، وَفِي الْحَجِّ ثُمَّ قُتِلُوا أَوْ مَاتُوا، وَاخْتُلِفَ عَنِ الْحُلْوَانِيِّ عَنْهُ، فَرَوَى عَنْهُ التَّشْدِيدَ ابْنُ عَبْدَانَ، وَهِيَ طَرِيقُ الْمَغَارِبَةِ قَاطِبَةً، وَرَوَى عَنْهُ سَائِرُ الْمَشَارِقَةِ التَّخْفِيفَ ... وَأَمَّا الْحَرْفُ الَّذِي بَعْدَ هَذَا، وَهُوَ قُتِلُوا فِي سَبِيلِ اللَّهِ وَحَرْفُ الْحَجِّ ثُمَّ قُتِلُوا فَشَدَّدَ التَّاءَ فِيهِمَا ابْنُ عَامِرٍ. وَأَمَّا حَرْفُ آخِرِ السُّورَةِ. وَقَاتَلُوا وَقُتِلُوا وَحَرْفُ الْأَنْعَامِ قَتَلُوا أَوْلَادَهُمْ فَشَدَّدَ التَّاءَ فِيهِمَا ابْنُ كَثِيرٍ، وَابْنُ عَامِرٍ، وَقَرَأَ الْبَاقُونَ بِالتَّخْفِيفِ فِيهِنَّ.', '214_nashr_al_imran_3:qutilu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '244', '(وَاخْتَلَفُوا) فِي: تَحْسَبَنَّ الَّذِينَ فَرَوَاهُ هِشَامٌ مِنْ طَرِيقَيْهِ مِنْ طَرِيقِ الْعِرَاقِيِّينَ قَاطِبَةً بِالْغَيْبِ، وَاخْتُلِفَ عَنِ الْحُلْوَانِيِّ عَنْهُ مِنْ طُرُقِ الْمَغَارِبَةِ، وَالْمِصْرِيِّينَ فَرَوَاهُ الْأَزْرَقُ الْجَمَّالُ عَنْهُ بِالْغَيْبِ كَذَلِكَ ... وَرَوَاهُ ابْنُ عَبْدَانَ عَنِ الْحُلْوَانِيِّ بِالتَّاءِ عَلَى الْخِطَابِ ... وَبِذَلِكَ قَرَأَ الْبَاقُونَ. وَتَقَدَّمَ اخْتِلَافُهُمْ فِي كَسْرِ السِّينِ وَفَتْحِهَا مِنْهُ، وَمِنْ أَخَوَاتِهِ فِي أَوَاخِرِ الْبَقَرَةِ.', '214_nashr_al_imran_3:tahsabanna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '244', '(وَاخْتَلَفُوا) فِي: وَأَنَّ اللَّهَ لَا يُضِيعُ فَقَرَأَ الْكِسَائِيُّ بِكَسْرِ الْهَمْزَةِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِهَا.', '214_nashr_al_imran_3:wainna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '244', '(وَاخْتَلَفُوا) فِي: يَحْزُنْكَ، وَيَحْزُنُهُمُ، وَيَحْزُنَ الَّذِينَ، وَيَحْزُنُنِي حَيْثُ وَقَعَ فَقَرَأَ نَافِعٌ بِضَمِّ الْيَاءِ وَكَسْرِ الزَّايِ مِنْ كُلِّهِ إِلَّا حَرْفَ الْأَنْبِيَاءِ لَا يَحْزُنُهُمُ الْفَزَعُ فَقَرَأَ أَبُو جَعْفَرٍ فِيهِ وَحْدَهُ بِضَمِّ الْيَاءِ وَكَسْرِ الزَّايِ، وَقَرَأَ الْبَاقُونَ بِفَتْحِ الْيَاءِ وَضَمِّ الزَّايِ فِي الْجَمِيعِ، وَكَذَلِكَ أَبُو جَعْفَرٍ فِي غَيْرِ الْأَنْبِيَاءِ وَنَافِعٌ فِي الْأَنْبِيَاءِ.', '214_nashr_al_imran_3:yahzun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '244', '(وَاخْتَلَفُوا) فِي: لَا تَحْسَبَنَّ الَّذِينَ كَفَرُوا، وَلَا يَحْسَبَنَّ الَّذِينَ يَبْخَلُونَ فَقَرَأَ حَمْزَةُ بِالْخِطَابِ فِيهِمَا، وَقَرَأَ الْبَاقُونَ فِيهِمَا بِالْغَيْبِ.', '214_nashr_al_imran_3:kafaru');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '244', '(وَاخْتَلَفُوا) فِي: نَمِيزَ هُنَا وَالْأَنْفَالِ لِيَمِيزَ اللَّهُ فَقَرَأَ يَعْقُوبُ وَحَمْزَةُ وَالْكِسَائِيُّ، وَخَلَفٌ بِضَمِّ الْيَاءِ الْأُولَى وَتَشْدِيدِ الْيَاءِ الْأُخْرَى فِيهِمَا، وَقَرَأَ الْبَاقُونَ بِالْفَتْحِ وَالتَّخْفِيفِ.', '214_nashr_al_imran_3:yamiz');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '245', 'وَاللَّهُ بِمَا تَعْمَلُونَ خَبِيرٌ فَقَرَأَ ابْنُ كَثِيرٍ، وَالْبَصْرِيَّانِ بِالْغَيْبِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ', '214_nashr_al_imran_3:khabir');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '245', '(وَاخْتَلَفُوا) فِي: سَنَكْتُبُ، وَقَتْلَهُمُ، وَنَقُولُ فَقَرَأَ حَمْزَةُ سَيُكْتَبُ بِالْيَاءِ وَضَمِّهَا وَفَتْحِ التَّاءِ وَقَتْلَهُمُ بِرَفْعِ اللَّامِ (وَيَقُولُ) بِالْيَاءِ، وَقَرَأَ الْبَاقُونَ سَنَكْتُبُ بِالنُّونِ وَفَتْحِهَا وَضَمِّ التَّاءِ وَقَتْلَهُمُ بِالنَّصْبِ وَنَقُولُ بِالنُّونِ.', '214_nashr_al_imran_3:sanaktubu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '245-246', '(وَاخْتَلَفُوا) فِي: وَالزُّبُرِ وَالْكِتَابِ فَقَرَأَ ابْنُ عَامِرٍ وَبِالزُّبُرِ بِزِيَادَةِ بَاءٍ بَعْدَ الْوَاوِ فِي وَبِالزُّبُرِ. (وَاخْتُلِفَ) عَنْ هِشَامٍ فِي وَبِالْكِتَابِ فَرَوَاهُ عَنْهُ الْحُلْوَانِيُّ مِنْ جَمِيعِ طُرُقِهِ إِلَّا مَنْ شَذَّ مِنْهُمْ بِزِيَادَةِ الْبَاءِ ... وَقَطَعَ الْحَافِظُ أَبُو الْعَلَاءِ عَنْ هِشَامٍ مِنْ طَرِيقَيِ الدَّاجُونِيِّ وَالْحُلْوَانِيِّ جَمِيعًا بِالْبَاءِ فِيهِمَا، وَهُوَ الْأَصَحُّ عِنْدِي عَنْ هِشَامٍ وَلَوْلَا ثُبُوتُ الْحَذْفِ عِنْدِي عَنْهُ مِنْ طُرُقِ كِتَابِي هَذَا لَمْ أَذْكُرْهُ، وَقَرَأَ الْبَاقُونَ بِالْحَذْفِ فِيهِمَا، وَكَذَا هُوَ فِي مَصَاحِفِهِمْ.', '214_nashr_al_imran_3:zubur');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '246', '(وَاخْتَلَفُوا) فِي: لَتُبَيِّنُنَّهُ، وَلَا تَكْتُمُونَهُ فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو عَمْرٍو وَأَبُو بَكْرٍ بِالْغَيْبِ فِيهِمَا، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ.', '214_nashr_al_imran_3:tubayyin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '246', '(وَاخْتَلَفُوا) فِي: لَا تَحْسَبَنَّ الَّذِينَ يَفْرَحُونَ فَقَرَأَ الْكُوفِيُّونَ وَيَعْقُوبُ بِالْخِطَابِ، وَقَرَأَ الْبَاقُونَ بِالْغَيْبِ.', '214_nashr_al_imran_3:yafrahun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '246', '(وَاخْتَلَفُوا) فِي: فَلَا تَحْسَبَنَّهُمْ فَقَرَأَ ابْنُ كَثِيرٍ وَأَبُو عَمْرٍو بِالْغَيْبِ وَضَمِّ الْبَاءِ، وَقَرَأَ الْبَاقُونَ بِالْخِطَابِ وَفَتْحِ الْبَاءِ', '214_nashr_al_imran_3:tahsabannahum');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '246', '(وَاخْتَلَفُوا) فِي: (وَقَاتِلُوا وَقُتِلُوا) ، وَفِي التَّوْبَةِ فَيَقْتُلُونَ وَيُقْتَلُونَ فَقَرَأَ حَمْزَةُ وَالْكِسَائِيُّ، وَخَلَفٌ بِتَقْدِيمِ (قُتِلُوا) وَتَقْدِيمِ (يُقْتَلُونَ) الْفِعْلَ الْمَجْهُولَ فِيهِمَا. وَقَرَأَ الْبَاقُونَ بِتَقْدِيمِ الْفِعْلِ الْمُسَمَّى الْفَاعِلِ فِيهِمَا', '214_nashr_al_imran_3:qatalu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '246-247', '(وَاخْتَلَفُوا) فِي: لَا يَغُرَّنَّكَ، وَيَحْطِمَنَّكُمْ، وَيَسْتَخِفَّنَّكَ، فَإِمَّا نَذْهَبَنَّ بِكَ، أَوْ نُرِيَنَّكَ، فَرَوَى رُوَيْسٌ تَخْفِيفَ النُّونِ مِنْ هَذِهِ الْأَفْعَالِ الْخَمْسَةِ فِي الْكَلِمَاتِ الْخَمْسِ ... (وَاتَّفَقَ) أَئِمَّتُنَا فِي الْوَقْفِ لَهُ عَلَى نَذْهَبَنَّ أَنَّهُ بِالْأَلِفِ ... وَقَرَأَ الْبَاقُونَ بِالتَّشْدِيدِ مِنَ الْكَلِمِ الْخَمْسِ.', '214_nashr_al_imran_3:ruways');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '247', '(وَاخْتَلَفُوا) فِي: لَكِنِ الَّذِينَ اتَّقَوْا هُنَا، وَفِي الزُّمَرِ فَقَرَأَ أَبُو جَعْفَرٍ بِتَشْدِيدِ النُّونِ فِيهِمَا، وَقَرَأَ الْبَاقُونَ بِالتَّخْفِيفِ فِيهِمَا.', '214_nashr_al_imran_3:lakinna');

INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 543, 'كَالْحَجِّ واَلآخِرُ وَاْلأَنْعَامُ', 'دُمْ كَمْ وَخُلْفُ يَحْسَبَنَّ لَاَمُوا', '[{"ramz": "دم", "persons": ["ابن كثير"]}, {"ramz": "كم", "persons": ["ابن عامر"]}, {"ramz": "لاموا", "persons": ["هشام"], "khulf": true}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 544, 'وَخَاطِبَنْ ذَا الْكُفْرِ وَالْبُخْلِ فَنَنْ', 'وَفَرَحٍ ظَهْرٌ كَفَى واكْسِرْ وأنْ', '[{"ramz": "فنن", "persons": ["حمزة"]}, {"ramz": "ظهر", "persons": ["يعقوب"]}, {"ramz": "كفى", "persons": ["عاصم", "حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 545, 'الله رُمْ يَحْزُنُ فِي اْلكُلِّ اضْمُمَا', 'مَعْ كَسْرِ ضَمٍّ أَمَّ اْلاَنْبِيَا ثَمَا', '[{"ramz": "رم", "persons": ["الكسائي"]}, {"ramz": "أم", "persons": ["نافع"]}, {"ramz": "ثما", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 546, 'يَمِيزَ ضُمَّ افْتَحْ وَشَدِّدْهُ ظَعَنْ', 'شَفَا مَعًا يَكْتُبُ يَا وَجَهِّلَنْ', '[{"ramz": "ظعن", "persons": ["يعقوب"]}, {"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 547, 'قَتْلَ ارْفَعُوا يَقُولُ يَا فُزْ يَعْمَلو', 'حَقٌّ وَفي الزُّبُرِ بِالْبَا كَمَّلُوا', '[{"ramz": "فز", "persons": ["حمزة"]}, {"ramz": "حق", "persons": ["ابن كثير", "أبو عمرو", "يعقوب"]}, {"ramz": "كملوا", "persons": ["ابن عامر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 548, 'وَبالكِتُابِ الْخُلْفِ لُذ يُبَيِّنُنْ', 'وَيَكْتُمُوُنَ حَبْرُ صِفْ ويَحْسَبَنْ', '[{"ramz": "لذ", "persons": ["هشام"], "khulf": true}, {"ramz": "حبر", "persons": ["ابن كثير", "أبو عمرو"]}, {"ramz": "صف", "persons": ["شعبة"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 549, 'غَيْبٌ وَضَمُّ البَاءِ حَبْرٌ قُتِّلوُا', 'قَدِّمْ وَفِى التَّوْبَةِ أَخِّرْ يَقْتُلُوا', '[{"ramz": "حبر", "persons": ["ابن كثير", "أبو عمرو"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 550, 'شَفَا يَغُرَّنْكَ الْخَفِيفُ يَحْطِمَنْ', 'أَوْ نُرِيَنْ وَيَسْتَخِفَّنْ نَذْهَبَنْ', '[{"ramz": "شفا", "persons": ["حمزة", "الكسائي", "خلف"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 551, 'وَقِفْ بِذَا بِأَلِفٍ غُصْ وَثَمَرْ', 'شَدَّدَ لَكِنَّ الَّذِينَ كَالزُّمَرْ', '[{"ramz": "غص", "persons": ["رويس"]}, {"ramz": "ثمر", "persons": ["أبو جعفر"]}]') ON CONFLICT (source_id, verse_no) DO NOTHING;

-- 3:168:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:168:8') AND text = hafs_text('3:168:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:168:8'), hafs_text('3:168:8'), 'farsh', NULL, true, 'بتخفيف التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:168:8') AND text = 'قُتِّلُواْۗ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:168:8'), 'قُتِّلُواْۗ', 'farsh', NULL, false, 'بتشديد التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'التشديد طريق المغاربة عن الحلواني، والتخفيف لسائر المشارقة'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 542);

-- 3:169:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:169:2') AND text = hafs_text('3:169:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:169:2'), hafs_text('3:169:2'), 'farsh', NULL, true, 'بتاء الخطاب وفتح السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tahsabanna'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:169:2') AND text = 'تَحۡسِبَنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:169:2'), 'تَحۡسِبَنَّ', 'farsh', NULL, false, 'بتاء الخطاب وكسر السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tahsabanna'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 543);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:169:2') AND text = 'يَحۡسَبَنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:169:2'), 'يَحۡسَبَنَّ', 'farsh', NULL, false, 'بياء الغيب وفتح السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tahsabanna'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 543);

-- 3:169:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:169:4') AND text = hafs_text('3:169:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:169:4'), hafs_text('3:169:4'), 'farsh', NULL, true, 'بتخفيف التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:169:4') AND text = 'قُتِّلُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:169:4'), 'قُتِّلُواْ', 'farsh', NULL, false, 'بتشديد التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 542);

-- 3:171:6
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:171:6') AND text = hafs_text('3:171:6') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:171:6'), hafs_text('3:171:6'), 'farsh', NULL, true, 'بفتح الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:wainna'), '2', '244', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:171:6') AND text = 'وَإِنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:171:6'), 'وَإِنَّ', 'farsh', NULL, false, 'بكسر الهمزة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:wainna'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 544) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

-- 3:176:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:176:2') AND text = hafs_text('3:176:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:176:2'), hafs_text('3:176:2'), 'farsh', NULL, true, 'بفتح الياء وضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:176:2') AND text = 'يُحۡزِنكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:176:2'), 'يُحۡزِنكَ', 'farsh', NULL, false, 'بضم الياء وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

-- 3:178:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:178:2') AND text = hafs_text('3:178:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:178:2'), hafs_text('3:178:2'), 'farsh', NULL, true, 'بياء الغيبة وفتح السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:kafaru'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:178:2') AND text = 'يَحۡسِبَنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:178:2'), 'يَحۡسِبَنَّ', 'farsh', NULL, false, 'بياء الغيبة وكسر السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:kafaru'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 544);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:178:2') AND text = 'تَحۡسَبَنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:178:2'), 'تَحۡسَبَنَّ', 'farsh', NULL, false, 'بتاء الخطاب وفتح السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:kafaru'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 544);

-- 3:179:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:179:11') AND text = hafs_text('3:179:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:179:11'), hafs_text('3:179:11'), 'farsh', NULL, true, 'بفتح الياء وكسر الميم وإسكان الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yamiz'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:179:11') AND text = 'يُمَيِّزَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:179:11'), 'يُمَيِّزَ', 'farsh', NULL, false, 'بضم الياء وفتح الميم وكسر الياء مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yamiz'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 546);

-- 3:180:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:180:2') AND text = hafs_text('3:180:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:180:2'), hafs_text('3:180:2'), 'farsh', NULL, true, 'بياء الغيبة وفتح السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:kafaru'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:180:2') AND text = 'يَحۡسِبَنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:180:2'), 'يَحۡسِبَنَّ', 'farsh', NULL, false, 'بياء الغيبة وكسر السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:kafaru'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 544);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:180:2') AND text = 'تَحۡسَبَنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:180:2'), 'تَحۡسَبَنَّ', 'farsh', NULL, false, 'بتاء الخطاب وفتح السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:kafaru'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 544);

-- 3:180:29
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:180:29') AND text = hafs_text('3:180:29') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:180:29'), hafs_text('3:180:29'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:khabir'), '2', '245', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:180:29') AND text = 'يَعۡمَلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:180:29'), 'يَعۡمَلُونَ', 'farsh', NULL, false, 'بياء الغيبة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:khabir'), '2', '245', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 547);

-- 3:181:12
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:181:12') AND text = hafs_text('3:181:12') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:181:12'), hafs_text('3:181:12'), 'farsh', NULL, true, 'بالنون مفتوحة وضم التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:sanaktubu'), '2', '245', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:181:12') AND text = 'سَيُكۡتَبُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:181:12'), 'سَيُكۡتَبُ', 'farsh', NULL, false, 'بياء مضمومة وفتح التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:sanaktubu'), '2', '245', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 546) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 547);

-- 3:181:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:181:15') AND text = hafs_text('3:181:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:181:15'), hafs_text('3:181:15'), 'farsh', NULL, true, 'بنصب اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:sanaktubu'), '2', '245', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:181:15') AND text = 'وَقَتۡلُهُمُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:181:15'), 'وَقَتۡلُهُمُ', 'farsh', NULL, false, 'برفع اللام' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:sanaktubu'), '2', '245', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 546) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 547);

-- 3:181:19
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:181:19') AND text = hafs_text('3:181:19') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:181:19'), hafs_text('3:181:19'), 'farsh', NULL, true, 'بالنون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:sanaktubu'), '2', '245', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:181:19') AND text = 'وَيَقُولُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:181:19'), 'وَيَقُولُ', 'farsh', NULL, false, 'بالياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:sanaktubu'), '2', '245', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 546) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 547);

-- 3:184:10
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:184:10') AND text = hafs_text('3:184:10') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:184:10'), hafs_text('3:184:10'), 'farsh', NULL, true, 'بلا باء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:zubur'), '2', '245-246', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:184:10') AND text = 'وَبِٱلزُّبُرِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:184:10'), 'وَبِٱلزُّبُرِ', 'farsh', NULL, false, 'بزيادة باء قبل حرف التعريف' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:zubur'), '2', '245-246', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 547);

-- 3:184:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:184:11') AND text = hafs_text('3:184:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:184:11'), hafs_text('3:184:11'), 'farsh', NULL, true, 'بغير باء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:zubur'), '2', '245-246', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), NULL::int, false, NULL::text),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:184:11') AND text = 'وَبِٱلۡكِتَٰبِ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:184:11'), 'وَبِٱلۡكِتَٰبِ', 'farsh', NULL, false, 'بزيادة الباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:zubur'), '2', '245-246', v.n
       FROM w CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), NULL::int, true, 'وهو الأصح عن هشام'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 547) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 548);

-- 3:187:8
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:187:8') AND text = hafs_text('3:187:8') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:187:8'), hafs_text('3:187:8'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tubayyin'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:187:8') AND text = 'لَيُبَيِّنُنَّهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:187:8'), 'لَيُبَيِّنُنَّهُۥ', 'farsh', NULL, false, 'بياء الغيب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tubayyin'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 548);

-- 3:187:11
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:187:11') AND text = hafs_text('3:187:11') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:187:11'), hafs_text('3:187:11'), 'farsh', NULL, true, 'بتاء الخطاب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tubayyin'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('حفص'), riwaya('عاصم', 'حفص'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:187:11') AND text = 'يَكۡتُمُونَهُۥ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:187:11'), 'يَكۡتُمُونَهُۥ', 'farsh', NULL, false, 'بياء الغيب' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tubayyin'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 548);

-- 3:188:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:188:2') AND text = hafs_text('3:188:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:188:2'), hafs_text('3:188:2'), 'farsh', NULL, true, 'بتاء الخطاب وفتح السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yafrahun'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:188:2') AND text = 'تَحۡسِبَنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:188:2'), 'تَحۡسِبَنَّ', 'farsh', NULL, false, 'بتاء الخطاب وكسر السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yafrahun'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 544);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:188:2') AND text = 'يَحۡسِبَنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:188:2'), 'يَحۡسِبَنَّ', 'farsh', NULL, false, 'بياء الغيب وكسر السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yafrahun'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 544);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:188:2') AND text = 'يَحۡسَبَنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:188:2'), 'يَحۡسَبَنَّ', 'farsh', NULL, false, 'بياء الغيب وفتح السين' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yafrahun'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 544);

-- 3:188:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:188:14') AND text = hafs_text('3:188:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:188:14'), hafs_text('3:188:14'), 'farsh', NULL, true, 'بتاء الخطاب وفتح السين والباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tahsabannahum'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:188:14') AND text = 'تَحۡسِبَنَّهُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:188:14'), 'تَحۡسِبَنَّهُم', 'farsh', NULL, false, 'بتاء الخطاب وكسر السين وفتح الباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tahsabannahum'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 548) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 549);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:188:14') AND text = 'يَحۡسِبُنَّهُم' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:188:14'), 'يَحۡسِبُنَّهُم', 'farsh', NULL, false, 'بياء الغيب وكسر السين وضم الباء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:tahsabannahum'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 516) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 517) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 548) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 549);

-- 3:195:25-3:195:26
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:195:25', '3:195:26') AND text = hafs_text('3:195:25', '3:195:26') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:195:25', '3:195:26'), hafs_text('3:195:25', '3:195:26'), 'farsh', NULL, true, 'بتقديم قاتلوا وتخفيف قتلوا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:195:25', '3:195:26') AND text = 'وَقَٰتَلُواْ وَقُتِّلُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:195:25', '3:195:26'), 'وَقَٰتَلُواْ وَقُتِّلُواْ', 'farsh', NULL, false, 'بتقديم قاتلوا وتشديد قتلوا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 543) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 549);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:195:25', '3:195:26') AND text = 'وَقُتِلُواْ وَقَٰتَلُواْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:195:25', '3:195:26'), 'وَقُتِلُواْ وَقَٰتَلُواْ', 'farsh', NULL, false, 'بتقديم قتلوا المبني للمفعول على قاتلوا' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 543) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 549);

-- 3:196:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:196:2') AND text = hafs_text('3:196:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:196:2'), hafs_text('3:196:2'), 'farsh', NULL, true, 'بتشديد النون مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:196:2') AND text = 'يَغُرَّنۡكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:196:2'), 'يَغُرَّنۡكَ', 'farsh', NULL, false, 'بتخفيف النون ساكنة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 550) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 551);

-- 3:198:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:198:1') AND text = hafs_text('3:198:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:198:1'), hafs_text('3:198:1'), 'farsh', NULL, true, 'بتخفيف النون ساكنة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:lakinna'), '2', '247', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('3:198:1') AND text = 'لَٰكِنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('3:198:1'), 'لَٰكِنَّ', 'farsh', NULL, false, 'بتشديد النون مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:lakinna'), '2', '247', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 551);

-- 5:41:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('5:41:4') AND text = hafs_text('5:41:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('5:41:4'), hafs_text('5:41:4'), 'farsh', NULL, true, 'بفتح الياء وضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('5:41:4') AND text = 'يُحۡزِنكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('5:41:4'), 'يُحۡزِنكَ', 'farsh', NULL, false, 'بضم الياء وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

-- 6:33:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:33:4') AND text = hafs_text('6:33:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:33:4'), hafs_text('6:33:4'), 'farsh', NULL, true, 'بفتح الياء وضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:33:4') AND text = 'لَيُحۡزِنُكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:33:4'), 'لَيُحۡزِنُكَ', 'farsh', NULL, false, 'بضم الياء وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

-- 6:140:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:140:4') AND text = hafs_text('6:140:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:140:4'), hafs_text('6:140:4'), 'farsh', NULL, true, 'بتخفيف التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('6:140:4') AND text = 'قَتَّلُوٓاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('6:140:4'), 'قَتَّلُوٓاْ', 'farsh', NULL, false, 'بتشديد التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 543);

-- 8:37:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('8:37:1') AND text = hafs_text('8:37:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('8:37:1'), hafs_text('8:37:1'), 'farsh', NULL, true, 'بفتح الياء وكسر الميم وسكون الياء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yamiz'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('8:37:1') AND text = 'لِيُمَيِّزَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('8:37:1'), 'لِيُمَيِّزَ', 'farsh', NULL, false, 'بضم الياء وفتح الميم وكسر الياء مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yamiz'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 546);

-- 9:111:15
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('9:111:15') AND text = hafs_text('9:111:15') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('9:111:15'), hafs_text('9:111:15'), 'farsh', NULL, true, 'ببناء الأول للفاعل والثاني للمفعول' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qatalu'), '2', '246', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('9:111:15') AND text = 'فَيُقۡتَلُونَ وَيَقۡتُلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('9:111:15'), 'فَيُقۡتَلُونَ وَيَقۡتُلُونَ', 'farsh', NULL, false, 'ببناء الأول للمفعول والثاني للفاعل' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qatalu'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 549) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 550);

-- 9:111:16
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('9:111:16') AND text = hafs_text('9:111:16') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('9:111:16'), hafs_text('9:111:16'), 'farsh', NULL, true, 'ببناء الأول للفاعل والثاني للمفعول' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qatalu'), '2', '246', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('9:111:16') AND text = 'فَيُقۡتَلُونَ وَيَقۡتُلُونَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('9:111:16'), 'فَيُقۡتَلُونَ وَيَقۡتُلُونَ', 'farsh', NULL, false, 'ببناء الأول للمفعول والثاني للفاعل' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qatalu'), '2', '246', v.n
       FROM w CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 549) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 550);

-- 10:65:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('10:65:2') AND text = hafs_text('10:65:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('10:65:2'), hafs_text('10:65:2'), 'farsh', NULL, true, 'بفتح الياء وضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('10:65:2') AND text = 'يُحۡزِنكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('10:65:2'), 'يُحۡزِنكَ', 'farsh', NULL, false, 'بضم الياء وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

-- 12:13:3
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('12:13:3') AND text = hafs_text('12:13:3') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('12:13:3'), hafs_text('12:13:3'), 'farsh', NULL, true, 'بفتح الياء وضم الزاي وإسكان الياء الأخيرة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('يعقوب'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('12:13:3') AND text = 'لَيُحۡزِنُنِيَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('12:13:3'), 'لَيُحۡزِنُنِيَ', 'farsh', NULL, false, 'بضم الياء وكسر الزاي وفتح الياء الأخيرة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('12:13:3') AND text = 'لَيَحۡزُنُنِيَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('12:13:3'), 'لَيَحۡزُنُنِيَ', 'farsh', NULL, false, 'بفتح الياء وضم الزاي وفتح الياء الأخيرة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

-- 21:103:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('21:103:2') AND text = hafs_text('21:103:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('21:103:2'), hafs_text('21:103:2'), 'farsh', NULL, true, 'بفتح الياء وضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('21:103:2') AND text = 'يُحۡزِنُهُمُ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('21:103:2'), 'يُحۡزِنُهُمُ', 'farsh', NULL, false, 'بضم الياء وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

-- 22:58:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('22:58:7') AND text = hafs_text('22:58:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('22:58:7'), hafs_text('22:58:7'), 'farsh', NULL, true, 'بتخفيف التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('22:58:7') AND text = 'قُتِّلُوٓاْ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('22:58:7'), 'قُتِّلُوٓاْ', 'farsh', NULL, false, 'بتشديد التاء' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:qutilu'), '2', '243', v.n
       FROM w CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 542) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 543);

-- 27:18:14
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('27:18:14') AND text = hafs_text('27:18:14') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('27:18:14'), hafs_text('27:18:14'), 'farsh', NULL, true, 'بفتح النون مشددة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('27:18:14') AND text = 'يَحۡطِمَنۡكُمۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('27:18:14'), 'يَحۡطِمَنۡكُمۡ', 'farsh', NULL, false, 'بإسكان النون مخففة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 550) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 551);

-- 30:60:7
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:60:7') AND text = hafs_text('30:60:7') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:60:7'), hafs_text('30:60:7'), 'farsh', NULL, true, 'بتشديد النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('30:60:7') AND text = 'يَسۡتَخِفَنۡكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('30:60:7'), 'يَسۡتَخِفَنۡكَ', 'farsh', NULL, false, 'بتخفيف النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 550) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 551);

-- 31:23:4
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:23:4') AND text = hafs_text('31:23:4') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:23:4'), hafs_text('31:23:4'), 'farsh', NULL, true, 'بفتح الياء وضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('31:23:4') AND text = 'يُحۡزِنكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('31:23:4'), 'يُحۡزِنكَ', 'farsh', NULL, false, 'بضم الياء وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

-- 36:76:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:76:2') AND text = hafs_text('36:76:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:76:2'), hafs_text('36:76:2'), 'farsh', NULL, true, 'بفتح الياء وضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('36:76:2') AND text = 'يُحۡزِنكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('36:76:2'), 'يُحۡزِنكَ', 'farsh', NULL, false, 'بضم الياء وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

-- 39:20:1
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('39:20:1') AND text = hafs_text('39:20:1') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('39:20:1'), hafs_text('39:20:1'), 'farsh', NULL, true, 'بتخفيف النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:lakinna'), '2', '247', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('39:20:1') AND text = 'لَٰكِنَّ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('39:20:1'), 'لَٰكِنَّ', 'farsh', NULL, false, 'بتشديد النون مفتوحة' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:lakinna'), '2', '247', v.n
       FROM w CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 551);

-- 43:41:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:41:2') AND text = hafs_text('43:41:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:41:2'), hafs_text('43:41:2'), 'farsh', NULL, true, 'بتشديد النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:41:2') AND text = 'نَذۡهَبَنۡ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:41:2'), 'نَذۡهَبَنۡ', 'farsh', NULL, false, 'بتخفيف النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, 'ويُوقف عليه لرويس بالألف'::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 550) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 551);

-- 43:42:2
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:42:2') AND text = hafs_text('43:42:2') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:42:2'), hafs_text('43:42:2'), 'farsh', NULL, true, 'بتشديد النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن كثير'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو عمرو'), NULL::int, NULL::int, false, NULL::text),
         (person('ابن عامر'), NULL::int, NULL::int, false, NULL::text),
         (person('عاصم'), NULL::int, NULL::int, false, NULL::text),
         (person('حمزة'), NULL::int, NULL::int, false, NULL::text),
         (person('الكسائي'), NULL::int, NULL::int, false, NULL::text),
         (person('أبو جعفر'), NULL::int, NULL::int, false, NULL::text),
         (person('خلف'), NULL::int, NULL::int, false, NULL::text),
         (person('روح'), riwaya('يعقوب', 'روح'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
SELECT 1 FROM w;
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('43:42:2') AND text = 'نُرِيَنۡكَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('43:42:2'), 'نُرِيَنۡكَ', 'farsh', NULL, false, 'بتخفيف النون' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:ruways'), '2', '246-247', v.n
       FROM w CROSS JOIN (VALUES
         (person('رويس'), riwaya('يعقوب', 'رويس'), NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 550) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 551);

-- 58:10:5
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:10:5') AND text = hafs_text('58:10:5') AND is_hafs = true ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:10:5'), hafs_text('58:10:5'), 'farsh', NULL, true, 'بفتح الياء وضم الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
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
WITH f AS (SELECT id FROM wujuh WHERE span_id = span('58:10:5') AND text = 'لِيُحۡزِنَ' AND is_hafs = false ORDER BY id LIMIT 1),
     i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT span('58:10:5'), 'لِيُحۡزِنَ', 'farsh', NULL, false, 'بضم الياء وكسر الزاي' WHERE NOT EXISTS (SELECT 1 FROM f) RETURNING id),
     w AS (SELECT id FROM f UNION ALL SELECT id FROM i),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT w.id, v.p, v.r, v.t, 'mutawatir', v.k, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '214_nashr_al_imran_3:yahzun'), '2', '244', v.n
       FROM w CROSS JOIN (VALUES
         (person('نافع'), NULL::int, NULL::int, false, NULL::text)
       ) v(p, r, t, k, n))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, w.id FROM w JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 545);

UPDATE source_texts SET notes = NULL WHERE notes LIKE '214_nashr_al_imran_3:%';
