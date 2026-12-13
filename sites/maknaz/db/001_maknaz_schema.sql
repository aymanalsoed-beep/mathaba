-- =====================================================================
-- مكنز: مخطط قاعدة بيانات القراءات (PostgreSQL 15+)
-- مسودة ١ — ١٠ ديسمبر ٢٠٢٦ — لم تُطبَّق على أي قاعدة حية.
--
-- يُبنى في القاعدة نفسها التي فيها مخطط «مرقوم» (quran)، في مخطط مستقل
-- اسمه maknaz، ويعتمد على كلماته: quran.words و quran.surahs.
--
-- الكلمة تُربط بمفتاحها الطبيعي في مرقوم (surah_no, slot) لا بالرقم التسلسلي
-- words.id، حتى لا تنقطع الروابط إذا أُعيد بناء مرقوم من ملفاته.
-- والمعرّف المشترك المعروض (سورة:آية:كلمة على ترقيم quran.com/تنزيل)
-- يُستخرج في الجدول maknaz.word_keys، وهو يطابق كلمات حفص الـ77432 كلها.
--
-- المبدأ: الكلمة وحدة الربط، والوجه كيان مستقل، ونسبته جدول مستقل.
-- عبارة المصدر تُحفظ بحروفها (source_texts) ثم يُستخلص منها الوجه والنسبة.
-- =====================================================================

BEGIN;

CREATE SCHEMA IF NOT EXISTS maknaz;
SET search_path = maknaz, quran, public;

-- ---------------------------------------------------------------------
-- 0. حالة المراجعة (لكل سجل علمي)
-- ---------------------------------------------------------------------

CREATE TYPE review_status AS ENUM ('draft', 'reviewed', 'disputed', 'rejected');

-- ---------------------------------------------------------------------
-- 1. معرّف الكلمة المشترك
-- ---------------------------------------------------------------------

CREATE TABLE word_keys (
    surah_no  smallint NOT NULL,
    slot      numeric(10,3) NOT NULL,
    ayah_no   smallint NOT NULL,
    word_no   smallint NOT NULL,
    key       text GENERATED ALWAYS AS (surah_no || ':' || ayah_no || ':' || word_no) STORED,
    PRIMARY KEY (surah_no, slot),
    UNIQUE (surah_no, ayah_no, word_no),
    FOREIGN KEY (surah_no, slot) REFERENCES quran.words (surah_no, slot)
);
CREATE UNIQUE INDEX word_keys_key ON word_keys (key);
COMMENT ON TABLE word_keys IS
  'المعرّف المشترك بين مثابة ومرقوم وفسر ومكنز: سورة:آية:كلمة على العد الكوفي ومصحف حفص (ترقيم quran.com وتنزيل). '
  'الكلمات التي ليست في مصحف حفص (مثل «من» في التوبة 100 عند البزي) لا مفتاح لها هنا، وتُعرف بموضعها في مرقوم';

-- يملؤه هذا الاستعلام من مرقوم (يُعاد بعد كل بناء له)
CREATE OR REPLACE FUNCTION refresh_word_keys() RETURNS bigint LANGUAGE sql AS $$
  WITH k AS (SELECT id FROM quran.count_systems WHERE name = 'الكوفي'),
  hafs AS (
    SELECT w.surah_no, w.slot, wa.ayah_no
    FROM quran.words w
    JOIN quran.word_text wt ON wt.word_id = w.id
    JOIN quran.editions e ON e.id = wt.edition_id AND e.kind = 'digital'
    JOIN quran.readers r ON r.id = e.rawi_id AND r.name = 'حفص'
    JOIN quran.word_ayah wa ON wa.word_id = w.id AND wa.count_system_id = (SELECT id FROM k)
  ), del AS (DELETE FROM maknaz.word_keys), ins AS (
    INSERT INTO maknaz.word_keys (surah_no, slot, ayah_no, word_no)
    SELECT surah_no, slot, ayah_no,
           row_number() OVER (PARTITION BY surah_no, ayah_no ORDER BY slot)
    FROM hafs RETURNING 1)
  SELECT count(*) FROM ins;
$$;

-- ---------------------------------------------------------------------
-- 2. المصادر ونصوصها بحروفها
-- ---------------------------------------------------------------------

