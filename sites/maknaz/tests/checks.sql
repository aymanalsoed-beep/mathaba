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

-- مثال كامل داخل معاملة تُلغى: وجهان ونسبتهما
BEGIN;
INSERT INTO spans (surah_no, from_slot, to_slot) SELECT surah_no, slot, slot FROM word_keys WHERE key = '1:4:1';
INSERT INTO wujuh (span_id, text, kind, is_hafs)
  SELECT currval('spans_id_seq'), t, 'farsh', h FROM (VALUES ('مَٰلِكِ', true), ('مَلِكِ', false)) v(t, h);
INSERT INTO attributions (wajh_id, person_id, grade, source_id)
  SELECT w.id, p.id, 'mutawatir', (SELECT id FROM sources WHERE short_title = 'النشر')
  FROM wujuh w JOIN persons p
    ON (w.is_hafs AND p.name IN ('عاصم','الكسائي','يعقوب','خلف'))
    OR (NOT w.is_hafs AND p.name IN ('نافع','ابن كثير','أبو عمرو','ابن عامر','حمزة','أبو جعفر'))
;
DO $$ BEGIN
  IF (SELECT count(*) FROM wajh_overview o JOIN attributions a USING (wajh_id) WHERE o.from_key = '1:4:1') <> 10
    THEN RAISE EXCEPTION 'مثال مالك/ملك لم يُنسب إلى العشرة'; END IF;
  IF (SELECT count(*) FROM change_log WHERE table_name = 'attributions') < 10
    THEN RAISE EXCEPTION 'سجل التعديلات لا يعمل'; END IF;
END $$;
ROLLBACK;
