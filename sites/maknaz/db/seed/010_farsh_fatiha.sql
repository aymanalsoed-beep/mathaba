-- الفرش المتواتر، الدفعة الأولى: سورة أم القرآن
-- من «النشر» ج1/ص271-272 بعبارته، وشاهده من «طيبة النشر» (البيتان 112-113، ص38).
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

-- عبارة المصدر بحروفها
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES
 ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '271', 'اخْتَلَفُوا فِي (مَالِكِ يَوْمِ الدِّينِ) فَقَرَأَ عَاصِمٌ، وَالْكِسَائِيُّ، وَيَعْقُوبُ، وَخَلَفٌ بِالْأَلِفِ مَدًّا، وَقَرَأَ الْبَاقُونَ بِغَيْرِ أَلْفٍ قَصْرًا.', 'fatiha:malik'),
 ((SELECT id FROM sources WHERE short_title = 'النشر'), '1', '271-272', 'وَاخْتَلَفُوا فِي: الصِّرَاطِ، وَصِرَاطٍ. فَرَوَاهُ رُوَيْسٌ حَيْثُ وَقَعَ وَكَيْفَ أَتَى بِالسِّينِ، وَاخْتُلِفَ، عَنْ قُنْبُلٍ، فَرَوَاهُ عَنْهُ بِالسِّينِ كَذَلِكَ ابْنُ مُجَاهِدٍ وَهِيَ رِوَايَةُ أَحْمَدَ بْنِ ثَوْبَانَ، عَنْ قُنْبُلٍ، وَرِوَايَةُ الْحُلْوَانِيِّ عَنِ الْقَوَّاسِ، وَرَوَاهُ عَنْهُ ابْنُ شَنَبُوذَ بِالصَّادِ؛ وَكَذَلِكَ سَائِرُ الرُّوَاةِ، عَنْ قُنْبُلٍ، وَبِذَلِكَ قَرَأَ الْبَاقُونَ إِلَّا حَمْزَةَ فَرَوَى عَنْهُ خَلَفٌ بِإِشْمَامِ الصَّادِ الزَّايَ فِي جَمِيعِ الْقُرْآنِ، وَاخْتُلِفَ عَنْ خَلَّادٍ فِي إِشْمَامِ الْأَوَّلِ فَقَطْ، أَوْ حَرْفَيِ الْفَاتِحَةِ خَاصَّةً، أَوِ الْمَعْرُوفِ بِاللَّامِ فِي جَمِيعِ الْقُرْآنِ، أَوْ لَا إِشْمَامَ فِي شَيْءٍ', 'fatiha:sirat');

-- أبيات الطيبة
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, bab_id, rumuz) VALUES
 ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 112,
  'مَالِكِ نَلْ ظِلاًّ رَوَى السِّرَاطَ مَعْ', 'سِرَاطَ زِنْ خُلْفًا غَلاَ كَيْفَ وَقَعْ',
  (SELECT id FROM abwab WHERE name = 'سورة أم القرآن'),
  '[{"ramz":"ن","persons":["عاصم"]},{"ramz":"ظ","persons":["يعقوب"]},{"ramz":"روى","persons":["الكسائي","خلف"]},{"ramz":"ز","persons":["قنبل"],"khulf":true},{"ramz":"غ","persons":["رويس"]}]'),
 ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 113,
  'وَالصَّادُ كَالزَّايِ ضَفَا اْلأَوَّلُ قِفْ', 'وَفِيهِ وَالثَّانِيْ وَذِيْ اللاَّمِ اخْتُلِفْ',
  (SELECT id FROM abwab WHERE name = 'سورة أم القرآن'),
  '[{"ramz":"ض","persons":["خلف"],"riwaya":["حمزة","خلف"]},{"ramz":"ق","persons":["خلاد"]}]');

-- ١. مالك / ملك (1:4:1)
INSERT INTO wujuh (span_id, text, kind, is_hafs, description) VALUES
 (span('1:4:1'), hafs_text('1:4:1'), 'farsh', true,  'بالألف مدًّا'),
 (span('1:4:1'), 'مَلِكِ',           'farsh', false, 'بغير ألف قصرًا');

INSERT INTO attributions (wajh_id, person_id, grade, source_id, source_text_id, volume, page)
SELECT w.id, person(p), 'mutawatir', st.source_id, st.id, '1', '271'
FROM wujuh w
JOIN spans s ON s.id = w.span_id AND s.surah_no = 1 AND s.from_slot = word_slot('1:4:1')
JOIN source_texts st ON st.notes = 'fatiha:malik'
JOIN (VALUES (true, 'عاصم'), (true, 'الكسائي'), (true, 'يعقوب'), (true, 'خلف'),
             (false, 'نافع'), (false, 'ابن كثير'), (false, 'أبو عمرو'), (false, 'ابن عامر'),
             (false, 'حمزة'), (false, 'أبو جعفر')) v(hafs, p) ON v.hafs = w.is_hafs;