CREATE TABLE sources (
    id                 serial PRIMARY KEY,
    title              text NOT NULL,
    short_title        text,
    author             text,
    author_death_hijri int,
    kind               text NOT NULL CHECK (kind IN ('kitab','matn','sharh','tahrir','bahth','mushaf','recording','dataset')),
    edition            text,
    muhaqqiq           text,
    publisher          text,
    year               text,
    khizana_book_id    text,
    url                text,
    notes              text
);
COMMENT ON TABLE sources IS 'كل دعوى لها مصدر: كتب القراءات والتوجيه والتحريرات، والمتون، والبحوث، والمصاحف المرتلة';
COMMENT ON COLUMN sources.khizana_book_id IS 'رقم الكتاب في خزانة المعارف، لاستخراج النص بالجزء والصفحة';

CREATE TABLE source_texts (
    id          bigserial PRIMARY KEY,
    source_id   int NOT NULL REFERENCES sources(id),
    volume      text,
    page        text,
    text        text NOT NULL,
    url         text,
    captured_at timestamptz NOT NULL DEFAULT now(),
    notes       text
);
CREATE INDEX source_texts_loc ON source_texts (source_id, volume, page);
COMMENT ON TABLE source_texts IS 'عبارة المصدر بحروفها وموضعها. يُستخلص منها الوجه والنسبة، فإن أخطأ الاستخلاص بقي الأصل';

-- ---------------------------------------------------------------------
-- 3. الأعلام والطرق
-- ---------------------------------------------------------------------

CREATE TABLE persons (
    id               serial PRIMARY KEY,
    name             text NOT NULL,
    full_name        text,
    aliases          text[] NOT NULL DEFAULT '{}',
    death_hijri      int,
    death_note       text,
    tabaqa           text,
    roles            text[] NOT NULL DEFAULT '{}'
                     CHECK (roles <@ ARRAY['nabi','sahabi','tabii','qari','rawi','tariq','muharrir','mujawwid','muallif']),
    bio_source_id    int REFERENCES sources(id),
    status           review_status NOT NULL DEFAULT 'draft',
    notes            text
);
CREATE INDEX persons_aliases ON persons USING gin (aliases);
COMMENT ON TABLE persons IS 'كل من يُنسب إليه وجه: صحابي، تابعي، قارئ، راوٍ، صاحب طريق. يوحّد الأسماء («أبو حيوة» = «شريح بن يزيد»)';

CREATE TABLE person_marqum_readers (
    person_id  int NOT NULL REFERENCES persons(id) ON DELETE CASCADE,
    reader_id  int NOT NULL REFERENCES quran.readers(id),
    PRIMARY KEY (person_id, reader_id),
    UNIQUE (reader_id)
);
COMMENT ON TABLE person_marqum_readers IS
  'ربط الأعلام بجدول readers في مرقوم. العَلَم الواحد قد يقابل أكثر من صف هناك: '
  'الدوري راوٍ عن أبي عمرو وعن الكسائي، وخلف راوٍ عن حمزة وقارئ عاشر';

CREATE TABLE person_teachers (
    student_id int NOT NULL REFERENCES persons(id),
    teacher_id int NOT NULL REFERENCES persons(id),
    source_id  int REFERENCES sources(id),
    notes      text,
    PRIMARY KEY (student_id, teacher_id),
    CHECK (student_id <> teacher_id)
);
COMMENT ON TABLE person_teachers IS 'من قرأ على من، لبناء شجرة السند في صفحة العَلَم';

CREATE TABLE riwayat (
    id          serial PRIMARY KEY,
    qari_id     int NOT NULL REFERENCES persons(id),
    rawi_id     int NOT NULL REFERENCES persons(id),
    sort_order  int,
    UNIQUE (qari_id, rawi_id),
    CHECK (qari_id <> rawi_id)
);
COMMENT ON TABLE riwayat IS
  'الرواية = راوٍ عن قارئ. لأن العَلَم الواحد قد يروي عن قارئين (الدوري عن أبي عمرو وعن الكسائي)، '
  'فالطرق والقيود تُعلَّق على الرواية لا على الراوي وحده';

