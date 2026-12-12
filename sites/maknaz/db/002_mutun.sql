-- =====================================================================
-- مكنز: مكتبة المتون وشروحها وحواشيها — ١١ ديسمبر ٢٠٢٦
--
-- يبني على ما في 001: sources (المتن والشرح والحاشية كلها مصادر)،
-- و matn_verses (أبيات المتن)، و shawahid (البيت شاهد لوجه أو باب أو قاعدة).
--
--   المتن  ── أبوابه (matn_sections) ── أبياته (matn_verses)
--     │                                     │
--     └─ شروحه وحواشيه (sources.parent_source_id)
--           └─ مقاطع الشرح (sharh_segments): كل مقطع مربوط بالبيت أو
--              بأبيات متتالية أو بلفظ من البيت، والحاشية مقطع مربوط
--              بمقطع من الشرح (parent_segment_id)
--   البيت ── مواضعه في المصحف عبر shawahid: وجه أو باب أو قاعدة
--            (ومواضع القاعدة في rule_occurrences) أو كلمة مثّل بها (span_id)
--
-- «الشرح الجامع» لكل متن مصدر من مصادر مكنز (sources.is_jami) له مقاطعه
-- مثل أي شرح، ويحيل إلى مقاطع الشروح الأخرى بـ sharh_links. وطريقته تُبيَّن
-- لاحقًا؛ فلم يُقيَّد هنا إلا بما يلزم كل شرح.
-- =====================================================================

BEGIN;
SET search_path = maknaz, quran, public;

-- ---------------------------------------------------------------------
-- 1. المصادر: نوع الحاشية، والعلم، والأصل الذي يُشرح
-- ---------------------------------------------------------------------

ALTER TABLE sources DROP CONSTRAINT sources_kind_check;
ALTER TABLE sources ADD CONSTRAINT sources_kind_check
    CHECK (kind IN ('kitab','matn','sharh','hashiya','tahrir','bahth','mushaf','recording','dataset'));

ALTER TABLE sources
    ADD COLUMN science text CHECK (science IN ('qiraat','tajwid','rasm','dabt','add','waqf','tawjih')),
    ADD COLUMN parent_source_id int REFERENCES sources(id),
    ADD COLUMN is_jami boolean NOT NULL DEFAULT false,
    ADD CONSTRAINT sources_parent_kind CHECK (parent_source_id IS NULL OR kind IN ('sharh','hashiya','tahrir')),
    ADD CONSTRAINT sources_jami_kind CHECK (NOT is_jami OR kind = 'sharh');
COMMENT ON COLUMN sources.science IS 'علم المتن أو الشرح: القراءات، التجويد، الرسم، الضبط، العد، الوقف، التوجيه';
COMMENT ON COLUMN sources.parent_source_id IS 'ما يشرحه: الشرح ← المتن، والحاشية ← الشرح (أو المتن)';
COMMENT ON COLUMN sources.is_jami IS 'الشرح الجامع لمكنز على هذا المتن (واحد لكل متن)';
CREATE UNIQUE INDEX sources_one_jami ON sources (parent_source_id) WHERE is_jami;
CREATE UNIQUE INDEX sources_short_title ON sources (short_title) WHERE short_title IS NOT NULL;

-- ---------------------------------------------------------------------
-- 2. أبواب المتن كما في المتن نفسه (غير أبواب الأصول المشتركة abwab)
-- ---------------------------------------------------------------------

CREATE TABLE matn_sections (
    id          serial PRIMARY KEY,
    source_id   int NOT NULL REFERENCES sources(id),
    parent_id   int REFERENCES matn_sections(id),
    sort_order  int NOT NULL,
    title       text NOT NULL,
    verse_from  int NOT NULL,
    verse_to    int NOT NULL,
    bab_id      int REFERENCES abwab(id),
    CHECK (verse_to >= verse_from),
    UNIQUE (source_id, sort_order)
);
COMMENT ON TABLE matn_sections IS 'أبواب المتن وفصوله بعناوينها فيه، ومداها من الأبيات. bab_id يربطها بباب الأصول المشترك إن وافقه';

