-- أصول النشر (الطيبة) مستقلة عن أصول الشاطبية والدرة: لكل مرجع قواعده ومواضعه ونسبته.
-- المرجع في usul_rules.conditions->>'marja' ('tayyiba'، وما سواه فهو للشاطبية والدرة)،
-- وموضع القاعدة يأخذ طبقة خاصة به ولو كان على الكلمات حكم من الباب نفسه في المرجع الآخر.
BEGIN;
SET search_path = maknaz, public;

CREATE OR REPLACE FUNCTION span_marja(sid bigint) RETURNS text LANGUAGE sql STABLE AS $$
  SELECT CASE WHEN EXISTS (SELECT 1 FROM maknaz.rule_occurrences o JOIN maknaz.usul_rules r ON r.id = o.rule_id
                           WHERE o.span_id = sid AND r.conditions->>'marja' = 'tayyiba') THEN 'tayyiba' ELSE 'sd' END
$$;

DROP FUNCTION IF EXISTS span_for_bab(text, text, text);
CREATE FUNCTION span_for_bab(from_key text, to_key text, bab text, marja text DEFAULT 'sd') RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE s smallint; a numeric; b numeric; l smallint := 0;
BEGIN
  SELECT surah_no, slot INTO s, a FROM maknaz.word_keys WHERE key = from_key;
  SELECT slot INTO b FROM maknaz.word_keys WHERE key = COALESCE(to_key, from_key) AND surah_no = s;
  IF a IS NULL OR b IS NULL THEN RAISE EXCEPTION 'موضع غير معروف: % - %', from_key, to_key; END IF;
  IF EXISTS (SELECT 1 FROM maknaz.spans sp JOIN maknaz.wujuh w ON w.span_id = sp.id
             WHERE sp.surah_no = s AND sp.from_slot = a AND sp.to_slot = b
               AND w.bab_id = (SELECT id FROM maknaz.abwab WHERE name = bab)
               AND maknaz.span_marja(sp.id) = marja) THEN
    RETURN NULL;
  END IF;
  WHILE EXISTS (SELECT 1 FROM maknaz.spans sp JOIN maknaz.wujuh w ON w.span_id = sp.id
                WHERE sp.surah_no = s AND sp.from_slot = a AND sp.to_slot = b AND sp.layer = l) LOOP
    l := l + 1;
  END LOOP;
  RETURN maknaz.span(from_key, to_key, l);
END $$;

COMMIT;