CREATE TABLE turuq (
    id               serial PRIMARY KEY,
    riwaya_id        int NOT NULL REFERENCES riwayat(id),
    parent_id        int REFERENCES turuq(id),
    tariq_person_id  int REFERENCES persons(id),
    name             text NOT NULL,
    nashr_source_id  int REFERENCES sources(id),
    source_text_id   bigint REFERENCES source_texts(id),
    nashr_notes      text,
    sort_order       int,
    notes            text
);
CREATE UNIQUE INDEX turuq_name ON turuq (riwaya_id, COALESCE(parent_id, 0), name);
COMMENT ON TABLE turuq IS 'طرق الرواة كما في «النشر»: الطريق، ومن جاء عنه، والكتاب الذي أُسند منه. متدرجة (طريق تحت طريق)';

-- ---------------------------------------------------------------------
-- 4. أبواب الأصول
-- ---------------------------------------------------------------------

CREATE TABLE abwab (
    id         serial PRIMARY KEY,
    name       text NOT NULL UNIQUE,
    parent_id  int REFERENCES abwab(id),
    sort_order int,
    notes      text
);
COMMENT ON TABLE abwab IS 'أبواب الأصول على ترتيب الطيبة: الاستعاذة، البسملة، أم القرآن، الإدغام الكبير، هاء الكناية، المد والقصر، الهمزتان... ';

-- ---------------------------------------------------------------------
-- 5. مواضع الخلاف والأوجه ونسبتها (القلب)
-- ---------------------------------------------------------------------

CREATE TABLE spans (
    id         bigserial PRIMARY KEY,
    surah_no   smallint NOT NULL,
    from_slot  numeric(10,3) NOT NULL,
    to_slot    numeric(10,3) NOT NULL,
    notes      text,
    FOREIGN KEY (surah_no, from_slot) REFERENCES quran.words (surah_no, slot),
    FOREIGN KEY (surah_no, to_slot)   REFERENCES quran.words (surah_no, slot),
    CHECK (to_slot >= from_slot),
    UNIQUE (surah_no, from_slot, to_slot)
);
COMMENT ON TABLE spans IS 'موضع الخلاف: كلمة أو كلمات متتالية في سورة واحدة';

CREATE TABLE wujuh (
    id           bigserial PRIMARY KEY,
    span_id      bigint NOT NULL REFERENCES spans(id),
    text         text NOT NULL,
    kind         text NOT NULL CHECK (kind IN ('farsh','usul')),
    bab_id       int REFERENCES abwab(id),
    description  text,
    is_hafs      boolean NOT NULL DEFAULT false,
    status       review_status NOT NULL DEFAULT 'draft',
    created_at   timestamptz NOT NULL DEFAULT now(),
    CHECK (kind = 'farsh' OR bab_id IS NOT NULL)
);
CREATE INDEX wujuh_span ON wujuh (span_id);
COMMENT ON TABLE wujuh IS 'الوجه المقروء مضبوطًا. شيء واحد يُنسب إلى كثيرين، فنسبته في attributions';
COMMENT ON COLUMN wujuh.is_hafs IS 'الوجه الموافق لنص المصحف المعروض، لتمييز الخلاف عن الأصل';

CREATE TABLE attributions (
    id              bigserial PRIMARY KEY,
    wajh_id         bigint NOT NULL REFERENCES wujuh(id) ON DELETE CASCADE,
    person_id       int NOT NULL REFERENCES persons(id),
    riwaya_id       int REFERENCES riwayat(id),
    tariq_id        int REFERENCES turuq(id),
    grade           text NOT NULL CHECK (grade IN ('mutawatir','sahih','shadh')),
    with_khulf      boolean NOT NULL DEFAULT false,
    mode            text NOT NULL DEFAULT 'qara' CHECK (mode IN ('qara','ruwiya','nusiba')),
    source_id       int NOT NULL REFERENCES sources(id),
    source_text_id  bigint REFERENCES source_texts(id),
    volume          text,
    page            text,
    status          review_status NOT NULL DEFAULT 'draft',
    notes           text
);
CREATE INDEX attributions_wajh ON attributions (wajh_id);
CREATE INDEX attributions_person ON attributions (person_id);
COMMENT ON COLUMN attributions.riwaya_id IS 'إذا كانت النسبة إلى راوٍ: عن أي قارئ (يلزم للدوري). وتُترك للقارئ وللشاذ';
COMMENT ON TABLE attributions IS
  'قلب المشروع: من قرأ بالوجه، ومن أي طريق، ودرجته، و«بخلف عنه»، وصيغة النسبة (قرأ/رُوي عنه/نُسب إليه)، ومصدرها بموضعه. '
  'اختلاف المصادر في النسبة صفوف متجاورة لكل مصدر';