ALTER TABLE matn_verses
    ADD COLUMN section_id     int REFERENCES matn_sections(id),
    ADD COLUMN source_text_id bigint REFERENCES source_texts(id),
    ADD COLUMN status         review_status NOT NULL DEFAULT 'draft';
COMMENT ON COLUMN matn_verses.source_text_id IS 'الصفحة التي نُقل منها البيت بحروفه';

-- ---------------------------------------------------------------------
-- 3. مقاطع الشروح والحواشي، مربوطة بالبيت
-- ---------------------------------------------------------------------

CREATE TABLE sharh_segments (
    id                 bigserial PRIMARY KEY,
    source_id          int NOT NULL REFERENCES sources(id),
    matn_source_id     int NOT NULL REFERENCES sources(id),
    verse_from         int NOT NULL,
    verse_to           int NOT NULL,
    lafz               text,
    parent_segment_id  bigint REFERENCES sharh_segments(id),
    sort_order         int NOT NULL DEFAULT 0,
    text               text NOT NULL,
    source_text_id     bigint REFERENCES source_texts(id),
    volume             text,
    page               text,
    status             review_status NOT NULL DEFAULT 'draft',
    notes              text,
    FOREIGN KEY (matn_source_id, verse_from) REFERENCES matn_verses (source_id, verse_no),
    FOREIGN KEY (matn_source_id, verse_to)   REFERENCES matn_verses (source_id, verse_no),
    CHECK (verse_to >= verse_from)
);
CREATE INDEX sharh_segments_verse ON sharh_segments (matn_source_id, verse_from, verse_to);
CREATE INDEX sharh_segments_source ON sharh_segments (source_id, sort_order);
COMMENT ON TABLE sharh_segments IS 'كلام الشارح أو المحشّي بحروفه على بيت أو أبيات متتالية (verse_from..verse_to من المتن matn_source_id). lafz: اللفظ المشروح من البيت إن كان المقطع على كلمة منه. والحاشية على الشرح مقطع parent_segment_id فيه مقطع الشرح';

CREATE TABLE sharh_links (
    segment_id       bigint NOT NULL REFERENCES sharh_segments(id) ON DELETE CASCADE,
    ref_segment_id   bigint REFERENCES sharh_segments(id),
    ref_source_text_id bigint REFERENCES source_texts(id),
    relation         text NOT NULL,
    notes            text,
    CHECK (num_nonnulls(ref_segment_id, ref_source_text_id) = 1)
);
COMMENT ON TABLE sharh_links IS 'إحالة مقطع إلى مقطع آخر أو إلى عبارة مصدر: ينقل عنه، أو يختصره، أو يستدرك عليه... يستعملها الشرح الجامع وغيره؛ وقيم relation تُضبط حين تُبيَّن طريقة الشرح الجامع';

-- ---------------------------------------------------------------------
-- 4. البيت ← مواضعه في المصحف: الشاهد قد يكون كلمة مثّل بها البيت
-- ---------------------------------------------------------------------

ALTER TABLE shawahid
    ADD COLUMN span_id bigint REFERENCES spans(id),
    ADD COLUMN sharh_segment_id bigint REFERENCES sharh_segments(id) ON DELETE CASCADE,
    DROP CONSTRAINT shawahid_check,
    ADD CONSTRAINT shawahid_target CHECK (num_nonnulls(wajh_id, bab_id, usul_rule_id, span_id) >= 1);
ALTER TABLE shawahid ALTER COLUMN matn_verse_id DROP NOT NULL;
ALTER TABLE shawahid ADD CONSTRAINT shawahid_from CHECK (num_nonnulls(matn_verse_id, sharh_segment_id) >= 1);
COMMENT ON COLUMN shawahid.span_id IS 'كلمة في المصحف مثّل بها البيت أو الشرح (التحفة: «كدنيا ثم صنوان»)';
COMMENT ON COLUMN shawahid.sharh_segment_id IS 'مثال من كلام الشارح لا من البيت (الضباع: «نحو: ينأون، من آمن»)';

COMMIT;