-- ٢. الصراط (1:6:2) وصراط (1:7:1): الصاد، والسين، وإشمام الصاد الزاي
--    «حيث وقع وكيف أتى»، فهو أصل مطّرد في بابه لا فرش موضع واحد.
INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description)
SELECT span(k), t, 'usul', (SELECT id FROM abwab WHERE name = 'سورة أم القرآن'), h, d
FROM (VALUES ('1:6:2'), ('1:7:1')) ks(k)
CROSS JOIN LATERAL (VALUES
  (hafs_text(ks.k), true,  'بالصاد'),
  (CASE ks.k WHEN '1:6:2' THEN 'ٱلسِّرَٰطَ' ELSE 'سِرَٰطَ' END, false, 'بالسين'),
  (hafs_text(ks.k), false, 'بإشمام الصاد الزاي')
) v(t, h, d);

-- النسبة: (الوصف، العَلَم، القارئ، الراوي، الطريق، بخلف، ملاحظة، أي الموضعين)
INSERT INTO attributions (wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
SELECT w.id, person(v.p),
       CASE WHEN v.rawi IS NOT NULL THEN riwaya(v.qari, v.rawi) END,
       (SELECT t.id FROM turuq t WHERE t.riwaya_id = riwaya(v.qari, v.rawi) AND t.parent_id IS NULL AND t.name = v.tariq),
       'mutawatir', v.khulf, st.source_id, st.id, '1', '271-272', v.note
FROM (VALUES
  ('بالسين', 'رويس', 'يعقوب', 'رويس', NULL, false, NULL),
  ('بالسين', 'قنبل', 'ابن كثير', 'قنبل', 'ابن مجاهد', false, NULL),
  ('بالصاد', 'قنبل', 'ابن كثير', 'قنبل', 'ابن شنبوذ', false, NULL),
  ('بالصاد', 'البزي', 'ابن كثير', 'البزي', NULL, false, NULL),
  ('بالصاد', 'روح', 'يعقوب', 'روح', NULL, false, NULL),
  ('بالصاد', 'نافع', NULL, NULL, NULL, false, NULL),
  ('بالصاد', 'أبو عمرو', NULL, NULL, NULL, false, NULL),
  ('بالصاد', 'ابن عامر', NULL, NULL, NULL, false, NULL),
  ('بالصاد', 'عاصم', NULL, NULL, NULL, false, NULL),
  ('بالصاد', 'الكسائي', NULL, NULL, NULL, false, NULL),
  ('بالصاد', 'أبو جعفر', NULL, NULL, NULL, false, NULL),
  ('بالصاد', 'خلف', NULL, NULL, NULL, false, 'خلف في اختياره (القارئ العاشر)'),
  ('بإشمام الصاد الزاي', 'خلف', 'حمزة', 'خلف', NULL, false, 'في جميع القرآن'),
  ('بإشمام الصاد الزاي', 'خلاد', 'حمزة', 'خلاد', NULL, true,
     'اختُلف عنه على أربعة مذاهب: إشمام الأول فقط، أو حرفي الفاتحة خاصة، أو المعرّف باللام في جميع القرآن، أو لا إشمام'),
  ('بالصاد', 'خلاد', 'حمزة', 'خلاد', NULL, true, 'على مذهب من لم يُشمّ له في هذا الموضع')
) v(d, p, qari, rawi, tariq, khulf, note)
JOIN wujuh w ON w.description = v.d
JOIN spans s ON s.id = w.span_id AND s.surah_no = 1 AND s.from_slot IN (word_slot('1:6:2'), word_slot('1:7:1'))
JOIN source_texts st ON st.notes = 'fatiha:sirat';

-- الشواهد
INSERT INTO shawahid (matn_verse_id, wajh_id)
SELECT mv.id, w.id
FROM wujuh w JOIN spans s ON s.id = w.span_id AND s.surah_no = 1
JOIN matn_verses mv ON mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة')
 AND ((s.from_slot = word_slot('1:4:1') AND mv.verse_no = 112)
   OR (s.from_slot IN (word_slot('1:6:2'), word_slot('1:7:1')) AND w.description = 'بالسين' AND mv.verse_no = 112)
   OR (s.from_slot IN (word_slot('1:6:2'), word_slot('1:7:1')) AND w.description = 'بإشمام الصاد الزاي' AND mv.verse_no = 113));

UPDATE source_texts SET notes = NULL WHERE notes LIKE 'fatiha:%';