-- ---------------------------------------------------------------------
-- 6. الشواهد والتوجيه
-- ---------------------------------------------------------------------

CREATE TABLE matn_verses (
    id         serial PRIMARY KEY,
    source_id  int NOT NULL REFERENCES sources(id),
    verse_no   int NOT NULL,
    sadr       text NOT NULL,
    ajuz       text NOT NULL,
    bab_id     int REFERENCES abwab(id),
    rumuz      jsonb,
    UNIQUE (source_id, verse_no)
);
COMMENT ON TABLE matn_verses IS 'أبيات الشاطبية والدرة والطيبة بأبوابها';
COMMENT ON COLUMN matn_verses.rumuz IS 'الرموز في البيت: [{"harf":"ن","person_id":..,"char_from":..,"char_to":..}] لتلوينها';

CREATE TABLE shawahid (
    id             serial PRIMARY KEY,
    matn_verse_id  int NOT NULL REFERENCES matn_verses(id),
    wajh_id        bigint REFERENCES wujuh(id) ON DELETE CASCADE,
    bab_id         int REFERENCES abwab(id),
    usul_rule_id   int,
    CHECK (num_nonnulls(wajh_id, bab_id, usul_rule_id) >= 1)
);
COMMENT ON TABLE shawahid IS 'البيت شاهد لوجه أو لباب أو لقاعدة أصلية';

CREATE TABLE tawjih (
    id              serial PRIMARY KEY,
    wajh_id         bigint NOT NULL REFERENCES wujuh(id) ON DELETE CASCADE,
    text            text NOT NULL,
    source_id       int NOT NULL REFERENCES sources(id),
    source_text_id  bigint REFERENCES source_texts(id),
    volume          text,
    page            text,
    status          review_status NOT NULL DEFAULT 'draft'
);
COMMENT ON TABLE tawjih IS 'توجيه الوجه من «الحجة» و«الكشف» و«طلائع البشر» ونحوها';

-- ---------------------------------------------------------------------
-- 7. الأصول: القاعدة تُدخل مرة، ومواضعها تُولَّد
-- ---------------------------------------------------------------------

CREATE TABLE usul_rules (
    id          serial PRIMARY KEY,
    bab_id      int NOT NULL REFERENCES abwab(id),
    title       text NOT NULL,
    rule        text NOT NULL,
    conditions  jsonb,
    source_id   int REFERENCES sources(id),
    source_text_id bigint REFERENCES source_texts(id),
    status      review_status NOT NULL DEFAULT 'draft'
);
COMMENT ON COLUMN usul_rules.conditions IS 'شروط آلية لتوليد المواضع (نمط في الرسم، موقع في الآية، ما قبله وما بعده...)';
ALTER TABLE shawahid ADD FOREIGN KEY (usul_rule_id) REFERENCES usul_rules(id);

CREATE TABLE usul_rule_persons (
    rule_id     int NOT NULL REFERENCES usul_rules(id) ON DELETE CASCADE,
    person_id   int NOT NULL REFERENCES persons(id),
    riwaya_id   int REFERENCES riwayat(id),
    tariq_id    int REFERENCES turuq(id),
    with_khulf  boolean NOT NULL DEFAULT false,
    UNIQUE NULLS NOT DISTINCT (rule_id, person_id, riwaya_id, tariq_id)
);

CREATE TABLE rule_occurrences (
    rule_id    int NOT NULL REFERENCES usul_rules(id) ON DELETE CASCADE,
    span_id    bigint NOT NULL REFERENCES spans(id),
    origin     text NOT NULL DEFAULT 'generated' CHECK (origin IN ('generated','manual','excluded')),
    notes      text,
    PRIMARY KEY (rule_id, span_id)
);
COMMENT ON TABLE rule_occurrences IS 'مواضع القاعدة في المصحف: تُولَّد آليًا، ويُضاف ما فات يدويًا، ويُستثنى ما استثناه أهل الفن (origin = excluded)';

-- ---------------------------------------------------------------------
-- 8. التحريرات
-- ---------------------------------------------------------------------

