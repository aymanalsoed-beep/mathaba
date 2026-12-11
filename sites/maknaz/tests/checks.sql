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

  IF (SELECT count(*) FROM abwab WHERE parent_id IS NULL AND name <> 'التجويد') <> 24 THEN RAISE EXCEPTION 'عدد الأبواب تغيّر'; END IF;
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

-- مكتبة المتون
DO $$
DECLARE n int;
BEGIN
  SET LOCAL search_path = maknaz, quran, public;
  -- البيت في باب من متنه، ورقمه داخل مدى الباب
  SELECT count(*) INTO n FROM matn_verses mv JOIN matn_sections ms ON ms.id = mv.section_id
   WHERE ms.source_id <> mv.source_id OR mv.verse_no NOT BETWEEN ms.verse_from AND ms.verse_to;
  IF n > 0 THEN RAISE EXCEPTION '% بيت خارج مدى بابه', n; END IF;
  -- أبواب المتن الواحد لا تتداخل في مستوى واحد
  SELECT count(*) INTO n FROM matn_sections a JOIN matn_sections b
    ON a.source_id = b.source_id AND a.id < b.id AND a.parent_id IS NOT DISTINCT FROM b.parent_id
   AND a.verse_from <= b.verse_to AND b.verse_from <= a.verse_to;
  IF n > 0 THEN RAISE EXCEPTION '% بابان متداخلان في متن', n; END IF;
  -- مقطع الشرح على متن هو أصل شرحه (مباشرة أو عبر شرح تُحشّى عليه)، والحاشية على مقطع من أصلها
  SELECT count(*) INTO n FROM sharh_segments g JOIN sources s ON s.id = g.source_id
   WHERE g.matn_source_id NOT IN (s.parent_source_id, (SELECT parent_source_id FROM sources WHERE id = s.parent_source_id));
  IF n > 0 THEN RAISE EXCEPTION '% مقطع شرح على غير متنه', n; END IF;
  SELECT count(*) INTO n FROM sharh_segments g JOIN sharh_segments p ON p.id = g.parent_segment_id
   JOIN sources s ON s.id = g.source_id WHERE p.source_id <> s.parent_source_id;
  IF n > 0 THEN RAISE EXCEPTION '% حاشية على مقطع من غير أصلها', n; END IF;
  -- التحفة كاملة: 61 بيتًا
  IF (SELECT count(*) FROM matn_verses mv JOIN sources s ON s.id = mv.source_id WHERE s.short_title = 'التحفة') <> 61
    THEN RAISE EXCEPTION 'أبيات التحفة ليست 61'; END IF;
END $$;

-- التجويد (حفص): كل حكم قاعدة تحت باب «التجويد»، ولها مواضع، ولا أوجه على مواضعها من قِبلها
DO $$
DECLARE n bigint;
BEGIN
  SELECT count(*) INTO n FROM usul_rules WHERE conditions ? 'tajweed';
  IF n < 18 THEN RAISE EXCEPTION 'أحكام التجويد % بدل 18', n; END IF;
  SELECT count(*) INTO n FROM usul_rules r WHERE conditions ? 'tajweed'
     AND NOT EXISTS (SELECT 1 FROM rule_occurrences o WHERE o.rule_id = r.id);
  IF n > 0 THEN RAISE EXCEPTION '% حكم تجويد بلا مواضع', n; END IF;
  SELECT count(*) INTO n FROM usul_rules r JOIN abwab b ON b.id = r.bab_id LEFT JOIN abwab p ON p.id = b.parent_id
   WHERE r.conditions ? 'tajweed' AND COALESCE(p.name, b.name) <> 'التجويد';
  IF n > 0 THEN RAISE EXCEPTION '% حكم تجويد خارج باب التجويد', n; END IF;
  -- «الرحمن» في الفاتحة: همزة وصل، ولام شمسية، ومد طبيعي
  SELECT count(*) INTO n FROM rule_occurrences o JOIN usul_rules r ON r.id = o.rule_id JOIN spans s ON s.id = o.span_id
    JOIN word_keys k ON k.surah_no = s.surah_no AND k.slot = s.from_slot
   WHERE k.key = '1:1:3' AND r.conditions->>'tajweed' IN ('ham_wasl', 'laam_shamsiyah', 'madda_normal');
  IF n <> 3 THEN RAISE EXCEPTION 'أحكام «الرحمن» (1:1:3): % بدل 3', n; END IF;
  -- المد اللازم في «الم» أول البقرة
  IF NOT EXISTS (SELECT 1 FROM rule_occurrences o JOIN usul_rules r ON r.id = o.rule_id JOIN spans s ON s.id = o.span_id
    JOIN word_keys k ON k.surah_no = s.surah_no AND k.slot = s.from_slot WHERE k.key = '2:1:1' AND r.conditions->>'tajweed' = 'madda_necessary')
    THEN RAISE EXCEPTION 'لا مد لازم في «الم» (2:1:1)'; END IF;
END $$;

-- أثر القراءات في الوقف والابتداء
DO $$
DECLARE bad bigint;
BEGIN
  -- كل حكم له عبارة مصدره بحروفها
  SELECT count(*) INTO bad FROM waqf_judgments WHERE source_text_id IS NULL;
  IF bad > 0 THEN RAISE EXCEPTION '% من أحكام الوقف بلا عبارة مصدر', bad; END IF;
  -- كل وجه يتوقف عليه حكم منسوب إلى قارئ
  SELECT count(*) INTO bad FROM waqf_judgment_wujuh jw WHERE NOT EXISTS (SELECT 1 FROM attributions a WHERE a.wajh_id = jw.wajh_id);
  IF bad > 0 THEN RAISE EXCEPTION '% من أوجه أحكام الوقف بلا نسبة', bad; END IF;
  -- كل موضع وقف له حكم
  SELECT count(*) INTO bad FROM waqf_points p WHERE NOT EXISTS (SELECT 1 FROM waqf_judgments j WHERE j.point_id = p.id);
  IF bad > 0 THEN RAISE EXCEPTION '% من مواضع الوقف بلا حكم', bad; END IF;
  -- مثال معروف: ﴿يُحَاسِبۡكُم بِهِ ٱللَّهُۖ﴾ كافٍ عند القسطلاني على رفع «فيغفر» و«يعذب» (وجها حفص)
  IF NOT EXISTS (SELECT 1 FROM waqf_judgments j JOIN waqf_points p ON p.id = j.point_id
                 JOIN word_keys k ON k.surah_no = p.surah_no AND k.slot = p.slot AND k.key = '2:284:17'
                 JOIN sources s ON s.id = j.source_id AND s.short_title = 'لطائف الإشارات'
                 WHERE j.grade = 'kafi'
                   AND (SELECT count(*) FROM waqf_judgment_wujuh jw JOIN wujuh w ON w.id = jw.wajh_id AND w.is_hafs WHERE jw.judgment_id = j.id) = 2)
    THEN RAISE EXCEPTION 'حكم الوقف على «الله» (البقرة 284) غير مُدخل كما ينبغي'; END IF;
END $$;
