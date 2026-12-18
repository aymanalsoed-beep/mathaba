-- طبقات مواضع الخلاف: الكلمة الواحدة قد تجتمع فيها أحكام من أبواب مختلفة
-- (البأساء: مد متصل وهمز ساكن؛ الآخرة: بدل ونقل)، وأوجه الموضع الواحد بدائل بعضها عن بعض،
-- فيُجعل لكل باب موضع مستقل على الكلمات نفسها بطبقة أخرى (layer)، وتعرض الواجهة كل موضع وحده.
BEGIN;
SET search_path = maknaz, public;

ALTER TABLE spans ADD COLUMN layer smallint NOT NULL DEFAULT 0;
ALTER TABLE spans DROP CONSTRAINT spans_surah_no_from_slot_to_slot_key;
ALTER TABLE spans ADD CONSTRAINT spans_range_layer_key UNIQUE (surah_no, from_slot, to_slot, layer);
COMMENT ON COLUMN spans.layer IS 'صفر للموضع الأول؛ وما زاد لموضع آخر على الكلمات نفسها من باب آخر';

DROP FUNCTION IF EXISTS span(text, text);
CREATE FUNCTION span(from_key text, to_key text DEFAULT NULL, lyr smallint DEFAULT 0) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE s smallint; a numeric; b numeric; r bigint;
BEGIN
  SELECT surah_no, slot INTO s, a FROM maknaz.word_keys WHERE key = from_key;
  SELECT slot INTO b FROM maknaz.word_keys WHERE key = COALESCE(to_key, from_key) AND surah_no = s;
  IF a IS NULL OR b IS NULL THEN RAISE EXCEPTION 'موضع غير معروف: % - %', from_key, to_key; END IF;
  INSERT INTO maknaz.spans (surah_no, from_slot, to_slot, layer) VALUES (s, a, b, lyr)
  ON CONFLICT (surah_no, from_slot, to_slot, layer) DO NOTHING;
  SELECT id INTO r FROM maknaz.spans WHERE surah_no = s AND from_slot = a AND to_slot = b AND layer = lyr;
  RETURN r;
END $$;

-- موضع لقاعدة من باب: أول طبقة لا أوجه فيها، ولو كان على الكلمات فرش (فيظهر الأصل مع الفرش)؛ ولا شيء (NULL) إن كان عليها حكم من الباب نفسه
CREATE OR REPLACE FUNCTION span_for_bab(from_key text, to_key text, bab text) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE s smallint; a numeric; b numeric; l smallint := 0;
BEGIN
  SELECT surah_no, slot INTO s, a FROM maknaz.word_keys WHERE key = from_key;
  SELECT slot INTO b FROM maknaz.word_keys WHERE key = COALESCE(to_key, from_key) AND surah_no = s;
  IF a IS NULL OR b IS NULL THEN RAISE EXCEPTION 'موضع غير معروف: % - %', from_key, to_key; END IF;
  IF EXISTS (SELECT 1 FROM maknaz.spans sp JOIN maknaz.wujuh w ON w.span_id = sp.id
             WHERE sp.surah_no = s AND sp.from_slot = a AND sp.to_slot = b
               AND w.bab_id = (SELECT id FROM maknaz.abwab WHERE name = bab)) THEN
    RETURN NULL;
  END IF;
  WHILE EXISTS (SELECT 1 FROM maknaz.spans sp JOIN maknaz.wujuh w ON w.span_id = sp.id
                WHERE sp.surah_no = s AND sp.from_slot = a AND sp.to_slot = b AND sp.layer = l) LOOP
    l := l + 1;
  END LOOP;
  RETURN maknaz.span(from_key, to_key, l);
END $$;

-- wajh_at (003): الطبقة الأولى أولًا
CREATE OR REPLACE FUNCTION wajh_at(from_key text, to_key text, wtext text) RETURNS bigint LANGUAGE plpgsql STABLE AS $$
DECLARE r bigint;
BEGIN
  SELECT w.id INTO r FROM maknaz.wujuh w JOIN maknaz.spans sp ON sp.id = w.span_id
  JOIN maknaz.word_keys a ON a.key = from_key AND a.surah_no = sp.surah_no AND a.slot = sp.from_slot
  JOIN maknaz.word_keys b ON b.key = COALESCE(to_key, from_key) AND b.surah_no = sp.surah_no AND b.slot = sp.to_slot
  WHERE (wtext IS NULL AND w.is_hafs) OR w.text = wtext
  ORDER BY sp.layer, w.id LIMIT 1;
  IF r IS NULL THEN RAISE EXCEPTION 'لا وجه «%» في %-%', COALESCE(wtext, 'حفص'), from_key, to_key; END IF;
  RETURN r;
END $$;

COMMIT;