CREATE TABLE tahrir_constraints (
    id            serial PRIMARY KEY,
    riwaya_id     int NOT NULL REFERENCES riwayat(id),
    tariq_id      int REFERENCES turuq(id),
    a_wajh_id     bigint REFERENCES wujuh(id),
    a_rule_id     int REFERENCES usul_rules(id),
    b_wajh_id     bigint REFERENCES wujuh(id),
    b_rule_id     int REFERENCES usul_rules(id),
    kind          text NOT NULL CHECK (kind IN ('yamtani','yataayyan')),
    muharrir_id   int REFERENCES persons(id),
    source_id     int NOT NULL REFERENCES sources(id),
    source_text_id bigint REFERENCES source_texts(id),
    volume        text,
    page          text,
    reason        text,
    status        review_status NOT NULL DEFAULT 'draft',
    CHECK (num_nonnulls(a_wajh_id, a_rule_id) = 1),
    CHECK (num_nonnulls(b_wajh_id, b_rule_id) = 1)
);
COMMENT ON TABLE tahrir_constraints IS
  'قيد التحرير: إذا قرأ الراوي من هذا الطريق بالوجه (أو الأصل) أ امتنع عليه ب أو تعيّن. '
  'كل محرِّر صف مستقل، فيظهر اختلاف الإزميري والمتولي متجاورًا';

-- ---------------------------------------------------------------------
-- 9. التسجيلات
-- ---------------------------------------------------------------------

CREATE TABLE recordings (
    id            serial PRIMARY KEY,
    riwaya_id     int REFERENCES riwayat(id),
    tariq_id      int REFERENCES turuq(id),
    reciter       text NOT NULL,
    surah_no      smallint NOT NULL REFERENCES quran.surahs(no),
    from_slot     numeric(10,3),
    to_slot       numeric(10,3),
    file_url      text NOT NULL,
    word_timings  jsonb,
    source_id     int REFERENCES sources(id),
    license       text,
    notes         text
);
COMMENT ON COLUMN recordings.word_timings IS '[{"slot":..,"from_ms":..,"to_ms":..}] لتشغيل مقطع الكلمة';

-- ---------------------------------------------------------------------
-- 10. المراجعة وسجل التعديلات والبلاغات
-- ---------------------------------------------------------------------

