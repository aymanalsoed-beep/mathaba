-- =====================================================================
-- نواة مثابة: المعرّف المشترك للكلمة بين الأقسام الأربعة
-- =====================================================================
-- النواة هي قاعدة مرقوم نفسها (مخطط quran): الروايات السبع، والأعداد، والطبعات،
-- والتحزيب. ولا يُعاد إدخال النص في أي قسم.
--
-- المعرّف المشترك: سورة:آية:كلمة، على مصحف حفص (مجمع الملك فهد، الإصدار 30)
-- والعدّ الكوفي، وترقيم الكلمات ترقيم QUL والمدونة القرآنية (77,432 كلمة).
-- داخل القاعدة تُربط الكلمة بموضعها في مرقوم (surah_no, slot)، وهو يشمل
-- الكلمات التي ليست في مصحف حفص (مثل «من» في التوبة 100 عند البزي).
--
-- كان هذا الجدول في مخطط maknaz (maknaz.word_keys)، ونُقل إلى core ليكون
-- مرجع الأقسام كلها. يُحمَّل بعد قاعدة مرقوم:
--   psql -d mathaba -f db/core/001_core.sql
-- =====================================================================

BEGIN;

CREATE SCHEMA IF NOT EXISTS core;

CREATE TABLE IF NOT EXISTS core.word_keys (
    surah_no  smallint NOT NULL,
    slot      numeric(10,3) NOT NULL,
    ayah_no   smallint NOT NULL,
    word_no   smallint NOT NULL,
    key       text GENERATED ALWAYS AS (surah_no || ':' || ayah_no || ':' || word_no) STORED,
    PRIMARY KEY (surah_no, slot),
    UNIQUE (surah_no, ayah_no, word_no),
    FOREIGN KEY (surah_no, slot) REFERENCES quran.words (surah_no, slot)
);
CREATE UNIQUE INDEX IF NOT EXISTS word_keys_key ON core.word_keys (key);
COMMENT ON TABLE core.word_keys IS
  'المعرّف المشترك بين أقسام مثابة: سورة:آية:كلمة على العد الكوفي ومصحف حفص. '
  'الكلمات التي ليست في مصحف حفص لا مفتاح لها هنا، وتُعرف بموضعها في مرقوم (surah_no, slot)';

-- يُملأ من مرقوم، ويُعاد بعد كل بناء له.
CREATE OR REPLACE FUNCTION core.refresh_word_keys() RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE n bigint;
BEGIN
  -- الحذف والإدراج في جملتين منفصلتين: في جملة واحدة يصطدم الإدراج بالقيد UNIQUE عند إعادة التشغيل.
  DELETE FROM core.word_keys;
  INSERT INTO core.word_keys (surah_no, slot, ayah_no, word_no)
  SELECT w.surah_no, w.slot, wa.ayah_no,
         row_number() OVER (PARTITION BY w.surah_no, wa.ayah_no ORDER BY w.slot)
  FROM quran.words w
  JOIN quran.word_text wt ON wt.word_id = w.id
  JOIN quran.editions e ON e.id = wt.edition_id AND e.kind = 'digital'
  JOIN quran.readers r ON r.id = e.rawi_id AND r.name = 'حفص'
  JOIN quran.word_ayah wa ON wa.word_id = w.id
   AND wa.count_system_id = (SELECT id FROM quran.count_systems WHERE name = 'الكوفي');
  GET DIAGNOSTICS n = ROW_COUNT;
  RETURN n;
END $$;

-- نص حفص لكل مفتاح: ما تطابق عليه الأقسام كلماتها.
-- marqum_id رقم الكلمة في قاعدة مرقوم (quran.words.id)، وهو ما تستعمله ملفات صفحاته؛ يتغير إذا أُعيد بناء مرقوم، فالمرجع الثابت (surah_no, slot).
CREATE OR REPLACE VIEW core.hafs_words AS
  SELECT k.key, k.surah_no, k.ayah_no, k.word_no, k.slot, w.id AS marqum_id, wt.text, wt.rasm
  FROM core.word_keys k
  JOIN quran.words w ON w.surah_no = k.surah_no AND w.slot = k.slot
  JOIN quran.word_text wt ON wt.word_id = w.id
  JOIN quran.editions e ON e.id = wt.edition_id AND e.kind = 'digital'
  JOIN quran.readers r ON r.id = e.rawi_id AND r.name = 'حفص';

COMMIT;
