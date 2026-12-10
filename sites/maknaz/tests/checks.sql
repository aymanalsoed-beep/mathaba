-- فحوص تفشل البناء إن لم تتحقق
SET search_path = maknaz, quran, public;

DO $$
DECLARE n bigint; bad bigint;
BEGIN
  -- كل كلمات حفص لها مفتاح س:آ:ك
  SELECT count(*) INTO n FROM word_keys;
  IF n <> 77432 THEN RAISE EXCEPTION 'word_keys: % بدل 77432', n; END IF;

  -- مواضع معروفة على ترقيم quran.com
  IF (SELECT key FROM word_keys WHERE surah_no = 1 AND slot = 11) <> '1:4:1'
    THEN RAISE EXCEPTION '«مالك» ليست 1:4:1'; END IF;
  IF (SELECT max(ayah_no) FROM word_keys WHERE surah_no = 2) <> 286
    THEN RAISE EXCEPTION 'البقرة ليست 286 آية'; END IF;
  SELECT count(DISTINCT (surah_no, ayah_no)) INTO n FROM word_keys;
  IF n <> 6236 THEN RAISE EXCEPTION 'عدد الآيات % بدل 6236', n; END IF;

  -- كل قراء مرقوم ورواته مربوطون بعَلَم في مكنز
  SELECT count(*) INTO bad FROM quran.readers r
   WHERE r.role IN ('qari','rawi') AND NOT EXISTS (SELECT 1 FROM person_marqum_readers m WHERE m.reader_id = r.id);
  IF bad > 0 THEN RAISE EXCEPTION '% من قراء مرقوم بلا عَلَم', bad; END IF;

  -- الدوري عَلَم واحد لروايتين
  IF (SELECT count(*) FROM person_marqum_readers m JOIN persons p ON p.id = m.person_id WHERE p.name = 'الدوري') <> 2
    THEN RAISE EXCEPTION 'الدوري ليس مربوطًا بروايتيه'; END IF;
END $$;

-- البيانات المرجعية والطرق
DO $$
DECLARE n bigint;
BEGIN
  IF (SELECT count(*) FROM riwayat) <> 20 THEN RAISE EXCEPTION 'الروايات ليست عشرين'; END IF;
  IF riwaya('أبو عمرو', 'الدوري') = riwaya('الكسائي', 'الدوري') THEN RAISE EXCEPTION 'روايتا الدوري لم تتميزا'; END IF;

  -- «حوى ثمانين طريقًا تحقيقًا» (النشر ج1/ص57): الطرق التي ليس تحتها طرق
  SELECT count(*) INTO n FROM turuq t WHERE NOT EXISTS (SELECT 1 FROM turuq c WHERE c.parent_id = t.id);
  IF n <> 80 THEN RAISE EXCEPTION 'الطرق % بدل 80', n; END IF;
  SELECT count(*) INTO n FROM turuq WHERE source_text_id IS NULL;
  IF n > 0 THEN RAISE EXCEPTION '% طريق بلا عبارة مصدر', n; END IF;

  IF (SELECT count(*) FROM abwab WHERE parent_id IS NULL) <> 24 THEN RAISE EXCEPTION 'عدد الأبواب تغيّر'; END IF;
END $$;

-- الفرش: سورة أم القرآن
DO $$
DECLARE n bigint;
BEGIN
  -- مالك: عشرة قراء على وجهين
  SELECT count(*) INTO n FROM wajh_overview o JOIN attributions a USING (wajh_id) JOIN sources so ON so.id = a.source_id
   WHERE o.from_key = '1:4:1' AND so.short_title = 'النشر';
  IF n <> 10 THEN RAISE EXCEPTION 'مالك/ملك في النشر: % نسبة بدل 10', n; END IF;
  -- والوجه واحد وإن تعددت مصادر نسبته
  SELECT count(*) INTO n FROM wajh_overview WHERE from_key = '1:4:1';
  IF n <> 2 THEN RAISE EXCEPTION 'مالك/ملك: % أوجه بدل 2', n; END IF;

  -- كل رواية لها وجه متواتر في كل موضع خلاف (بنفسها أو بقارئها)، في كل مصدر أدخل الموضع.
  -- والمصدر يُطالب بروايات القراء الذين ذكرهم في الموضع (فشرح الشاطبية بالسبعة، وشرح الدرة بالثلاثة)؛
  -- ومصادر الخلاف كله («النشر» و«البدور الزاهرة») تُطالب بالعشرين
  SELECT count(*) INTO n FROM (
    SELECT s.id, src.source_id, rw.id
    FROM spans s
    JOIN (SELECT DISTINCT w.span_id, a.source_id FROM wujuh w JOIN attributions a ON a.wajh_id = w.id
          WHERE a.grade = 'mutawatir') src ON src.span_id = s.id
    JOIN sources so ON so.id = src.source_id
    CROSS JOIN riwayat rw
    WHERE (so.short_title IN ('النشر', 'البدور الزاهرة') OR EXISTS (
        SELECT 1 FROM wujuh w JOIN attributions a ON a.wajh_id = w.id LEFT JOIN riwayat r2 ON r2.id = a.riwaya_id
        WHERE w.span_id = s.id AND a.source_id = src.source_id AND COALESCE(r2.qari_id, a.person_id) = rw.qari_id))
      AND NOT EXISTS (
        SELECT 1 FROM wujuh w JOIN attributions a ON a.wajh_id = w.id
        WHERE w.span_id = s.id AND a.grade = 'mutawatir' AND a.source_id = src.source_id
          AND (a.riwaya_id = rw.id OR (a.riwaya_id IS NULL AND a.person_id = rw.qari_id)))) x;
  IF n > 0 THEN RAISE EXCEPTION '% رواية/موضع بلا وجه', n; END IF;

  -- لا تُنسب رواية إلى وجهين في موضع واحد إلا «بخلف»
  SELECT count(*) INTO n FROM (
    SELECT w.span_id, a.source_id, rw.id
    FROM riwayat rw JOIN attributions a ON (a.riwaya_id = rw.id OR (a.riwaya_id IS NULL AND a.person_id = rw.qari_id))
    JOIN wujuh w ON w.id = a.wajh_id
    WHERE a.grade = 'mutawatir' AND NOT a.with_khulf AND a.tariq_id IS NULL
    GROUP BY 1, 2, 3 HAVING count(DISTINCT w.id) > 1) x;
  IF n > 0 THEN RAISE EXCEPTION '% رواية/موضع لها وجهان بلا «بخلف»', n; END IF;

  -- كل نسبة لها عبارة مصدر بموضعها
  SELECT count(*) INTO n FROM attributions WHERE source_text_id IS NULL OR page IS NULL;
  IF n > 0 THEN RAISE EXCEPTION '% نسبة بلا عبارة مصدر', n; END IF;

  -- طريق النسبة من طرق روايتها
  SELECT count(*) INTO n FROM attributions a JOIN turuq t ON t.id = a.tariq_id WHERE t.riwaya_id IS DISTINCT FROM a.riwaya_id;
  IF n > 0 THEN RAISE EXCEPTION '% نسبة طريقها من غير روايتها', n; END IF;

  IF (SELECT count(*) FROM change_log WHERE table_name = 'attributions') < 10
    THEN RAISE EXCEPTION 'سجل التعديلات لا يعمل'; END IF;
END $$;
