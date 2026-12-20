-- مولَّد بـ scripts/gen_usul.py من data/usul/812_nashr_huruf_qarubat.json — لا يُحرَّر يدويًا
-- أصول النشر (١٤): حروف قربت مخارجها، على الطيبة والنشر
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '8', 'فَأَدْغَمَ الْبَاءَ فِي الْفَاءِ فِيهَا أَبُو عَمْرٍو وَالْكِسَائِيُّ، وَاخْتُلِفَ عَنْ هِشَامٍ وَخَلَّادٍ', '812_nashr_huruf_qarubat:b_f');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '11', 'أَدْغَمَهُ أَيْضًا أَبُو عَمْرٍو وَالْكِسَائِيُّ وَيَعْقُوبُ، وَاخْتُلِفَ عَنِ ابْنِ كَثِيرٍ وَعَاصِمٍ وَقَالُونَ وَخَلَّادٍ', '812_nashr_huruf_qarubat:irkab');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '12', 'وَقَرَأَ الْبَاقُونَ بِالْإِظْهَارِ وَهُمُ ابْنُ عَامِرٍ وَأَبُو جَعْفَرٍ وَخَلَفٌ وَوَرْشٌ وَخَلَفٌ عَنْ حَمْزَةَ', '812_nashr_huruf_qarubat:irkab_r');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '12', 'فَأَدْغَمَ الرَّاءَ فِي اللَّامِ فِي ذَلِكَ أَبُو عَمْرٍو مِنْ رِوَايَةِ السُّوسِيِّ. وَاخْتُلِفَ عَنْهُ مِنْ رِوَايَةِ الدُّورِيِّ', '812_nashr_huruf_qarubat:ra_lam');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '13', 'فَأَدْغَمَهَا أَبُو الْحَارِثِ عَنِ الْكِسَائِيِّ وَأَظْهَرَهَا الْبَاقُونَ', '812_nashr_huruf_qarubat:yafal');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '13', 'فَأَدْغَمَ الدَّالَ فِي الثَّاءِ أَبُو عَمْرٍو وَابْنُ عَامِرٍ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ. وَأَظْهَرَهَا الْبَاقُونَ', '812_nashr_huruf_qarubat:yurid');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '13', 'فَأَظْهَرَ الثَّاءَ عِنْدَ الذَّالِ نَافِعٌ وَابْنُ كَثِيرٍ وَأَبُو جَعْفَرٍ وَعَاصِمٌ وَهِشَامٌ، عَلَى اخْتِلَافٍ عَنْهُمْ فِيهِ', '812_nashr_huruf_qarubat:yalhath');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '15', '(قُلْتُ): فَقَدْ ثَبَتَ الْخِلَافُ فِي إِدْغَامِهِ وَإِظْهَارِهِ عَمَّنْ ذَكَرْتُ. وَصَحَّ الْأَخْذُ بِهِمَا جَمِيعًا عَنْهُمْ وَإِنْ كَانَ الْأَشْهَرُ عَنْ بَعْضِهِمُ الْإِدْغَامَ، وَعَنْ آخَرِينَ الْإِظْهَارَ', '812_nashr_huruf_qarubat:yalhath_q');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '15', 'فَأَظْهَرَ الذَّالَ عِنْدَ التَّاءِ ابْنُ كَثِيرٍ وَحَفْصٌ، وَاخْتُلِفَ عَنْ رُوَيْسٍ', '812_nashr_huruf_qarubat:akhadh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '16', 'أَبُو الطَّيِّبِ وَابْنُ مِقْسَمٍ كِلَاهُمَا عَنِ التَّمَّارِ عَنْهُ بِالْإِدْغَامِ. وَكَذَا رَوَى الْخَبَّازِيُّ وَالْخُزَاعِيُّ عَنِ النَّخَّاسِ عَنِ التَّمَّارِ عَنْهُ. وَهُوَ الَّذِي قَطَعَ بِهِ الْهُذَلِيُّ فِي كَامِلِهِ وَابْنُ مِهْرَانَ فِي غَايَتِهِ', '812_nashr_huruf_qarubat:ruways');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '16', 'فَأَدْغَمَهَا أَبُو عَمْرٍو وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ. وَاخْتُلِفَ عَنْ هِشَامٍ فَقَطَعَ لَهُ الْمَغَارِبَةُ قَاطِبَةً بِالْإِظْهَارِ وَهُوَ الَّذِي فِي التَّيْسِيرِ وَالتَّبْصِرَةِ، وَالْكَافِي، وَالْهِدَايَةِ، وَالْهَادِي، وَالْعُنْوَانِ، وَالتَّذْكِرَةِ، وَالتَّلْخِيصِ، وَالشَّاطِبِيَّةِ، وَغَيْرِهَا. وَقَطَعَ لَهُ جُمْهُورُ الْمَشَارِقَةِ بِالْإِدْغَامِ. وَهُوَ الَّذِي فِي الْكِفَايَةِ الْكُبْرَى، وَالْمُسْتَنِيرِ، وَالْكَامِلِ، وَغَايَةِ أَبِي الْعَلَاءِ، وَغَيْرِهَا. وَرَوَاهُ صَاحِبُ التَّجْرِيدِ عَنْهُ مِنْ طَرِيقِ الدَّاجُونِيِّ. وَكَذَا ذَكَرَهُ لَهُ صَاحِبُ الْمِصْبَاحِ. وَرَوَاهُ صَاحِبُ الْمُبْهِجِ مِنْ طَرِيقِ الْحُلْوَانِيِّ. وَالْوَجْهَانِ عَنْهُ صَحِيحَانِ', '812_nashr_huruf_qarubat:nabadh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '16', 'فَأَدْغَمَهَا أَبُو عَمْرٍو وَحَمْزَةُ وَالْكِسَائِيُّ وَأَبُو جَعْفَرٍ وَخَلَفٌ، وَاخْتُلِفَ عَنْ هِشَامٍ فَقَطَعَ لَهُ بِالْإِدْغَامِ جُمْهُورُ الْعِرَاقِيِّينَ كَابْنِ سَوَّارٍ وَأَبِي الْعِزِّ، وَالْحَافِظِ أَبِي الْعَلَاءِ وَالْهُذَلِيِّ، وَقَطَعَ لَهُ بِالْإِظْهَارِ صَاحِبُ التَّيْسِيرِ، وَالشَّاطِبِيَّةِ، وَالتَّجْرِيدِ، وَالْمَغَارِبَةُ قَاطِبَةً وَصَاحِبُ الْمُبْهِجِ مِنْ طَرِيقَيِ الْحُلْوَانِيِّ وَالدَّاجُونِيِّ، وَبِهِ قَرَأَ الدَّانِيُّ مِنْ طَرِيقِ الْحُلْوَانِيِّ وَكِلَاهُمَا صَحِيحٌ', '812_nashr_huruf_qarubat:udht');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '16', 'فَأَدْغَمَهُ أَبُو عَمْرٍو وَابْنُ عَامِرٍ وَحَمْزَةُ وَالْكِسَائِيُّ وَأَبُو جَعْفَرٍ ; وَأَظْهَرَهُ الْبَاقُونَ', '812_nashr_huruf_qarubat:labith');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '17', 'فَأَدْغَمَهَا أَبُو عَمْرٍو وَحَمْزَةُ وَالْكِسَائِيُّ وَهِشَامٌ، وَاخْتُلِفَ عَنِ ابْنِ ذَكْوَانَ فَرَوَاهُمَا عَنْهُ الصُّورِيُّ بِالْإِدْغَامِ، وَرَوَاهُمَا الْأَخْفَشُ بِالْإِظْهَارِ ;، وَبِذَلِكَ قَرَأَ الْبَاقُونَ', '812_nashr_huruf_qarubat:awrath');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '17', 'فَأَدْغَمَهَا أَبُو عَمْرٍو وَابْنُ عَامِرٍ وَحَمْزَةُ وَالْكِسَائِيُّ وَخَلَفٌ. وَقَرَأَ الْبَاقُونَ بِالْإِظْهَارِ', '812_nashr_huruf_qarubat:sad');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '17', 'فَأَدْغَمَهَا الْكِسَائِيُّ وَيَعْقُوبُ وَخَلَفٌ وَهِشَامٌ، وَاخْتُلِفَ عَنْ نَافِعٍ وَعَاصِمٍ وَالْبَزِّيِّ وَابْنِ ذَكْوَانَ', '812_nashr_huruf_qarubat:yasin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '18', 'وَأَمَّا الْبَزِّيُّ فَرَوَى عَنْهُ الْإِظْهَارَ أَبُو رَبِيعَةَ، وَرَوَى عَنْهُ الْإِدْغَامَ ابْنُ الْحُبَابِ', '812_nashr_huruf_qarubat:bazzi');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '18', 'وَأَمَّا ابْنُ ذَكْوَانَ فَرَوَى عَنْهُ الْإِدْغَامَ الْأَخْفَشُ. وَرَوَى عَنْهُ الْإِظْهَارَ الصُّورِيُّ', '812_nashr_huruf_qarubat:dhakwan');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '18', 'وَكِلَاهُمَا صَحِيحٌ عَنْ أَبِي بَكْرٍ مِنَ الطَّرِيقَيْنِ، وَرَوَى عَنْهُ الْإِدْغَامَ مِنْ رِوَايَةِ حَفْصٍ عَمْرُو بْنُ الصَّبَّاحِ مِنْ طَرِيقِ زَرْعَانَ، وَقَطَعَ بِهِ فِي التَّجْرِيدِ مِنْ طَرِيقِ عَمْرٍو، وَرَوَى عَنْهُ الْإِظْهَارَ مِنْ طَرِيقِ الْفِيلِ. وَالْوَجْهَانِ صَحِيحَانِ مِنْ طَرِيقِ عَمْرٍو عَنْهُ', '812_nashr_huruf_qarubat:asim');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '18', 'وَقَرَأَ الْبَاقُونَ بِالْإِظْهَارِ وَجْهًا وَاحِدًا وَهُمْ أَبُو عَمْرٍو، وَحَمْزَةُ، وَأَبُو جَعْفَرٍ وَقُنْبُلٌ', '812_nashr_huruf_qarubat:yasin_r');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '18', 'إِلَّا أَنَّهُ لَمْ يَخْتَلِفْ فِيهِ عَنْ قَالُونَ أَنَّهُ بِالْإِظْهَارِ. وَاخْتُلِفَ عَنْ وَرْشٍ وَحْدَهُ، وَعَنْ عَاصِمٍ وَالْبَزِّيِّ وَابْنِ ذَكْوَانَ', '812_nashr_huruf_qarubat:nun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'النشر'), '2', '19', 'فَأَظْهَرَ النُّونَ عِنْدَهَا حَمْزَةُ وَأَبُو جَعْفَرٍ. وَالْبَاقُونَ بِالْإِدْغَامِ', '812_nashr_huruf_qarubat:tasim');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 265, 'إِدْغَامُ بَاءِ الْجَزْمِ فِى الْفَا لِيْ قَلاَ', 'خُلْفُهُمَا رُمْ حُزْ يُعَذِّبْ مَنْ حَلاَ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 266, 'رَوَى وَخُلْفٌ فِى دَوًا بِنْ وَلِرَا', 'فِى اللاَّمِ طِبْ خُلفٌ يَدٍ يَفْعَلْ سَرَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 267, 'نَخْسِفْ بِهِمْ رُبًا وَفِى ارْكَبْ رُضْ حِمَا', 'وَالخُلْفُ دِنْ بِي نَلْ قُوًى عُذْتُ لُمَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 268, 'خُلْفٌ شَفَا حُزْ ثِقْ وَصَادَ ذِكْرُ مَعْ', 'يُرِدْ شَفَا كَمْ حُطْ نَبَذْتُ حُزْ لُمَعْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 269, 'خُلْفٌ شَفَا أُورِثْتُمُو رِضىً لَجَا', 'حُزْ مِثْلَ خُلْفٍ وَلَبِثْتُ كَيْفَ جَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 270, 'حُطْ كَمْ ثَنَا رِضىً وَيَس رَوَى', 'ظَعْنٌ لِوًى وَالْخُلْفُ مِزْ نَلْ إِذْ هوَى', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 271, 'كَنُونَ لاَ قَالُونَ يَلْهَثْ أَظْهِرِ', 'حِرْمٍ لَهُمْ نَالَ خَلاَفُهُم وُرِيْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 272, 'وَفى أَخَذْتُ وَاتَّخَذْتُ عَنْ دَرَى', 'وَالْخُلْفُ غِثْ طَس مِيْمٍ فِدْ ثَرَى', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- إدغام الباء المجزومة في الفاء: 5 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الباء المجزومة في الفاء', 'الباء المجزومة عند الفاء (خمسة مواضع): يدغمها أبو عمرو والكسائي، واختُلف عن هشام وخلاد. والباقون بالإظهار.', '{"fn": "fixed", "args": {"occ": [["4:74:17", "4:74:18", "يَغۡلِب فَّسَوۡفَ"], ["13:5:2", "13:5:3", "تَعۡجَب فَّعَجَبࣱ"], ["17:63:2", "17:63:3", "ٱذۡهَب فَّمَن"], ["20:97:2", "20:97:3", "فَٱذۡهَب فَّإِنَّ"], ["49:11:36", "49:11:37", "يَتُب فَّأُوْلَٰٓئِكَ"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلاد'), riwaya('حمزة', 'خلاد'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('4:74:17', '4:74:18', 'يَغۡلِب فَّسَوۡفَ'),
  ('13:5:2', '13:5:3', 'تَعۡجَب فَّعَجَبࣱ'),
  ('17:63:2', '17:63:3', 'ٱذۡهَب فَّمَن'),
  ('20:97:2', '20:97:3', 'فَٱذۡهَب فَّإِنَّ'),
  ('49:11:36', '49:11:37', 'يَتُب فَّأُوْلَٰٓئِكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 265);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:b_f'), '2'::text, '8'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 265);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام لام يفعل المجزوم في ذال ذلك: 6 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام لام يفعل المجزوم في ذال ذلك', '«يفعل ذلك»: يدغم اللام في الذال أبو الحارث عن الكسائي. والباقون بالإظهار.', '{"fn": "fixed", "args": {"occ": [["2:231:16", "2:231:17", "يَفۡعَل ذَّٰلِكَ"], ["3:28:10", "3:28:11", "يَفۡعَل ذَّٰلِكَ"], ["4:30:2", "4:30:3", "يَفۡعَل ذَّٰلِكَ"], ["4:114:18", "4:114:19", "يَفۡعَل ذَّٰلِكَ"], ["25:68:19", "25:68:20", "يَفۡعَل ذَّٰلِكَ"], ["63:9:13", "63:9:14", "يَفۡعَل ذَّٰلِكَ"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام يفعل المجزوم في ذال ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:231:16', '2:231:17', 'يَفۡعَل ذَّٰلِكَ'),
  ('3:28:10', '3:28:11', 'يَفۡعَل ذَّٰلِكَ'),
  ('4:30:2', '4:30:3', 'يَفۡعَل ذَّٰلِكَ'),
  ('4:114:18', '4:114:19', 'يَفۡعَل ذَّٰلِكَ'),
  ('25:68:19', '25:68:20', 'يَفۡعَل ذَّٰلِكَ'),
  ('63:9:13', '63:9:14', 'يَفۡعَل ذَّٰلِكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 266);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yafal'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 266);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام لام يفعل المجزوم في ذال ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام الذال في التاء في عذت ونبذتها: 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الذال في التاء في عذت ونبذتها', '«عذت» (غافر والدخان): يدغمها أبو عمرو وحمزة والكسائي وأبو جعفر وخلف، و«فنبذتها»: يدغمها أبو عمرو وحمزة والكسائي وخلف؛ واختُلف عن هشام فيهما. والباقون بالإظهار.', '{"fn": "fixed", "args": {"occ": [["40:27:4", "40:27:4", "عُذتُّ"], ["44:20:2", "44:20:2", "عُذتُّ"], ["20:96:12", "20:96:12", "فَنَبَذتُّهَا"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nabadh'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('40:27:4', '40:27:4', 'عُذتُّ'),
  ('44:20:2', '44:20:2', 'عُذتُّ'),
  ('20:96:12', '20:96:12', 'فَنَبَذتُّهَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nabadh'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nabadh'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nabadh'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nabadh'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nabadh'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nabadh'), '2'::text, '16'::text, NULL::text, ARRAY['20:96:12']::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:udht'), '2'::text, '16'::text, NULL::text, ARRAY['40:27:4', '44:20:2']::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nabadh'), '2'::text, '16'::text, NULL::text, ARRAY['20:96:12']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 267) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 268);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:udht'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:udht'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:udht'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:udht'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:udht'), '2'::text, '16'::text, NULL::text, ARRAY['40:27:4', '44:20:2']::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:udht'), '2'::text, '16'::text, NULL::text, ARRAY['40:27:4', '44:20:2']::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nabadh'), '2'::text, '16'::text, NULL::text, ARRAY['20:96:12']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 267) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 268);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام الثاء في التاء في أورثتموها: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الثاء في التاء في أورثتموها', '«أورثتموها» (الأعراف والزخرف): يدغمها أبو عمرو وحمزة والكسائي وهشام، وابن ذكوان بخلف عنه. والباقون بالإظهار.', '{"fn": "fixed", "args": {"occ": [["7:43:33", "7:43:33", "أُورِثتُّمُوهَا"], ["43:72:4", "43:72:4", "أُورِثتُّمُوهَا"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('7:43:33', '7:43:33', 'أُورِثتُّمُوهَا'),
  ('43:72:4', '43:72:4', 'أُورِثتُّمُوهَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 269);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:awrath'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 269);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام الراء الساكنة في اللام: 52 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الراء الساكنة في اللام', 'الراء الساكنة عند اللام: يدغمها السوسي، والدوري عن أبي عمرو بخلف عنه. والباقون بالإظهار.', '{"fn": "fixed", "args": {"occ": [["2:58:16", "2:58:17", "نَّغۡفِر لَّكُمۡ"], ["2:286:41", "2:286:42", "وَٱغۡفِر لَّنَا"], ["3:16:6", "3:16:7", "فَٱغۡفِر لَّنَا"], ["3:31:9", "3:31:10", "وَيَغۡفِر لَّكُمۡ"], ["3:147:8", "3:147:9", "ٱغۡفِر لَّنَا"], ["3:159:17", "3:159:18", "وَٱسۡتَغۡفِر لَّهُمۡ"], ["3:193:12", "3:193:13", "فَٱغۡفِر لَّنَا"], ["5:118:6", "5:118:7", "تَغۡفِر لَّهُمۡ"], ["7:23:7", "7:23:8", "تَغۡفِر لَّنَا"], ["7:149:14", "7:149:15", "وَيَغۡفِر لَّنَا"], ["7:151:3", "7:151:4", "ٱغۡفِر لِّي"], ["7:155:36", "7:155:37", "فَٱغۡفِر لَّنَا"], ["7:161:16", "7:161:17", "نَّغۡفِر لَّكُمۡ"], ["8:29:13", "8:29:14", "وَيَغۡفِر لَّكُمۡۗ"], ["8:38:6", "8:38:7", "يُغۡفَر لَّهُم"], ["8:70:20", "8:70:21", "وَيَغۡفِر لَّكُمۡۚ"], ["9:80:1", "9:80:2", "ٱسۡتَغۡفِر لَّهُمۡ"], ["9:80:5", "9:80:6", "تَسۡتَغۡفِر لَّهُمۡ"], ["9:80:8", "9:80:9", "تَسۡتَغۡفِر لَّهُمۡ"], ["11:47:14", "11:47:15", "تَغۡفِر لِّي"], ["12:97:3", "12:97:4", "ٱسۡتَغۡفِر لَّنَا"], ["14:41:2", "14:41:3", "ٱغۡفِر لِّي"], ["18:16:10", "18:16:11", "يَنشُر لَّكُمۡ"], ["19:65:7", "19:65:8", "وَٱصۡطَبِر لِّعِبَٰدَتِهِۦۚ"], ["20:26:1", "20:26:2", "وَيَسِّر لِّيٓ"], ["23:109:9", "23:109:10", "فَٱغۡفِر لَّنَا"], ["24:62:33", "24:62:34", "وَٱسۡتَغۡفِر لَّهُمُ"], ["26:86:1", "26:86:2", "وَٱغۡفِر لِّأَبِيٓ"], ["28:16:6", "28:16:7", "فَٱغۡفِر لِّي"], ["31:12:6", "31:12:7", "ٱشۡكُر لِّلَّهِۚ"], ["31:14:13", "31:14:14", "ٱشۡكُر لِّي"], ["33:71:4", "33:71:5", "وَيَغۡفِر لَّكُمۡ"], ["38:35:3", "38:35:4", "ٱغۡفِر لِّي"], ["40:7:20", "40:7:21", "فَٱغۡفِر لِّلَّذِينَ"], ["40:55:6", "40:55:7", "وَٱسۡتَغۡفِر لِّذَنۢبِكَ"], ["46:31:7", "46:31:8", "يَغۡفِر لَّكُم"], ["47:19:7", "47:19:8", "وَٱسۡتَغۡفِر لِّذَنۢبِكَ"], ["48:11:9", "48:11:10", "فَٱسۡتَغۡفِر لَّنَاۚ"], ["52:48:1", "52:48:2", "وَٱصۡبِر لِّحُكۡمِ"], ["57:28:17", "57:28:18", "وَيَغۡفِر لَّكُمۡۚ"], ["59:10:7", "59:10:8", "ٱغۡفِر لَّنَا"], ["60:5:7", "60:5:8", "وَٱغۡفِر لَّنَا"], ["60:12:32", "60:12:33", "وَٱسۡتَغۡفِر لَّهُنَّ"], ["61:12:1", "61:12:2", "يَغۡفِر لَّكُمۡ"], ["63:5:5", "63:5:6", "يَسۡتَغۡفِر لَّكُمۡ"], ["63:6:7", "63:6:8", "تَسۡتَغۡفِر لَّهُمۡ"], ["64:17:8", "64:17:9", "وَيَغۡفِر لَّكُمۡۚ"], ["66:8:39", "66:8:40", "وَٱغۡفِر لَّنَآۖ"], ["68:48:1", "68:48:2", "فَٱصۡبِر لِّحُكۡمِ"], ["71:4:1", "71:4:2", "يَغۡفِر لَّكُم"], ["71:28:2", "71:28:3", "ٱغۡفِر لِّي"], ["76:24:1", "76:24:2", "فَٱصۡبِر لِّحُكۡمِ"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الراء الساكنة في اللام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('السوسي'), riwaya('أبو عمرو', 'السوسي'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الراء الساكنة في اللام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الدوري'), riwaya('أبو عمرو', 'الدوري'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:58:16', '2:58:17', 'نَّغۡفِر لَّكُمۡ'),
  ('2:286:41', '2:286:42', 'وَٱغۡفِر لَّنَا'),
  ('3:16:6', '3:16:7', 'فَٱغۡفِر لَّنَا'),
  ('3:31:9', '3:31:10', 'وَيَغۡفِر لَّكُمۡ'),
  ('3:147:8', '3:147:9', 'ٱغۡفِر لَّنَا'),
  ('3:159:17', '3:159:18', 'وَٱسۡتَغۡفِر لَّهُمۡ'),
  ('3:193:12', '3:193:13', 'فَٱغۡفِر لَّنَا'),
  ('5:118:6', '5:118:7', 'تَغۡفِر لَّهُمۡ'),
  ('7:23:7', '7:23:8', 'تَغۡفِر لَّنَا'),
  ('7:149:14', '7:149:15', 'وَيَغۡفِر لَّنَا'),
  ('7:151:3', '7:151:4', 'ٱغۡفِر لِّي'),
  ('7:155:36', '7:155:37', 'فَٱغۡفِر لَّنَا'),
  ('7:161:16', '7:161:17', 'نَّغۡفِر لَّكُمۡ'),
  ('8:29:13', '8:29:14', 'وَيَغۡفِر لَّكُمۡۗ'),
  ('8:38:6', '8:38:7', 'يُغۡفَر لَّهُم'),
  ('8:70:20', '8:70:21', 'وَيَغۡفِر لَّكُمۡۚ'),
  ('9:80:1', '9:80:2', 'ٱسۡتَغۡفِر لَّهُمۡ'),
  ('9:80:5', '9:80:6', 'تَسۡتَغۡفِر لَّهُمۡ'),
  ('9:80:8', '9:80:9', 'تَسۡتَغۡفِر لَّهُمۡ'),
  ('11:47:14', '11:47:15', 'تَغۡفِر لِّي'),
  ('12:97:3', '12:97:4', 'ٱسۡتَغۡفِر لَّنَا'),
  ('14:41:2', '14:41:3', 'ٱغۡفِر لِّي'),
  ('18:16:10', '18:16:11', 'يَنشُر لَّكُمۡ'),
  ('19:65:7', '19:65:8', 'وَٱصۡطَبِر لِّعِبَٰدَتِهِۦۚ'),
  ('20:26:1', '20:26:2', 'وَيَسِّر لِّيٓ'),
  ('23:109:9', '23:109:10', 'فَٱغۡفِر لَّنَا'),
  ('24:62:33', '24:62:34', 'وَٱسۡتَغۡفِر لَّهُمُ'),
  ('26:86:1', '26:86:2', 'وَٱغۡفِر لِّأَبِيٓ'),
  ('28:16:6', '28:16:7', 'فَٱغۡفِر لِّي'),
  ('31:12:6', '31:12:7', 'ٱشۡكُر لِّلَّهِۚ'),
  ('31:14:13', '31:14:14', 'ٱشۡكُر لِّي'),
  ('33:71:4', '33:71:5', 'وَيَغۡفِر لَّكُمۡ'),
  ('38:35:3', '38:35:4', 'ٱغۡفِر لِّي'),
  ('40:7:20', '40:7:21', 'فَٱغۡفِر لِّلَّذِينَ'),
  ('40:55:6', '40:55:7', 'وَٱسۡتَغۡفِر لِّذَنۢبِكَ'),
  ('46:31:7', '46:31:8', 'يَغۡفِر لَّكُم'),
  ('47:19:7', '47:19:8', 'وَٱسۡتَغۡفِر لِّذَنۢبِكَ'),
  ('48:11:9', '48:11:10', 'فَٱسۡتَغۡفِر لَّنَاۚ'),
  ('52:48:1', '52:48:2', 'وَٱصۡبِر لِّحُكۡمِ'),
  ('57:28:17', '57:28:18', 'وَيَغۡفِر لَّكُمۡۚ'),
  ('59:10:7', '59:10:8', 'ٱغۡفِر لَّنَا'),
  ('60:5:7', '60:5:8', 'وَٱغۡفِر لَّنَا'),
  ('60:12:32', '60:12:33', 'وَٱسۡتَغۡفِر لَّهُنَّ'),
  ('61:12:1', '61:12:2', 'يَغۡفِر لَّكُمۡ'),
  ('63:5:5', '63:5:6', 'يَسۡتَغۡفِر لَّكُمۡ'),
  ('63:6:7', '63:6:8', 'تَسۡتَغۡفِر لَّهُمۡ'),
  ('64:17:8', '64:17:9', 'وَيَغۡفِر لَّكُمۡۚ'),
  ('66:8:39', '66:8:40', 'وَٱغۡفِر لَّنَآۖ'),
  ('68:48:1', '68:48:2', 'فَٱصۡبِر لِّحُكۡمِ'),
  ('71:4:1', '71:4:2', 'يَغۡفِر لَّكُم'),
  ('71:28:2', '71:28:3', 'ٱغۡفِر لِّي'),
  ('76:24:1', '76:24:2', 'فَٱصۡبِر لِّحُكۡمِ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الدوري'), riwaya('أبو عمرو', 'الدوري'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 266);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('السوسي'), riwaya('أبو عمرو', 'السوسي'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الدوري'), riwaya('أبو عمرو', 'الدوري'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ra_lam'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 266);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الراء الساكنة في اللام' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام النون في الواو في يس والقرآن ون والقلم: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام النون في الواو في يس والقرآن ون والقلم', '«يس والقرآن» و«ن والقلم»: يدغم النون في الواو الكسائي ويعقوب وخلف وهشام، واختُلف عن ورش والبزي وابن ذكوان وشعبة وحفص فيهما، وعن قالون في «يس» (وأظهرها في «ن»). والباقون بالإظهار.', '{"fn": "fixed", "args": {"occ": [["36:1:1", "36:2:1", "يسٓ وَّٱلۡقُرۡءَانِ"], ["68:1:1", "68:1:2", "نٓ وَّٱلۡقَلَمِ"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('البزي'), riwaya('ابن كثير', 'البزي'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('شعبة'), riwaya('عاصم', 'شعبة'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حفص'), riwaya('عاصم', 'حفص'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('36:1:1', '36:2:1', 'يسٓ وَّٱلۡقُرۡءَانِ'),
  ('68:1:1', '68:1:2', 'نٓ وَّٱلۡقَلَمِ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin'), '2'::text, '17'::text, NULL::text, ARRAY['36:1:1']::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:nun'), '2'::text, '18'::text, NULL::text, ARRAY['68:1:1']::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:bazzi'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin_r'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin_r'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin_r'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin_r'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:dhakwan'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:asim'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:asim'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 270) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 271);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin'), '2'::text, '17'::text, NULL::text, ARRAY['36:1:1']::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:bazzi'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:dhakwan'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:asim'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:asim'), '2'::text, '18'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yasin'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 270) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 271);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب: 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب', '«كهيعص ذكر» و«يرد ثواب»: يدغم الدال أبو عمرو وابن عامر وحمزة والكسائي وخلف. والباقون بالإظهار.', '{"fn": "fixed", "args": {"occ": [["19:1:1", "19:2:1", "كٓهيعٓصٓ ذِّكۡرُ"], ["3:145:12", "3:145:13", "يُرِد ثَّوَابَ"], ["3:145:18", "3:145:19", "يُرِد ثَّوَابَ"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yurid'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('19:1:1', '19:2:1', 'كٓهيعٓصٓ ذِّكۡرُ'),
  ('3:145:12', '3:145:13', 'يُرِد ثَّوَابَ'),
  ('3:145:18', '3:145:19', 'يُرِد ثَّوَابَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yurid'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yurid'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yurid'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yurid'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yurid'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 268);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:sad'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:sad'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:sad'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:sad'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:sad'), '2'::text, '17'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 268);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام الثاء في التاء في لبثت ولبثتم: 14 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الثاء في التاء في لبثت ولبثتم', '«لبثت» و«لبثتم»: يدغم الثاء في التاء أبو عمرو وابن عامر وحمزة والكسائي وأبو جعفر. والباقون بالإظهار.', '{"fn": "fixed", "args": {"occ": [["2:259:25", "2:259:25", "لَبِثتَّۖ"], ["2:259:27", "2:259:27", "لَبِثتُّ"], ["2:259:34", "2:259:34", "لَّبِثتَّ"], ["10:16:12", "10:16:12", "لَبِثتُّ"], ["17:52:7", "17:52:7", "لَّبِثتُّمۡ"], ["18:19:9", "18:19:9", "لَبِثتُّمۡۖ"], ["18:19:20", "18:19:20", "لَبِثتُّمۡ"], ["20:40:25", "20:40:25", "فَلَبِثتَّ"], ["20:103:4", "20:103:4", "لَّبِثتُّمۡ"], ["20:104:10", "20:104:10", "لَّبِثتُّمۡ"], ["23:112:3", "23:112:3", "لَبِثتُّمۡ"], ["23:114:3", "23:114:3", "لَّبِثتُّمۡ"], ["26:18:6", "26:18:6", "وَلَبِثتَّ"], ["30:56:7", "30:56:7", "لَبِثتُّمۡ"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:259:25', '2:259:25', 'لَبِثتَّۖ'),
  ('2:259:27', '2:259:27', 'لَبِثتُّ'),
  ('2:259:34', '2:259:34', 'لَّبِثتَّ'),
  ('10:16:12', '10:16:12', 'لَبِثتُّ'),
  ('17:52:7', '17:52:7', 'لَّبِثتُّمۡ'),
  ('18:19:9', '18:19:9', 'لَبِثتُّمۡۖ'),
  ('18:19:20', '18:19:20', 'لَبِثتُّمۡ'),
  ('20:40:25', '20:40:25', 'فَلَبِثتَّ'),
  ('20:103:4', '20:103:4', 'لَّبِثتُّمۡ'),
  ('20:104:10', '20:104:10', 'لَّبِثتُّمۡ'),
  ('23:112:3', '23:112:3', 'لَبِثتُّمۡ'),
  ('23:114:3', '23:114:3', 'لَّبِثتُّمۡ'),
  ('26:18:6', '26:18:6', 'وَلَبِثتَّ'),
  ('30:56:7', '30:56:7', 'لَبِثتُّمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 269) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 270);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:labith'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 269) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 270);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام نون سين في ميم طسم: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام نون سين في ميم طسم', '«طسم» (الشعراء والقصص): يظهر النون عند الميم حمزة وأبو جعفر. والباقون بالإدغام.', '{"fn": "fixed", "args": {"occ": [["26:1:1", "26:1:1", "طَا سِينۡ مِيمۡ"], ["28:1:1", "28:1:1", "طَا سِينۡ مِيمۡ"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام نون سين في ميم طسم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام نون سين في ميم طسم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('26:1:1', '26:1:1', 'طَا سِينۡ مِيمۡ'),
  ('28:1:1', '28:1:1', 'طَا سِينۡ مِيمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 272);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:tasim'), '2'::text, '19'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 272);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام نون سين في ميم طسم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام الذال في التاء في أخذتم واتخذتم: 17 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الذال في التاء في أخذتم واتخذتم', '«أخذتم» و«اتخذتم» وبابهما: يظهر الذال ابن كثير وحفص، ورويس بخلف عنه. والباقون بالإدغام.', '{"fn": "fixed", "args": {"occ": [["2:51:7", "2:51:7", "ٱتَّخَذتُّمُ"], ["2:80:9", "2:80:9", "أَتَّخَذتُّمۡ"], ["2:92:6", "2:92:6", "ٱتَّخَذتُّمُ"], ["3:81:22", "3:81:22", "وَأَخَذتُّمۡ"], ["8:68:8", "8:68:8", "أَخَذتُّمۡ"], ["11:92:8", "11:92:8", "وَٱتَّخَذتُّمُوهُ"], ["13:16:9", "13:16:9", "أَفَٱتَّخَذتُّم"], ["13:32:10", "13:32:10", "أَخَذتُّهُمۡۖ"], ["22:44:8", "22:44:8", "أَخَذتُّهُمۡۖ"], ["22:48:9", "22:48:9", "أَخَذتُّهَا"], ["23:110:1", "23:110:1", "فَٱتَّخَذتُّمُوهُمۡ"], ["25:27:8", "25:27:8", "ٱتَّخَذتُّ"], ["26:29:3", "26:29:3", "ٱتَّخَذتَّ"], ["29:25:3", "29:25:3", "ٱتَّخَذتُّم"], ["35:26:2", "35:26:2", "أَخَذتُّ"], ["40:5:18", "40:5:18", "فَأَخَذتُّهُمۡۖ"], ["45:35:3", "45:35:3", "ٱتَّخَذتُّمۡ"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('نافع'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('روح'), riwaya('يعقوب', 'روح'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('رويس'), riwaya('يعقوب', 'رويس'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:51:7', '2:51:7', 'ٱتَّخَذتُّمُ'),
  ('2:80:9', '2:80:9', 'أَتَّخَذتُّمۡ'),
  ('2:92:6', '2:92:6', 'ٱتَّخَذتُّمُ'),
  ('3:81:22', '3:81:22', 'وَأَخَذتُّمۡ'),
  ('8:68:8', '8:68:8', 'أَخَذتُّمۡ'),
  ('11:92:8', '11:92:8', 'وَٱتَّخَذتُّمُوهُ'),
  ('13:16:9', '13:16:9', 'أَفَٱتَّخَذتُّم'),
  ('13:32:10', '13:32:10', 'أَخَذتُّهُمۡۖ'),
  ('22:44:8', '22:44:8', 'أَخَذتُّهُمۡۖ'),
  ('22:48:9', '22:48:9', 'أَخَذتُّهَا'),
  ('23:110:1', '23:110:1', 'فَٱتَّخَذتُّمُوهُمۡ'),
  ('25:27:8', '25:27:8', 'ٱتَّخَذتُّ'),
  ('26:29:3', '26:29:3', 'ٱتَّخَذتَّ'),
  ('29:25:3', '29:25:3', 'ٱتَّخَذتُّم'),
  ('35:26:2', '35:26:2', 'أَخَذتُّ'),
  ('40:5:18', '40:5:18', 'فَأَخَذتُّهُمۡۖ'),
  ('45:35:3', '45:35:3', 'ٱتَّخَذتُّمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 272);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:akhadh'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:ruways'), '2'::text, '16'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 272);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام الباء في الميم في اركب معنا: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الباء في الميم في اركب معنا', '«اركب معنا» (هود): يدغمه أبو عمرو والكسائي ويعقوب، واختُلف عن ابن كثير وعاصم وقالون وخلاد. والباقون بالإظهار.', '{"fn": "fixed", "args": {"occ": [["11:42:14", "11:42:15", "ٱرۡكَبۡ مَعَنَا"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلف'), riwaya('حمزة', 'خلف'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('البزي'), riwaya('ابن كثير', 'البزي'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('شعبة'), riwaya('عاصم', 'شعبة'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حفص'), riwaya('عاصم', 'حفص'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('خلاد'), riwaya('حمزة', 'خلاد'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('11:42:14', '11:42:15', 'ٱرۡكَبۡ مَعَنَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 267);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab_r'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab_r'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab_r'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab_r'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab_r'), '2'::text, '12'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:irkab'), '2'::text, '11'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 267);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

-- إدغام الثاء في الذال في يلهث ذلك: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الثاء في الذال في يلهث ذلك', '«يلهث ذلك» (الأعراف): يظهر الثاء بخلف عنهم نافع وابن كثير وأبو جعفر وعاصم وهشام. والباقون بالإدغام.', '{"fn": "fixed", "args": {"occ": [["7:176:20", "7:176:21", "يَلۡهَثۡ ذَٰلِكَ"]]}, "marja": "tayyiba"}', (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('البزي'), riwaya('ابن كثير', 'البزي'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('أبو جعفر'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('شعبة'), riwaya('عاصم', 'شعبة'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('حفص'), riwaya('عاصم', 'حفص'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('7:176:20', '7:176:21', 'يَلۡهَثۡ ذَٰلِكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'tayyiba');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath_q'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath_q'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath_q'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath_q'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath_q'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath_q'), '2'::text, '15'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 271);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'النشر'), (SELECT id FROM source_texts WHERE notes = '812_nashr_huruf_qarubat:yalhath'), '2'::text, '13'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 271);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'tayyiba'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '812_nashr_huruf_qarubat:%';