CREATE TABLE reviews (
    id          bigserial PRIMARY KEY,
    table_name  text NOT NULL,
    record_id   bigint NOT NULL,
    status      review_status NOT NULL,
    reviewer    text NOT NULL,
    note        text,
    at          timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX reviews_record ON reviews (table_name, record_id);

CREATE TABLE change_log (
    id          bigserial PRIMARY KEY,
    table_name  text NOT NULL,
    record_id   bigint,
    op          text NOT NULL,
    old_row     jsonb,
    new_row     jsonb,
    actor       text DEFAULT current_user,
    at          timestamptz NOT NULL DEFAULT now()
);

CREATE OR REPLACE FUNCTION log_change() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  INSERT INTO maknaz.change_log (table_name, record_id, op, old_row, new_row)
  VALUES (TG_TABLE_NAME,
          COALESCE((to_jsonb(NEW)->>'id')::bigint, (to_jsonb(OLD)->>'id')::bigint),
          TG_OP,
          CASE WHEN TG_OP <> 'INSERT' THEN to_jsonb(OLD) END,
          CASE WHEN TG_OP <> 'DELETE' THEN to_jsonb(NEW) END);
  RETURN COALESCE(NEW, OLD);
END $$;

DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['persons','riwayat','turuq','wujuh','attributions','tawjih','usul_rules','tahrir_constraints','source_texts'] LOOP
    EXECUTE format('CREATE TRIGGER %I_log AFTER INSERT OR UPDATE OR DELETE ON maknaz.%I FOR EACH ROW EXECUTE FUNCTION maknaz.log_change()', t, t);
  END LOOP;
END $$;

CREATE TABLE error_reports (
    id          bigserial PRIMARY KEY,
    word_key    text,
    table_name  text,
    record_id   bigint,
    message     text NOT NULL,
    contact     text,
    state       text NOT NULL DEFAULT 'open' CHECK (state IN ('open','accepted','rejected','fixed')),
    at          timestamptz NOT NULL DEFAULT now()
);
COMMENT ON TABLE error_reports IS 'زر «إبلاغ عن خطأ» في كل موضع';

-- ---------------------------------------------------------------------
-- 11. واجهة جاهزة: الأوجه بكلماتها ومعرّفها المشترك
-- ---------------------------------------------------------------------

CREATE VIEW wajh_overview AS
SELECT w.id AS wajh_id, s.surah_no, s.from_slot, s.to_slot,
       kf.key AS from_key, kt.key AS to_key,
       w.text, w.kind, b.name AS bab, w.status
FROM wujuh w
JOIN spans s ON s.id = w.span_id
LEFT JOIN word_keys kf ON kf.surah_no = s.surah_no AND kf.slot = s.from_slot
LEFT JOIN word_keys kt ON kt.surah_no = s.surah_no AND kt.slot = s.to_slot
LEFT JOIN abwab b ON b.id = w.bab_id;

-- ---------------------------------------------------------------------
-- 12. مساعدات لملفات البيانات
-- ---------------------------------------------------------------------

-- رقم الرواية من اسمي القارئ والراوي، ورقم العَلَم من اسمه
CREATE OR REPLACE FUNCTION riwaya(qari text, rawi text) RETURNS int LANGUAGE sql STABLE AS $$
  SELECT rw.id FROM maknaz.riwayat rw
  JOIN maknaz.persons q ON q.id = rw.qari_id AND q.name = qari
  JOIN maknaz.persons r ON r.id = rw.rawi_id AND r.name = rawi
$$;

CREATE OR REPLACE FUNCTION person(n text) RETURNS int LANGUAGE sql STABLE AS $$
  SELECT id FROM maknaz.persons WHERE name = n
$$;

-- موضع كلمة من معرّفها المشترك
CREATE OR REPLACE FUNCTION word_slot(k text) RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT slot FROM maknaz.word_keys WHERE key = k
$$;

-- موضع خلاف من كلمة إلى كلمة بالمعرّف المشترك (يُنشأ إن لم يوجد)
CREATE OR REPLACE FUNCTION span(from_key text, to_key text DEFAULT NULL) RETURNS bigint LANGUAGE plpgsql AS $$
DECLARE s smallint; a numeric; b numeric; r bigint;
BEGIN
  SELECT surah_no, slot INTO s, a FROM maknaz.word_keys WHERE key = from_key;
  SELECT slot INTO b FROM maknaz.word_keys WHERE key = COALESCE(to_key, from_key) AND surah_no = s;
  IF a IS NULL OR b IS NULL THEN RAISE EXCEPTION 'موضع غير معروف: % - %', from_key, to_key; END IF;
  INSERT INTO maknaz.spans (surah_no, from_slot, to_slot) VALUES (s, a, b)
  ON CONFLICT (surah_no, from_slot, to_slot) DO NOTHING;
  SELECT id INTO r FROM maknaz.spans WHERE surah_no = s AND from_slot = a AND to_slot = b;
  RETURN r;
END $$;

-- نص الكلمة في مصحف حفص من مرقوم
CREATE OR REPLACE FUNCTION hafs_text(k text) RETURNS text LANGUAGE sql STABLE AS $$
  SELECT wt.text FROM maknaz.word_keys wk
  JOIN quran.words w ON w.surah_no = wk.surah_no AND w.slot = wk.slot
  JOIN quran.word_text wt ON wt.word_id = w.id
  JOIN quran.editions e ON e.id = wt.edition_id AND e.kind = 'digital'
  JOIN quran.readers r ON r.id = e.rawi_id AND r.name = 'حفص'
  WHERE wk.key = k
$$;

-- نص موضع يمتد على أكثر من كلمة في مصحف حفص
CREATE OR REPLACE FUNCTION hafs_text(from_key text, to_key text) RETURNS text LANGUAGE sql STABLE AS $$
  SELECT string_agg(maknaz.hafs_text(wk.key), ' ' ORDER BY wk.slot)
  FROM maknaz.word_keys a JOIN maknaz.word_keys b ON b.key = to_key AND b.surah_no = a.surah_no
  JOIN maknaz.word_keys wk ON wk.surah_no = a.surah_no AND wk.slot BETWEEN a.slot AND b.slot
  WHERE a.key = from_key
$$;

COMMIT;
