-- مولَّد بـ scripts/gen_usul.py من data/usul/811_nashr_idgham_saghir.json — لا يُحرَّر يدويًا
-- أصول النشر (١٣): الإدغام الصغير (إذ، قد، تاء التأنيث، هل وبل)، على الطيبة والنشر
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '3', 'فَأَدْغَمَهَا فِي الْحُرُوفِ السِّتَّةِ أَبُو عَمْرٍو وَهِشَامٌ. وَأَظْهَرَهُمَا عِنْدَهَا نَافِعٌ وَابْنُ كَثِيرٍ وَعَاصِمٌ وَأَبُو جَعْفَرٍ وَيَعْقُوبُ، وَأَدْغَمَهَا فِي التَّاءِ وَالدَّالِ فَقَطْ حَمْزَةُ وَخَلَفٌ، وَأَدْغَمَهَا فِي غَيْرِ الْجِيمِ الْكِسَائِيُّ وَخَلَّادٌ', '811_nashr_idgham_saghir:idh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '3', 'وَأَمَّا ابْنُ ذَكْوَانَ فَأَظْهَرَهَا فِي غَيْرِ الدَّالِ. وَاخْتُلِفَ عَنْهُ فِي الدَّالِ فَرَوَى عَنْهُ الْأَخْفَشُ إِدْغَامَهَا فِي الدَّالِ. وَرَوَى عَنْهُ الصُّورِيُّ إِظْهَارَهَا عِنْدَهَا أَيْضًا', '811_nashr_idgham_saghir:idh_dh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '3-4', 'فَأَدْغَمَهَا فِيهِنَّ أَبُو عَمْرٍو وَحَمْزَةُ، وَالْكِسَائِيُّ وَخَلَفٌ وَهِشَامٌ، وَاخْتُلِفَ عَنْ هِشَامٍ فِي لَقَدْ ظَلَمَكَ فِي ص', '811_nashr_idgham_saghir:qad');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '4', 'فَرَوَى الْجُمْهُورُ مِنَ الْمَغَارِبَةِ وَكَثِيرٌ مِنَ الْعِرَاقِيِّينَ عَنْهُ مِنْ طَرِيقَيْهِ الْإِظْهَارَ. وَهُوَ الَّذِي فِي التَّيْسِيرِ وَالتَّبْصِرَةِ، وَالْهِدَايَةِ، وَالتَّلْخِيصِ، وَالشَّاطِبِيَّةِ، وَالْمُبْهِجِ، وَغَيْرِهَا. وَبِهِ قَرَأَ صَاحِبُ التَّجْرِيدِ عَلَى عَبْدِ الْبَاقِي فِي فَارِسَ، وَرَوَى جُمْهُورُ الْعِرَاقِيِّينَ وَبَعْضُ الْمَغَارِبَةِ عَنْهُ الْإِدْغَامَ', '811_nashr_idgham_saghir:qad_h');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '4', 'وَأَدْغَمَهَا ابْنُ ذَكْوَانَ فِي الثَّلَاثَةِ الْأُوَلِ وَهِيَ: الذَّالُ. وَالظَّاءُ. وَالضَّادُ فَقَطْ، وَاخْتُلِفَ عَنْهُ فِي الزَّايِ', '811_nashr_idgham_saghir:qad_dh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '4', 'وَأَدْغَمَهَا وَرْشٌ فِي الضَّادِ وَالظَّاءِ فَوَافَقَ ابْنَ ذَكْوَانَ فِيهِمَا. وَأَظْهَرَهَا عِنْدَ بَاقِي الْحُرُوفِ. وَأَظْهَرَهَا الْبَاقُونَ عِنْدَ حُرُوفِهَا الثَّمَانِيَةِ وَهُمْ: ابْنُ كَثِيرٍ وَعَاصِمٌ وَأَبُو جَعْفَرٍ وَيَعْقُوبُ وَقَالُونُ', '811_nashr_idgham_saghir:qad_w');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '5', 'فَأَدْغَمَهَا فِي الْحُرُوفِ السِّتَّةِ أَبُو عَمْرٍو وَحَمْزَةُ وَالْكِسَائِيُّ. وَأَدْغَمَهَا الْأَزْرَقُ عَنْ وَرْشٍ فِي الظَّاءِ فَقَطْ. وَأَظْهَرَهَا خَلَفٌ فِي الثَّاءِ حَسْبُ، وَأَدْغَمَهَا ابْنُ عَامِرٍ فِي الصَّادِ وَالظَّاءِ. وَأَدْغَمَهَا هِشَامٌ فِي الثَّاءِ. وَاخْتُلِفَ عَنْهُ فِي حُرُوفِ (سَجَزَ)', '811_nashr_idgham_saghir:ta');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '5', 'فَأَدْغَمَهَا الدَّاجُونِيُّ عَنْ أَصْحَابِهِ عَنْهُ، وَكَذَلِكَ ابْنُ عَبْدَانَ عَنِ الْحُلْوَانِيِّ عَنْهُ مِنْ طَرِيقِ أَبِيِ الْعِزِّ عَنْ شَيْخِهِ عَنِ ابْنِ نَفِيسٍ وَمِنْ طَرِيقِ الطَّرَسُوسِيِّ كِلَيْهِمَا عَنِ السَّامَرِّيِّ عَنْهُ وَبِهِ قَطَعَ لِهِشَامٍ وَحْدَهُ فِي الْعُنْوَانِ وَالتَّجْرِيدِ', '811_nashr_idgham_saghir:ta_h');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '5', 'وَاخْتُلِفَ عَنِ الْحُلْوَانِيِّ فِي لَهُدِّمَتْ صَوَامِعُ فَرَوَى الْجُمْهُورُ عَنْهُ إِظْهَارَهَا وَهُوَ الَّذِي فِي التَّيْسِيرِ، وَالشَّاطِبِيَّةِ، وَالتَّبْصِرَةِ، وَالْهِدَايَةِ، وَالتَّذْكِرَةِ، وَالتَّلْخِيصِ، وَغَيْرِهَا. وَقَطَعَ بِالْوَجْهَيْنِ لَهُ صَاحِبُ الْكَافِي', '811_nashr_idgham_saghir:ta_hs');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '5', 'وَأَظْهَرَهَا ابْنُ ذَكْوَانَ عِنْدَ حُرُوفِ (سَجَزَ) الْمُتَقَدِّمَةِ، وَاخْتُلِفَ عَنْهُ فِي الثَّاءِ فَرَوَى عَنْهُ الصُّورِيُّ إِظْهَارَهَا عِنْدَهَا. وَرَوَى الْأَخْفَشُ إِدْغَامَهَا فِيهَا', '811_nashr_idgham_saghir:ta_dh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '6', 'وَالْبَاقُونَ بِإِظْهَارِهَا عِنْدَ الْأَحْرُفِ السِّتَّةِ وَهُمُ ابْنُ كَثِيرٍ وَعَاصِمٌ وَأَبُو جَعْفَرٍ وَيَعْقُوبُ وَقَالُونُ وَالْأَصْبَهَانِيُّ عَنْ وَرْشٍ', '811_nashr_idgham_saghir:ta_rest');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '7', 'فَأَدْغَمَ اللَّامَ مِنْهُمَا فِي الْأَحْرُفِ الثَّمَانِيَةِ الْكِسَائِيُّ. وَوَافَقَهُ حَمْزَةُ فِي التَّاءِ وَالثَّاءِ، وَالسِّينِ', '811_nashr_idgham_saghir:hal');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '7', 'وَاخْتُلِفَ عَنْهُ فِي بَلْ طَبَعَ فَرَوَى جَمَاعَةٌ مِنْ أَهْلِ الْأَدَاءِ عَنْهُ إِدْغَامَهَا وَبِهِ قَرَأَ الدَّانِيُّ عَلَى أَبِي الْفَتْحِ فَارِسٍ فِي رِوَايَةِ خَلَّادٍ، وَكَذَا رَوَى صَاحِبُ التَّجْرِيدِ عَنْ أَبِي الْحُسَيْنِ الْفَارِسِيِّ عَنْ خَلَّادٍ، وَرَوَاهُ نَصًّا عَنْهُ مُحَمَّدُ بْنُ سَعِيدٍ وَمُحَمَّدُ بْنُ عِيسَى، وَرَوَاهُ الْجُمْهُورُ عَنْ خَلَّادٍ بِالْإِظْهَارِ وَبِهِ قَرَأَ الدَّانِيُّ عَنْ أَبِي الْحَسَنِ بْنِ غَلْبُونَ وَاخْتَارَ الْإِدْغَامَ، وَقَالَ فِي التَّيْسِيرِ: وَبِهِ آخُذُ. وَرَوَى صَاحِبُ الْمُبْهِجِ عَنِ الْمُطَّوِّعِيِّ عَنْ خَلَفٍ بِإِدْغَامِهِ. وَقَالَ ابْنُ مُجَاهِدٍ فِي كِتَابِهِ عَنْ أَصْحَابِهِ عَنْ خَلَفٍ عَنْ سُلَيْمٍ أَنَّهُ كَانَ يَقْرَأُ عَلَى حَمْزَةَ بَلْ طَبَعَ مُدْغَمًا فَيُجِيزُهُ. وَقَالَ خَلَفٌ فِي كِتَابِهِ عَنْ سُلَيْمٍ عَنْ حَمْزَةَ أَنَّهُ كَانَ يَقْرَأُ عَلَيْهِ بِالْإِظْهَارِ فَيُجِيزُهُ وَبِالْإِدْغَامِ فَلَا يَرُدُّهُ. وَكَذَا رَوَى الدُّورِيُّ عَنْ سُلَيْمٍ، وَكَذَا رَوَى الْعَبْسِيُّ وَالْعِجْلِيُّ عَنْ حَمْزَةَ. وَهَذَا صَرِيحٌ فِي ثُبُوتِ الْوَجْهَيْنِ جَمِيعًا عَنْ حَمْزَةَ', '811_nashr_idgham_saghir:tab');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '7', 'وَأَظْهَرَهَا هِشَامٌ عِنْدَ الضَّادِ وَالنُّونِ فَقَطْ وَأَدْغَمَهَا عِنْدَ السِّتَّةِ الْأَحْرُفِ الْبَاقِيَةِ، وَهَذَا هُوَ الصَّوَابُ وَالَّذِي عَلَيْهِ الْجُمْهُورُ وَهُوَ الَّذِي تَقْتَضِيهِ أُصُولُهُ', '811_nashr_idgham_saghir:hal_h');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '8', 'وَاسْتَثْنَى جُمْهُورُ رُوَاةِ الْإِدْغَامِ عَنْ هِشَامٍ اللَّامَ مِنْ هَلْ فِي سُورَةِ الرَّعْدِ فِي قَوْلِهِ: هَلْ تَسْتَوِي الظُّلُمَاتُ وَالنُّورُ. وَهَذَا هُوَ الَّذِي فِي الشَّاطِبِيَّةِ وَالتَّيْسِيرِ وَالْكَافِي، وَالتَّبْصِرَةِ، وَالْهَادِي، وَالْهِدَايَةِ، وَالتَّذْكِرَةِ، وَالتَّلْخِيصِ، وَالْمُسْتَنِيرِ، وَغَايَةِ أَبِي الْعَلَاءِ. وَلَمْ يَسْتَثْنِهَا أَبُو الْعِزِّ الْقَلَانِسِيُّ فِي كِفَايَتِهِ', '811_nashr_idgham_saghir:hal_r');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '8', 'وَأَظْهَرَ الْبَاقُونَ اللَّامَ مِنْهُمَا عِنْدَ الْحُرُوفِ الثَّمَانِيَةِ إِلَّا أَبَا عَمْرٍو فَإِنَّهُ يُدْغِمُ اللَّامَ مِنْ هَلْ تَرَى. فِي الْمُلْكِ وَالْحَاقَّةِ', '811_nashr_idgham_saghir:hal_aa');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 254, 'إِذْ فِي الصَّفِيرِ وَتَجِدْ أَدْغِمْ حَلاَ', 'لِيْ وَبِغَيْرِ الْجِيمِ قَاضٍ رَتَّلاَ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 255, 'وَالْخُلْفُ فِي الدَّالِ مُصِيبٌ وَفَتَى', 'قَدْ وَصَّلَ اْلإدْغَامَ فِى دَالٍ وَتَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 256, 'بِالْجِيمِ وَالصَّفِيرِ وَالذَّالِ ادُّغِمْ', 'قَدْ وَبِضَادِ الشِّينِ وَالظَّا تَنْعَجِمْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 257, 'حُكْمٌ شَفَا لَفْظًا وَخُلْفُ ظَلَمَكْ', 'لَهُ وَوَرْشُ الظَّاءَ وَالضَّادَ مَلَكْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 258, 'َوالضَّادُ وَالظَّا الذَّالُ فِيهَا وَافَقَا', 'مَاضٍ وَخُلْفُهُ بِزَايٍ وُثِّقَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 259, 'وَتَاءُ تَأْنِيثٍ بِجِيمِ الظَّا وَثَا', 'مَعَ الصَّفِيرِ ادْغِمْ رِضىً حُزْ وَجَثَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 260, 'بِالظَّا وَبَزَّارٌ بِغَيْرِ الثَّا وَكَمْ', 'بِالصَّادِ وَالظَّا وَسَجَزْ خُلْفٌ لَزِمْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 261, 'كَهُدِّمَتْ وَالثَّا لَناَ والْخُلْفُ مِلْ', 'مَعْ أَنْبَتَتْ لاَ وَجَبَتْ وَإِنْ نُقِلْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 262, 'وَبَلْ وَهَلْ فِى تَا وَثَا السِّينِ ادُّغِمْ', 'وَزَايِ طَا ظَا النُّونِ وَالضَّادِ رُسِمْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 263, 'وَالسِّينُ مَعْ تَاءٍ وَثَا فِدْ وَاخْتُلِفْ', 'بِالطَّاءِ عَنْهُ هَلْ تَرَى الادْغَامُ حِفْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 264, 'وَعَنْ هِشَامٍ غَيْرُ نَضٍّ يُدَّغَمْ', 'عَنْ جُلِّهِمْ لاَحَرْفُ رَعْدٍ فِى اْلأَتَمْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- إدغام ذال إذ في التاء: 18 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'ذال إذ'), 'إدغام ذال إذ في التاء', 'ذال «إذ» عند التاء: يدغمها أبو عمرو وهشام والكسائي وحمزة من روايتيه وخلف. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "idh", "letters": "ت"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلاد'), riwaya('حمزة', 'خلاد'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), riwaya('حمزة', 'خلف'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:166:1', '2:166:2', 'إِذ تَّبَرَّأَ'),
  ('3:124:1', '3:124:2', 'إِذ تَّقُولُ'),
  ('3:152:5', '3:152:6', 'إِذ تَّحُسُّونَهُم'),
  ('3:153:1', '3:153:2', 'إِذ تُّصۡعِدُونَ'),
  ('5:110:27', '5:110:28', 'وَإِذ تَّخۡلُقُ'),
  ('5:110:43', '5:110:44', 'وَإِذ تُّخۡرِجُ'),
  ('7:163:12', '7:163:13', 'إِذ تَّأۡتِيهِمۡ'),
  ('7:167:1', '7:167:2', 'وَإِذ تَّأَذَّنَ'),
  ('8:9:1', '8:9:2', 'إِذ تَّسۡتَغِيثُونَ'),
  ('10:61:18', '10:61:19', 'إِذ تُّفِيضُونَ'),
  ('14:7:1', '14:7:2', 'وَإِذ تَّأَذَّنَ'),
  ('20:40:1', '20:40:2', 'إِذ تَّمۡشِيٓ'),
  ('24:15:1', '24:15:2', 'إِذ تَّلَقَّوۡنَهُۥ'),
  ('26:72:4', '26:72:5', 'إِذ تَّدۡعُونَ'),
  ('33:37:1', '33:37:2', 'وَإِذ تَّقُولُ'),
  ('34:33:10', '34:33:11', 'إِذ تَّأۡمُرُونَنَآ'),
  ('38:21:5', '38:21:6', 'إِذ تَّسَوَّرُواْ'),
  ('40:10:11', '40:10:12', 'إِذ تُّدۡعَوۡنَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'ذال إذ', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'ذال إذ'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 254) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'ذال إذ'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 254) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام ذال إذ في الدال: 4 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'ذال إذ'), 'إدغام ذال إذ في الدال', 'ذال «إذ» عند الدال: يدغمها أبو عمرو وهشام والكسائي وحمزة وخلف، وابن ذكوان بخلف عنه. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "idh", "letters": "د"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الدال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الدال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الدال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الدال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلاد'), riwaya('حمزة', 'خلاد'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الدال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), riwaya('حمزة', 'خلف'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الدال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الدال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('15:52:1', '15:52:2', 'إِذ دَّخَلُواْ'),
  ('18:39:2', '18:39:3', 'إِذ دَّخَلۡتَ'),
  ('38:22:1', '38:22:2', 'إِذ دَّخَلُواْ'),
  ('51:25:1', '51:25:2', 'إِذ دَّخَلُواْ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'ذال إذ', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'ذال إذ'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh_dh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 254) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'ذال إذ'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh_dh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 254) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الدال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام ذال إذ في الزاي والصاد والسين: 5 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'ذال إذ'), 'إدغام ذال إذ في الزاي والصاد والسين', 'ذال «إذ» عند الزاي والصاد والسين: يدغمها أبو عمرو وهشام والكسائي وخلاد. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "idh", "letters": "زصس"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الزاي والصاد والسين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الزاي والصاد والسين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الزاي والصاد والسين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الزاي والصاد والسين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلاد'), riwaya('حمزة', 'خلاد'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('8:48:1', '8:48:2', 'وَإِذ زَّيَّنَ'),
  ('24:12:2', '24:12:3', 'إِذ سَّمِعۡتُمُوهُ'),
  ('24:16:2', '24:16:3', 'إِذ سَّمِعۡتُمُوهُ'),
  ('33:10:8', '33:10:9', 'وَإِذ زَّاغَتِ'),
  ('46:29:1', '46:29:2', 'وَإِذ صَّرَفۡنَآ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'ذال إذ', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'ذال إذ'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh_dh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 254) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'ذال إذ'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 254) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الزاي والصاد والسين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام ذال إذ في الجيم: 19 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'ذال إذ'), 'إدغام ذال إذ في الجيم', 'ذال «إذ» عند الجيم: يدغمها أبو عمرو وهشام. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "idh", "letters": "ج"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الجيم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الجيم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:125:1', '2:125:2', 'وَإِذ جَّعَلۡنَا'),
  ('5:20:10', '5:20:11', 'إِذ جَّعَلَ'),
  ('5:110:52', '5:110:53', 'إِذ جِّئۡتَهُم'),
  ('6:43:2', '6:43:3', 'إِذ جَّآءَهُم'),
  ('7:5:4', '7:5:5', 'إِذ جَّآءَهُم'),
  ('7:69:12', '7:69:13', 'إِذ جَّعَلَكُمۡ'),
  ('7:74:2', '7:74:3', 'إِذ جَّعَلَكُمۡ'),
  ('17:94:6', '17:94:7', 'إِذ جَّآءَهُمُ'),
  ('17:101:10', '17:101:11', 'إِذ جَّآءَهُمۡ'),
  ('18:55:6', '18:55:7', 'إِذ جَّآءَهُمُ'),
  ('25:29:6', '25:29:7', 'إِذ جَّآءَنِيۗ'),
  ('33:9:8', '33:9:9', 'إِذ جَّآءَتۡكُمۡ'),
  ('33:10:1', '33:10:2', 'إِذ جَّآءُوكُم'),
  ('34:32:11', '34:32:12', 'إِذ جَّآءَكُمۖ'),
  ('36:13:6', '36:13:7', 'إِذ جَّآءَهَا'),
  ('37:84:1', '37:84:2', 'إِذ جَّآءَ'),
  ('39:32:9', '39:32:10', 'إِذ جَّآءَهُۥٓۚ'),
  ('41:14:1', '41:14:2', 'إِذ جَّآءَتۡهُمُ'),
  ('48:26:1', '48:26:2', 'إِذ جَّعَلَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'ذال إذ', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'ذال إذ'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh_dh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 254) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'ذال إذ'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:idh'), '2'::text, '3'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 254) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام ذال إذ في الجيم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام دال قد في الضاد والظاء: 17 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'دال قد'), 'إدغام دال قد في الضاد والظاء', 'دال «قد» عند الضاد والظاء: يدغمها أبو عمرو وحمزة والكسائي وخلف وهشام (وبخلف عنه في «لقد ظلمك»)، وابن ذكوان وورش. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "qad", "letters": "ضظ"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الضاد والظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الضاد والظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الضاد والظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الضاد والظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الضاد والظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الضاد والظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الضاد والظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الضاد والظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:108:15', '2:108:16', 'فَقَد ضَّلَّ'),
  ('2:231:18', '2:231:19', 'فَقَد ظَّلَمَ'),
  ('4:116:17', '4:116:18', 'فَقَد ضَّلَّ'),
  ('4:136:25', '4:136:26', 'فَقَد ضَّلَّ'),
  ('4:167:8', '4:167:9', 'قَد ضَّلُّواْ'),
  ('5:12:42', '5:12:43', 'فَقَد ضَّلَّ'),
  ('5:77:14', '5:77:15', 'قَد ضَّلُّواْ'),
  ('6:56:15', '6:56:16', 'قَد ضَّلَلۡتُ'),
  ('6:140:16', '6:140:17', 'قَد ضَّلُّواْ'),
  ('7:149:7', '7:149:8', 'قَد ضَّلُّواْ'),
  ('30:58:1', '30:58:2', 'وَلَقَد ضَّرَبۡنَا'),
  ('33:36:21', '33:36:22', 'فَقَد ضَّلَّ'),
  ('37:71:1', '37:71:2', 'وَلَقَد ضَّلَّ'),
  ('38:24:2', '38:24:3', 'لَقَد ظَّلَمَكَ'),
  ('39:27:1', '39:27:2', 'وَلَقَد ضَّرَبۡنَا'),
  ('60:1:45', '60:1:46', 'فَقَد ضَّلَّ'),
  ('65:1:31', '65:1:32', 'فَقَد ظَّلَمَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'دال قد', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'دال قد'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_h'), '2'::text, '4'::text, NULL::text, ARRAY['38:24:2']::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 256) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 257) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 258);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'دال قد'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_dh'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], ARRAY['38:24:2']::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_h'), '2'::text, '4'::text, NULL::text, ARRAY['38:24:2']::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 256) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 257) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 258);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الضاد والظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام دال قد في الذال: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'دال قد'), 'إدغام دال قد في الذال', 'دال «قد» عند الذال: يدغمها أبو عمرو وحمزة والكسائي وخلف وهشام وابن ذكوان. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "qad", "letters": "ذ"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الذال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الذال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الذال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الذال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الذال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الذال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('7:179:1', '7:179:2', 'وَلَقَد ذَّرَأۡنَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'دال قد', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'دال قد'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 256) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 257) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 258);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'دال قد'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_dh'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 256) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 257) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 258);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الذال' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام دال قد في الزاي: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'دال قد'), 'إدغام دال قد في الزاي', 'دال «قد» عند الزاي: يدغمها أبو عمرو وحمزة والكسائي وخلف وهشام، وابن ذكوان بخلف عنه. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "qad", "letters": "ز"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('67:5:1', '67:5:2', 'وَلَقَد زَّيَّنَّا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'دال قد', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'دال قد'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_dh'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 256) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 257) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 258);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'دال قد'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_dh'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 256) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 257) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 258);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في الزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام دال قد في السين والجيم والصاد والشين: 75 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'دال قد'), 'إدغام دال قد في السين والجيم والصاد والشين', 'دال «قد» عند السين والجيم والصاد والشين: يدغمها أبو عمرو وحمزة والكسائي وخلف وهشام. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "qad", "letters": "سجصش"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في السين والجيم والصاد والشين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في السين والجيم والصاد والشين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في السين والجيم والصاد والشين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في السين والجيم والصاد والشين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في السين والجيم والصاد والشين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:92:1', '2:92:2', 'وَلَقَد جَّآءَكُم'),
  ('3:49:6', '3:49:7', 'قَد جِّئۡتُكُم'),
  ('3:152:1', '3:152:2', 'وَلَقَد صَّدَقَكُمُ'),
  ('3:173:7', '3:173:8', 'قَد جَّمَعُواْ'),
  ('3:183:16', '3:183:17', 'قَد جَّآءَكُمۡ'),
  ('4:22:10', '4:22:11', 'قَد سَّلَفَۚ'),
  ('4:23:48', '4:23:49', 'قَد سَّلَفَۗ'),
  ('4:153:10', '4:153:11', 'فَقَد سَّأَلُواْ'),
  ('4:170:3', '4:170:4', 'قَد جَّآءَكُمُ'),
  ('4:174:3', '4:174:4', 'قَد جَّآءَكُم'),
  ('5:15:3', '5:15:4', 'قَد جَّآءَكُمۡ'),
  ('5:15:17', '5:15:18', 'قَد جَّآءَكُم'),
  ('5:19:3', '5:19:4', 'قَد جَّآءَكُمۡ'),
  ('5:19:20', '5:19:21', 'فَقَد جَّآءَكُم'),
  ('5:32:28', '5:32:29', 'وَلَقَد جَّآءَتۡهُمۡ'),
  ('5:102:1', '5:102:2', 'قَد سَّأَلَهَا'),
  ('5:113:10', '5:113:11', 'قَد صَّدَقۡتَنَا'),
  ('6:34:18', '6:34:19', 'وَلَقَد جَّآءَكَ'),
  ('6:94:1', '6:94:2', 'وَلَقَد جِّئۡتُمُونَا'),
  ('6:104:1', '6:104:2', 'قَد جَّآءَكُم'),
  ('6:157:11', '6:157:12', 'فَقَد جَّآءَكُم'),
  ('7:43:24', '7:43:25', 'لَقَد جَّآءَتۡ'),
  ('7:52:1', '7:52:2', 'وَلَقَد جِّئۡنَٰهُم'),
  ('7:53:13', '7:53:14', 'قَد جَّآءَتۡ'),
  ('7:73:14', '7:73:15', 'قَد جَّآءَتۡكُم'),
  ('7:85:14', '7:85:15', 'قَد جَّآءَتۡكُم'),
  ('7:101:7', '7:101:8', 'وَلَقَد جَّآءَتۡهُمۡ'),
  ('7:105:10', '7:105:11', 'قَد جِّئۡتُكُم'),
  ('8:19:3', '8:19:4', 'فَقَد جَّآءَكُمُ'),
  ('8:31:6', '8:31:7', 'قَد سَّمِعۡنَا'),
  ('8:38:9', '8:38:10', 'قَد سَّلَفَ'),
  ('9:128:1', '9:128:2', 'لَقَد جَّآءَكُمۡ'),
  ('10:57:3', '10:57:4', 'قَد جَّآءَتۡكُم'),
  ('10:94:14', '10:94:15', 'لَقَد جَّآءَكَ'),
  ('10:108:4', '10:108:5', 'قَد جَّآءَكُمُ'),
  ('11:32:3', '11:32:4', 'قَد جَّٰدَلۡتَنَا'),
  ('11:69:1', '11:69:2', 'وَلَقَد جَّآءَتۡ'),
  ('11:76:6', '11:76:7', 'قَد جَّآءَ'),
  ('12:30:11', '12:30:12', 'قَد شَّغَفَهَا'),
  ('12:77:4', '12:77:5', 'فَقَد سَّرَقَ'),
  ('12:100:15', '12:100:16', 'قَد جَّعَلَهَا'),
  ('15:16:1', '15:16:2', 'وَلَقَد جَّعَلۡنَا'),
  ('16:91:11', '16:91:12', 'وَقَد جَّعَلۡتُمُ'),
  ('16:113:1', '16:113:2', 'وَلَقَد جَّآءَهُمۡ'),
  ('17:33:12', '17:33:13', 'فَقَد جَّعَلۡنَا'),
  ('17:41:1', '17:41:2', 'وَلَقَد صَّرَّفۡنَا'),
  ('17:89:1', '17:89:2', 'وَلَقَد صَّرَّفۡنَا'),
  ('18:54:1', '18:54:2', 'وَلَقَد صَّرَّفۡنَا'),
  ('18:71:12', '18:71:13', 'لَقَد جِّئۡتَ'),
  ('19:24:6', '19:24:7', 'قَد جَّعَلَ'),
  ('19:27:7', '19:27:8', 'لَقَد جِّئۡتِ'),
  ('19:43:3', '19:43:4', 'قَد جَّآءَنِي'),
  ('20:47:12', '20:47:13', 'قَد جِّئۡنَٰكَ'),
  ('20:99:7', '20:99:8', 'قَد سَّبَقَۚ'),
  ('25:4:13', '25:4:14', 'فَقَد جَّآءُو'),
  ('25:50:1', '25:50:2', 'وَلَقَد صَّرَّفۡنَٰهُ'),
  ('29:39:4', '29:39:5', 'وَلَقَد جَّآءَهُم'),
  ('34:20:1', '34:20:2', 'وَلَقَد صَّدَّقَ'),
  ('37:105:1', '37:105:2', 'قَد صَّدَّقۡتَ'),
  ('37:171:1', '37:171:2', 'وَلَقَد سَّبَقَتۡ'),
  ('39:59:2', '39:59:3', 'قَد جَّآءَتۡكَ'),
  ('40:28:15', '40:28:16', 'وَقَد جَّآءَكُم'),
  ('40:34:1', '40:34:2', 'وَلَقَد جَّآءَكُمۡ'),
  ('43:63:6', '43:63:7', 'قَد جِّئۡتُكُم'),
  ('43:78:1', '43:78:2', 'لَقَد جِّئۡنَٰكُم'),
  ('44:13:4', '44:13:5', 'وَقَد جَّآءَهُمۡ'),
  ('47:18:8', '47:18:9', 'فَقَد جَّآءَ'),
  ('53:23:21', '53:23:22', 'وَلَقَد جَّآءَهُم'),
  ('54:4:1', '54:4:2', 'وَلَقَد جَّآءَهُم'),
  ('54:38:1', '54:38:2', 'وَلَقَد صَّبَّحَهُم'),
  ('54:41:1', '54:41:2', 'وَلَقَد جَّآءَ'),
  ('58:1:1', '58:1:2', 'قَد سَّمِعَ'),
  ('65:3:16', '65:3:17', 'قَد جَّعَلَ'),
  ('66:4:5', '66:4:6', 'فَقَد صَّغَتۡ'),
  ('67:9:3', '67:9:4', 'قَد جَّآءَنَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'دال قد', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'دال قد'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_dh'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad_w'), '2'::text, '4'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 256) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 257) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 258);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'دال قد'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:qad'), '2'::text, '3-4'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 255) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 256) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 257) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 258);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام دال قد في السين والجيم والصاد والشين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام تاء التأنيث في الظاء: 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'تاء التأنيث'), 'إدغام تاء التأنيث في الظاء', 'تاء التأنيث عند الظاء: يدغمها أبو عمرو وحمزة والكسائي وخلف وابن عامر، والأزرق عن ورش. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "ta", "letters": "ظ"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('6:138:13', '6:138:14', 'حُرِّمَت ظُّهُورُهَا'),
  ('6:146:16', '6:146:17', 'حَمَلَت ظُّهُورُهُمَآ'),
  ('21:11:5', '21:11:6', 'كَانَت ظَّالِمَةࣰ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'تاء التأنيث', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'تاء التأنيث'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 259) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 260) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 261);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'تاء التأنيث'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 259) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 260) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 261);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الظاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام تاء التأنيث في الثاء: 6 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'تاء التأنيث'), 'إدغام تاء التأنيث في الثاء', 'تاء التأنيث عند الثاء: يدغمها أبو عمرو وحمزة والكسائي وهشام، وابن ذكوان بخلف عنه. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "ta", "letters": "ث"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الثاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الثاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الثاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الثاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الثاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('9:25:20', '9:25:21', 'رَحُبَت ثُّمَّ'),
  ('11:95:9', '11:95:10', 'بَعِدَت ثَّمُودُ'),
  ('26:141:1', '26:141:2', 'كَذَّبَت ثَّمُودُ'),
  ('54:23:1', '54:23:2', 'كَذَّبَت ثَّمُودُ'),
  ('69:4:1', '69:4:2', 'كَذَّبَت ثَّمُودُ'),
  ('91:11:1', '91:11:2', 'كَذَّبَت ثَّمُودُ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'تاء التأنيث', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'تاء التأنيث'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_dh'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 259) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 260) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 261);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'تاء التأنيث'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_dh'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 259) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 260) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 261);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الثاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام تاء التأنيث في الصاد: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'تاء التأنيث'), 'إدغام تاء التأنيث في الصاد', 'تاء التأنيث عند الصاد: يدغمها أبو عمرو وحمزة والكسائي وخلف وابن عامر، واختُلف عن هشام في «لهدمت صوامع». والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "ta", "letters": "ص"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الصاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الصاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الصاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الصاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الصاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الصاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الصاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('4:90:11', '4:90:12', 'حَصِرَت صُّدُورُهُمۡ'),
  ('22:40:18', '22:40:19', 'لَّهُدِّمَت صَّوَٰمِعُ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'تاء التأنيث', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'تاء التأنيث'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_hs'), '2'::text, '5'::text, NULL::text, ARRAY['22:40:18']::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 259) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 260) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 261);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'تاء التأنيث'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], ARRAY['22:40:18']::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_hs'), '2'::text, '5'::text, NULL::text, ARRAY['22:40:18']::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 259) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 260) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 261);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في الصاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام تاء التأنيث في السين والجيم والزاي: 15 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'تاء التأنيث'), 'إدغام تاء التأنيث في السين والجيم والزاي', 'تاء التأنيث عند السين والجيم والزاي: يدغمها أبو عمرو وحمزة والكسائي وخلف، وهشام بخلف عنه. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "ta", "letters": "سجز"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في السين والجيم والزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في السين والجيم والزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في السين والجيم والزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في السين والجيم والزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في السين والجيم والزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:261:10', '2:261:11', 'أَنۢبَتَت سَّبۡعَ'),
  ('4:56:9', '4:56:10', 'نَضِجَت جُّلُودُهُم'),
  ('7:57:11', '7:57:12', 'أَقَلَّت سَّحَابࣰا'),
  ('8:38:14', '8:38:15', 'مَضَت سُّنَّتُ'),
  ('9:86:2', '9:86:3', 'أُنزِلَت سُّورَةٌ'),
  ('9:124:3', '9:124:4', 'أُنزِلَت سُّورَةࣱ'),
  ('9:127:3', '9:127:4', 'أُنزِلَت سُّورَةࣱ'),
  ('12:19:1', '12:19:2', 'وَجَآءَت سَّيَّارَةࣱ'),
  ('15:13:5', '15:13:6', 'خَلَت سُّنَّةُ'),
  ('17:97:25', '17:97:26', 'خَبَت زِّدۡنَٰهُمۡ'),
  ('22:36:16', '22:36:17', 'وَجَبَت جُّنُوبُهَا'),
  ('47:20:5', '47:20:6', 'نُزِّلَت سُّورَةࣱۖ'),
  ('47:20:8', '47:20:9', 'أُنزِلَت سُّورَةࣱ'),
  ('50:19:1', '50:19:2', 'وَجَآءَت سَّكۡرَةُ'),
  ('78:20:3', '78:20:4', 'فَكَانَت سَّرَابًا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'تاء التأنيث', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'تاء التأنيث'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_dh'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_h'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_rest'), '2'::text, '6'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 259) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 260) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 261);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'تاء التأنيث'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:ta_h'), '2'::text, '5'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 259) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 260) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 261);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام تاء التأنيث في السين والجيم والزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام لام هل وبل في التاء: 14 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'لام هل وبل'), 'إدغام لام هل وبل في التاء', 'لام «هل» و«بل» عند التاء: يدغمها الكسائي وحمزة وهشام (واختُلف عنه في «هل تستوي» بالرعد)، وأبو عمرو في «هل ترى» بالملك والحاقة. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "hal", "letters": "ت"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('5:59:4', '5:59:5', 'هَل تَّنقِمُونَ'),
  ('9:52:2', '9:52:3', 'هَل تَّرَبَّصُونَ'),
  ('10:52:8', '10:52:9', 'هَل تُّجۡزَوۡنَ'),
  ('13:16:25', '13:16:26', 'هَل تَّسۡتَوِي'),
  ('19:65:9', '19:65:10', 'هَل تَّعۡلَمُ'),
  ('19:98:6', '19:98:7', 'هَل تُّحِسُّ'),
  ('21:40:1', '21:40:2', 'بَل تَّأۡتِيهِم'),
  ('27:90:8', '27:90:9', 'هَل تُّجۡزَوۡنَ'),
  ('48:15:24', '48:15:25', 'بَل تَّحۡسُدُونَنَاۚ'),
  ('67:3:15', '67:3:16', 'هَل تَّرَىٰ'),
  ('69:8:1', '69:8:2', 'فَهَل تَّرَىٰ'),
  ('75:20:2', '75:20:3', 'بَل تُّحِبُّونَ'),
  ('82:9:2', '82:9:3', 'بَل تُّكَذِّبُونَ'),
  ('87:16:1', '87:16:2', 'بَل تُّؤۡثِرُونَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'لام هل وبل', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], ARRAY['67:3:15', '69:8:1']::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_r'), '2'::text, '8'::text, NULL::text, ARRAY['13:16:25']::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_h'), '2'::text, '7'::text, NULL::text, NULL::text[], ARRAY['13:16:25']::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_r'), '2'::text, '8'::text, NULL::text, ARRAY['13:16:25']::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, ARRAY['67:3:15', '69:8:1']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في التاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام لام هل وبل في الثاء والسين: 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'لام هل وبل'), 'إدغام لام هل وبل في الثاء والسين', 'لام «هل» و«بل» عند الثاء والسين: يدغمها الكسائي وحمزة وهشام. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "hal", "letters": "ثس"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الثاء والسين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الثاء والسين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الثاء والسين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('12:18:7', '12:18:8', 'بَل سَّوَّلَتۡ'),
  ('12:83:2', '12:83:3', 'بَل سَّوَّلَتۡ'),
  ('83:36:1', '83:36:2', 'هَل ثُّوِّبَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'لام هل وبل', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_h'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الثاء والسين' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام لام هل وبل في الظاء والزاي: 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'لام هل وبل'), 'إدغام لام هل وبل في الظاء والزاي', 'لام «بل» عند الظاء والزاي: يدغمها الكسائي وهشام. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "hal", "letters": "ظز"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الظاء والزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الظاء والزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('13:33:25', '13:33:26', 'بَل زُّيِّنَ'),
  ('18:48:11', '18:48:12', 'بَل زَّعَمۡتُمۡ'),
  ('48:12:1', '48:12:2', 'بَل ظَّنَنتُمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'لام هل وبل', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_h'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الظاء والزاي' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام لام هل وبل في الطاء: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'لام هل وبل'), 'إدغام لام هل وبل في الطاء', 'لام «بل» عند الطاء («بل طبع»): يدغمها الكسائي وهشام، وحمزة من روايتيه بخلف عنه. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "hal", "letters": "ط"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الطاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الطاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الطاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), riwaya('حمزة', 'خلف'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الطاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلاد'), riwaya('حمزة', 'خلاد'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('4:155:14', '4:155:15', 'بَل طَّبَعَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'لام هل وبل', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), riwaya('حمزة', 'خلف'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:tab'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:tab'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_h'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), riwaya('حمزة', 'خلف'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:tab'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:tab'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في الطاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام لام هل وبل في النون والضاد: 13 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'لام هل وبل'), 'إدغام لام هل وبل في النون والضاد', 'لام «هل» و«بل» عند النون والضاد: يدغمها الكسائي. والباقون بالإظهار.', '{"fn": "idgham_saghir", "args": {"word": "hal", "letters": "نض"}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في النون والضاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:170:9', '2:170:10', 'بَل نَّتَّبِعُ'),
  ('11:27:27', '11:27:28', 'بَل نَّظُنُّكُمۡ'),
  ('15:15:5', '15:15:6', 'بَل نَّحۡنُ'),
  ('18:94:10', '18:94:11', 'فَهَل نَّجۡعَلُ'),
  ('18:103:2', '18:103:3', 'هَل نُّنَبِّئُكُم'),
  ('21:18:1', '21:18:2', 'بَل نَّقۡذِفُ'),
  ('26:203:2', '26:203:3', 'هَل نَّحۡنُ'),
  ('31:21:9', '31:21:10', 'بَل نَّتَّبِعُ'),
  ('34:7:4', '34:7:5', 'هَل نَّدُلُّكُمۡ'),
  ('34:17:5', '34:17:6', 'وَهَل نُّجَٰزِيٓ'),
  ('46:28:10', '46:28:11', 'بَل ضَّلُّواْ'),
  ('56:67:1', '56:67:2', 'بَل نَّحۡنُ'),
  ('68:27:1', '68:27:2', 'بَل نَّحۡنُ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'لام هل وبل', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_h'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal_aa'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'لام هل وبل'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '811_nashr_idgham_saghir:hal'), '2'::text, '7'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 262) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 263) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 264);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام لام هل وبل في النون والضاد' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '811_nashr_idgham_saghir:%';
