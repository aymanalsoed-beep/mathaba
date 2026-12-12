-- =====================================================================
-- مكنز: أثر اختلاف القراءات في الوقف والابتداء — ١١ ديسمبر ٢٠٢٦
--
--   موضع الوقف (waqf_points): الكلمة الموقوف عليها، بمعرّفها في مرقوم.
--     └─ أحكامه (waqf_judgments): درجة الوقف عند مصدر بعينه، بعبارته وموضعها.
--           └─ الأوجه التي يتوقف عليها الحكم (waqf_judgment_wujuh): من أوجه
--              الفرش والأصول نفسها (wujuh)، فقراء الحكم هم من قرأ بها كلها
--              (أوجه الموضع الواحد بدائل، ومواضع مختلفة تجتمع)، ولا يُكرَّر القراء هنا.
--
-- الوجه قد يكون في كلمة غير الموقوف عليها: الوقف على ﴿يُحَاسِبۡكُم بِهِ ٱللَّهُۖ﴾
-- كافٍ على رفع ﴿فَيَغۡفِرُ﴾، حسن على جزمه. والحكم بلا وجه مربوط حكم مطلق
-- (على القراءات كلها، أو على وجه في الإعراب يُذكر في condition).
-- وعلامات الوقف في مصحف المدينة (حفص) أحكام مصدرها المصحف نفسه.
-- =====================================================================

BEGIN;
SET search_path = maknaz, quran, public;

CREATE TABLE waqf_points (
    id        bigserial PRIMARY KEY,
    surah_no  smallint NOT NULL,
    slot      numeric(10,3) NOT NULL,
    notes     text,
    FOREIGN KEY (surah_no, slot) REFERENCES quran.words (surah_no, slot),
    UNIQUE (surah_no, slot)
);
COMMENT ON TABLE waqf_points IS 'موضع وقف: الكلمة التي يوقف عليها ويُبتدأ بما بعدها';

CREATE TABLE waqf_judgments (
    id              bigserial PRIMARY KEY,
    point_id        bigint NOT NULL REFERENCES waqf_points(id) ON DELETE CASCADE,
    grade           text NOT NULL CHECK (grade IN (
                      'kamil','tam','kafi','hasan','salih','jaiz','mafhum','waqf','naqis','qabih','la_waqf',
                      'lazim','mamnu','wasl_awla','waqf_awla','muanaqa')),
    grade_alt       text CHECK (grade_alt IN (
                      'kamil','tam','kafi','hasan','salih','jaiz','mafhum','waqf','naqis','qabih','la_waqf',
                      'lazim','mamnu','wasl_awla','waqf_awla','muanaqa')),
    condition       text,
    muanaqa_with    bigint REFERENCES waqf_points(id),
    source_id       int NOT NULL REFERENCES sources(id),
    source_text_id  bigint REFERENCES source_texts(id),
    volume          text,
    page            text,
    status          review_status NOT NULL DEFAULT 'draft',
    notes           text,
    CHECK (grade <> 'muanaqa' OR muanaqa_with IS NOT NULL)
);
CREATE INDEX waqf_judgments_point ON waqf_judgments (point_id);
COMMENT ON TABLE waqf_judgments IS
  'حكم الوقف على الموضع عند مصدر: الدرجة بمصطلحه، وما يتوقف عليه (وجه قراءة في waqf_judgment_wujuh، '
  'أو تأويل/إعراب في condition)، وعبارته بحروفها. اختلاف المصادر صفوف متجاورة';
COMMENT ON COLUMN waqf_judgments.grade IS
  'kamil كامل، tam تام، kafi كاف، hasan حسن، salih صالح، jaiz جائز، mafhum مفهوم، waqf «وقف» بلا درجة، naqis ناقص، qabih قبيح، '
  'la_waqf ليس بوقف/لا يوقف عليه؛ وعلامات المصحف: lazim (م)، mamnu (لا)، jaiz (ج)، wasl_awla (صلى)، waqf_awla (قلى)، muanaqa (∴)';
COMMENT ON COLUMN waqf_judgments.grade_alt IS 'حين يقول المصدر «كاف أو تام»: الدرجة الأخرى';
COMMENT ON COLUMN waqf_judgments.condition IS 'شرط الحكم كما في المصدر مختصرًا: «على قراءة كسر الهمزة»، «على أن الموصول مبتدأ»';
COMMENT ON COLUMN waqf_judgments.muanaqa_with IS 'في المعانقة: الموضع الآخر الذي لا يُجمع الوقف عليهما';

CREATE TABLE waqf_judgment_wujuh (
    judgment_id  bigint NOT NULL REFERENCES waqf_judgments(id) ON DELETE CASCADE,
    wajh_id      bigint NOT NULL REFERENCES wujuh(id) ON DELETE CASCADE,
    PRIMARY KEY (judgment_id, wajh_id)
);
COMMENT ON TABLE waqf_judgment_wujuh IS
  'الأوجه التي يتوقف عليها الحكم. أوجه موضع واحد بدائل (أيها قُرئ)، كالرفع بالنون أو بالياء في «ويكفر»؛ '
  'وأوجه مواضع مختلفة مجتمعة، كرفع «فيغفر» و«يعذب» معًا. فقراء الحكم: لكل موضع من قرأ بأحد أوجهه، ثم تقاطعها';

DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['waqf_points','waqf_judgments'] LOOP
    EXECUTE format('CREATE TRIGGER %I_log AFTER INSERT OR UPDATE OR DELETE ON maknaz.%I FOR EACH ROW EXECUTE FUNCTION maknaz.log_change()', t, t);
  END LOOP;
END $$;

-- موضع وقف من المعرّف المشترك (يُنشأ إن لم يوجد)
CREATE OR REPLACE FUNCTION waqf_point(k text) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE s smallint; a numeric; r bigint;
BEGIN
  SELECT surah_no, slot INTO s, a FROM maknaz.word_keys WHERE key = k;
  IF a IS NULL THEN RAISE EXCEPTION 'موضع غير معروف: %', k; END IF;
  INSERT INTO maknaz.waqf_points (surah_no, slot) VALUES (s, a) ON CONFLICT (surah_no, slot) DO NOTHING;
  SELECT id INTO r FROM maknaz.waqf_points WHERE surah_no = s AND slot = a;
  RETURN r;
END $$;

-- وجه موجود في موضع خلاف: بالنص، أو وجه حفص إن لم يُعط نص. يفشل إن لم يوجد (لا يُنشئ وجهًا)
CREATE OR REPLACE FUNCTION wajh_at(from_key text, to_key text, wtext text) RETURNS bigint LANGUAGE plpgsql STABLE AS $$
DECLARE r bigint;
BEGIN
  SELECT w.id INTO r FROM maknaz.wujuh w JOIN maknaz.spans sp ON sp.id = w.span_id
  JOIN maknaz.word_keys a ON a.key = from_key AND a.surah_no = sp.surah_no AND a.slot = sp.from_slot
  JOIN maknaz.word_keys b ON b.key = COALESCE(to_key, from_key) AND b.surah_no = sp.surah_no AND b.slot = sp.to_slot
  WHERE (wtext IS NULL AND w.is_hafs) OR w.text = wtext
  ORDER BY w.id LIMIT 1;
  IF r IS NULL THEN RAISE EXCEPTION 'لا وجه «%» في %-%', COALESCE(wtext, 'حفص'), from_key, to_key; END IF;
  RETURN r;
END $$;

COMMIT;
