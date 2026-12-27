-- مولَّد بـ scripts/gen_usul.py من data/usul/725_takmila.json — لا يُحرَّر يدويًا
-- الأصول: تتمة مواضع على الشاطبية والدرة (همزتان، والسكت على الفواتح)
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '324', '" النشور ءأمنتم " قرأ قالون والبصري وأبو جعفر بتسهيل الثانية مع الإدخال. وورش والبزي بالتسهيل من غير إدخال، ولورش الإبدال مع القصر وهشام بالتسهيل والتحقيق مع الإدخال في كل منهما، وأما قنبل فإذا وصل النشور بأأمنتم أبدل الأولى واوا خالصة، وسهل الثانية من غير إدخال وإذا وقف على النشور وابتدأ بأأمنتم قرأ كالبزي فحقق الأولى وسهل الثانية من غير إدخال والباقون بتحقيقهما من غير إدخال.', '725_takmila:mulk');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '290', '" ءآلهتنا " اجتمع في هذه الكلمة ثلاث همزات الأولى: والثانية مفتوحتان والثالثة ساكنة وقد أجمعوا على إثبات الأولى محققة كما أجمعوا على إبدال الثالثة ألفا واختلفوا في الثانية فسهلها المدنيان والمكي والبصري والشامي ورويس وأبو جعفر وحققها الباقون. ولم يدخل أحد ألفا بين الأولى والثانية. كما أن ورشا لا يبدل الثانية ألفا، فليس له إلا تسهيلها بين بين وهو على أصله في البدل.', '725_takmila:alihatuna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '164', '" بالسوء إلا " قرأ قالون والبزي بإبدال الهمزة الأولى واوا مع إدغام الواو التي قبلها فيها فيصير النطق بواو واحدة مكسورة مشددة وبعدها همزة محققة. ولهما وجه آخر وهو تسهيل الأولى مع المد والقصر. وقرأ ورش قنبل وأبو جعفر ورويس بتسهيل الثانية بين بين وعن ورش وقنبل إبدالها حرف مد مع المد المشبع للساكنين. وقرأ البصري بإسقاط الأولى مع القصر والمد والباقون بتحقيقها.', '725_takmila:susu');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '16', '" آلم " فيه مدان لازمان فيمد كل منهما مدا مشبعا بقدر ثلاث ألفات كما سبق. وقرأ أبو جعفر بالسكت على كل حرف من حروف الهجاء سكتة لطيفة من غير تنفس، فيسكت على ألف، وعلى لام، وعلى ميم، ويلزم من السكت على لام إظهارها وعدم إدغامها في ميم، والباقون بغير سكت.', '725_takmila:sakt2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '312', '" أئذا. أئنا " قرأ المدنيان والكسائي ويعقوب بالاستفهام في الأول والإخبار في الثاني والباقون بالاستفهام فيهما فلا خلاف بينهم في الاستفهام في الأول وكل على أصله من التسهيل وخلافه. وتذكر أن هشاما ليس له هنا إلا الإدخال.', '725_takmila:aidha56');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '105', 'توفاه، واستهواه، بالإمالة لحمزة وحده لأن غيره يقرأ بالتاء، ولا تقليل فيه لورش لذلك. بالنهار للبصري والدوري ولورش بالتقليل، جاء لابن ذكوان وخلف وحمزة خفية للكسائي بالإمالة بلا خلاف، الذكرى وذكرى بالإمالة للأصحاب والبصري والتقليل لورش. الدنيا بالإمالة للأصحاب وبالتقليل للبصري وورش بخلف عنه.', '725_takmila:tawaffa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '168', 'الدنيا بالإمالة للأصحاب والتقليل للبصري وورش بخلف عنه. القرى ويفترى بالإمالة للأصحاب والبصري وبالتقليل لورش. الناس معا لدوري البصري. يوحى وهدى ومسمى لدى الوقف عليهما واستوى وتسقى بالإمالة للأصحاب والتقليل لورش بخلف عنه جاءهم لابن ذكوتن وخلف وحمزة. المر. تقدم في يونس وهود ويوسف.', '725_takmila:yuha12');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '180', 'الدنيا معا بالإمالة للأصحاب، وبالتقليل للبصري وورش بخلفه. حسنة معا والضلالة ودابة عند الوقف عليها الكسائي بلا خلف عنه. تتوفاهم، وهدى الله وقفا وهداهم وبلى ويوحى للأصحاب بالإمالة، ولورش بالتقليل بخلف عنه.', '725_takmila:yuha16');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '210', 'للناس لدوري البصري، النجوى لدى الوقف عليه ودعواهم بالإمالة للأصحاب والتقليل للبصري وورش بخلفه افتراه بالإمالة للأصحاب والبصري والتقليل لورش. يوحى الأول وارتضى بالإمالة للأصحاب والتقليل لورش بخلف عنه يوحى الثاني يقلله ورش بخلف عنه ولا إمالة فيه لأحد لأن المميلين يقرءون بكسر الحاء.', '725_takmila:yuha21');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '239', '" ونري فرعون وهامان وجنودهما " قرأ الأخوان وخلف بياء تحتية مفتوحة وبعدها راء مفتوحة وألف بعدها ممالة ورفع نوني فرعون وهامان ورفع دال وجنودهما، والباقون بنون مضمومة في مكان الياء وبعدها راء مكسورة وبعدها ياء مفتوحة مع نصب النونين والدال.', '725_takmila:yara');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '30', '" إسرائيل " لا تمد فيه الياء لورش لأنه مستثنى من البدل. ولا ترقق راؤه لأنه اسم أعجمي وفيه لأبي جعفر التسهيل مع المد والقصر وصلا ووقفا. ولحمزة الوجهان عند الوقف فقط.', '725_takmila:israil');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '297', '" وكأين " قرأ ابن كثير وأبو جعفر بألف ممدودة بعد الكاف وبعدها همزة مكسورة فيكون مدا متصلا إلا أن ابن كثير يحقق الهمزة وأبو جعفر يسهلها مع المد والقصر، والباقون بهمزة مفتوحة بعد الكاف وبعدها ياء مشددة مكسورة، ويقف البصريان على الياء في وقف الاختبار بالموحدة، والباقون على النون.', '725_takmila:kain');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 183, 'وَتَسْهِيلُ أُخْرَى هَمْزَتَيْنِ بِكِلْمةٍ', 'سَمَا وَبِذَاتِ الْفتْحِ خُلْفٌ لِتَجْمُلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 196, 'وَمَدُّكَ قَبْلَ الْفَتْحِ وَالْكَسْرِ حُجَّةٌ', 'بِهَا لُذْ وَقَبْلَ الْكَسْرِ خُلْفٌ لَهُ وَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 23, 'لِثَانِيْهِمَا حَقِّقْ يَمِيْنٌ وَسَهِّلَنْ', 'بِمَدٍّ أَتَى وَالْقَصْرُ فِي الْبَابِ حُلِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 793, 'وَعَمَّ رِضاً فِي النَّازِعَاتِ وَهُمْ عَلَى', 'أُصُولِهِمُ وَامْدُدْ لِوَى حَافِظٍ بَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 184, 'وَقُلْ أَلِفاً عَنْ أَهْلِ مِصْرَ تَبَدَّلَتْ', 'لِوَرْشٍ وَفي بَغْدَادَ يُرْوَى مُسَهَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 191, 'وَفي كُلِّهَا حَفْصٌ وَأَبْدَلَ قُنْبُلٌ', 'فِي اْلاَعْرَافِ مِنْهَا الْوَاوَ وَالْمُلْكِ مُوْصِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 194, 'وَلاَ مَدَّ بَيْنَ الْهَمْزَتَيْنِ هُنَا وَلاَ', 'بِحَيْثُ ثَلاَثٌ يَتَّفِقْنَ تَنَزُّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 202, 'وَأَسْقَطَ الأُولَى في اتِّفَاقِهِمَا مَعًا', 'إِذَا كَانَتَا مِنْ كِلْمَتَيْنِ فَتَى الْعُلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 205, 'وَبِالسُّوءِ إِلاَّ أَبْدَلاَ ثُمَّ أَدْغَمَا', 'وَفِيهِ خِلاَفٌ عَنْهُمَا لَيْسَ مُقْفَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 204, 'وَقَالُونُ وَالْبَزِّيُّ في الْفَتْحِ وَافَقَا', 'وَفي غَيْرِهِ كَالْياَ وَكَالْوَاوِ سَهَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 206, 'وَالاُخْرَى كَمَدٍّ عِنْدَ وَرْشٍ وَقُنْبُلٍ', 'وَقَدْ قِيلَ مَحْضُ المَدِّ عَنْهَا تَبَدَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 27, 'وَحَالَ اتِّفَاقٍ سَهِّلِ الثَّانِ إِذْ طَرَا', 'وَحَقِّقْهُمَا كَالاِخْتِلافِ يَعِيْ وِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 62, 'حُرُوْف التَّهَجِّي افْصِلْ بِسَكْتٍ كَحَا أَلِفْ', 'أَلاَ يَخْدَعُونَ اعْلَمْ حِجىً وَاشْمِمًا طِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 34, 'أَرَيْتَ وَإِسْرَائِيْلَ كَائِنْ وَمَدَّ أُدْ', 'مَعَ اللاَّءِ هَا أَنْتُمْ وَحَقِّقْهُمَا حَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- الهمزتان من كلمة: «أئذا متنا» في الواقعة: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: «أئذا متنا» في الواقعة', 'اتفقوا على الاستفهام في الأول من موضعي الواقعة، وكل على أصله في الهمزتين، وليس لهشام فيه إلا الإدخال.', '{"fn": "fixed", "args": {"occ": [["56:47:3", "56:47:3", "أَئِذَا"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئذا متنا» في الواقعة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئذا متنا» في الواقعة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئذا متنا» في الواقعة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئذا متنا» في الواقعة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئذا متنا» في الواقعة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئذا متنا» في الواقعة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئذا متنا» في الواقعة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('56:47:3', '56:47:3', 'أَئِذَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 183);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 183) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 196) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 23);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتحقيق الهمزتين مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:aidha56'), '1'::text, '312'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 793);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «أئذا متنا» في الواقعة' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهمزتان من كلمة: «ءأمنتم» في الملك: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: «ءأمنتم» في الملك', '«النشور ءأمنتم»: كالمفتوحتين، إلا أن قنبلًا يبدل الأولى واوًا في الوصل ويسهل الثانية، ويبتدئ كالبزي.', '{"fn": "fixed", "args": {"occ": [["67:16:1", "67:16:1", "ءَأَمِنتُم"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('البزي'), riwaya('ابن كثير', 'البزي'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('هشام'), riwaya('ابن عامر', 'هشام'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('67:16:1', '67:16:1', 'ءَأَمِنتُم');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 183);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بإبدال الثانية ألفًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 184);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 183) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 196) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 23);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتحقيق الهمزتين مع الإدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 196);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('67:16:1', 'وَأَمِنتُم')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بإبدال الأولى واوًا وتسهيل الثانية وصلًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:mulk'), '1'::text, '324'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 191);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءأمنتم» في الملك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهمزتان من كلمة: «ءآلهتنا» في الزخرف: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), 'الهمزتان من كلمة: «ءآلهتنا» في الزخرف', 'اجتمعت فيه ثلاث همزات: يسهل الثانية نافع وابن كثير وأبو عمرو وابن عامر وأبو جعفر ورويس، ويحققها الباقون، ولا إدخال فيه لأحد.', '{"fn": "fixed", "args": {"occ": [["43:58:2", "43:58:2", "ءَأَٰلِهَتُنَا"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءآلهتنا» في الزخرف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('نافع'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءآلهتنا» في الزخرف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءآلهتنا» في الزخرف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءآلهتنا» في الزخرف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءآلهتنا» في الزخرف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءآلهتنا» في الزخرف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('43:58:2', '43:58:2', 'ءَأَٰلِهَتُنَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمة', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), true, 'بتحقيق الهمزتين بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمة'), false, 'بتسهيل الثانية بلا إدخال' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:alihatuna'), '1'::text, '290'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 194);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهمزتان من كلمة: «ءآلهتنا» في الزخرف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «بالسوء إلا» في يوسف: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), '«بالسوء إلا» في يوسف', 'كالمكسورتين من كلمتين، ولقالون والبزي فيه وجه آخر: إبدال الأولى واوًا وإدغام الواو قبلها فيها.', '{"fn": "fixed", "args": {"occ": [["12:53:7", "12:53:8", "بِٱلسُّوٓءِ إِلَّا"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('البزي'), riwaya('ابن كثير', 'البزي'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('البزي'), riwaya('ابن كثير', 'البزي'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('رويس'), riwaya('يعقوب', 'رويس'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قنبل'), riwaya('ابن كثير', 'قنبل'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('12:53:7', '12:53:8', 'بِٱلسُّوٓءِ إِلَّا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمزتان من كلمتين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), true, 'بتحقيق الهمزتين' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإسقاط الأولى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 202);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:53:7', 'بِٱلسُّوِّ إِلَّا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الأولى واوًا مع الإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 205);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الأولى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 204);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بتسهيل الثانية' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 27);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمزتان من كلمتين'), false, 'بإبدال الثانية حرف مد' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:susu'), '1'::text, '164'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 206);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«بالسوء إلا» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- السكت على حروف فواتح السور: 30 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'نقل حركة الهمزة إلى الساكن قبلها'), 'السكت على حروف فواتح السور', 'يسكت أبو جعفر على كل حرف من حروف الهجاء في فواتح السور سكتة لطيفة بلا تنفس، ويلزم منه إظهار المدغم والمخفى منها.', '{"fn": "fixed", "args": {"occ": [["2:1:1", "2:1:1", "الٓمٓ"], ["3:1:1", "3:1:1", "الٓمٓ"], ["7:1:1", "7:1:1", "الٓمٓصٓ"], ["10:1:1", "10:1:1", "الٓر"], ["11:1:1", "11:1:1", "الٓر"], ["12:1:1", "12:1:1", "الٓر"], ["13:1:1", "13:1:1", "الٓمٓر"], ["14:1:1", "14:1:1", "الٓر"], ["15:1:1", "15:1:1", "الٓر"], ["19:1:1", "19:1:1", "كٓهيعٓصٓ"], ["20:1:1", "20:1:1", "طه"], ["26:1:1", "26:1:1", "طسٓمٓ"], ["27:1:1", "27:1:1", "طسٓ"], ["28:1:1", "28:1:1", "طسٓمٓ"], ["29:1:1", "29:1:1", "الٓمٓ"], ["30:1:1", "30:1:1", "الٓمٓ"], ["31:1:1", "31:1:1", "الٓمٓ"], ["32:1:1", "32:1:1", "الٓمٓ"], ["36:1:1", "36:1:1", "يسٓ"], ["38:1:1", "38:1:1", "صٓ"], ["40:1:1", "40:1:1", "حمٓ"], ["41:1:1", "41:1:1", "حمٓ"], ["42:1:1", "42:1:1", "حمٓ"], ["42:2:1", "42:2:1", "عٓسٓقٓ"], ["43:1:1", "43:1:1", "حمٓ"], ["44:1:1", "44:1:1", "حمٓ"], ["45:1:1", "45:1:1", "حمٓ"], ["46:1:1", "46:1:1", "حمٓ"], ["50:1:1", "50:1:1", "قٓ"], ["68:1:1", "68:1:1", "نٓ"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'السكت على حروف فواتح السور' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:1:1', '2:1:1', 'الٓمٓ'),
  ('3:1:1', '3:1:1', 'الٓمٓ'),
  ('7:1:1', '7:1:1', 'الٓمٓصٓ'),
  ('10:1:1', '10:1:1', 'الٓر'),
  ('11:1:1', '11:1:1', 'الٓر'),
  ('12:1:1', '12:1:1', 'الٓر'),
  ('13:1:1', '13:1:1', 'الٓمٓر'),
  ('14:1:1', '14:1:1', 'الٓر'),
  ('15:1:1', '15:1:1', 'الٓر'),
  ('19:1:1', '19:1:1', 'كٓهيعٓصٓ'),
  ('20:1:1', '20:1:1', 'طه'),
  ('26:1:1', '26:1:1', 'طسٓمٓ'),
  ('27:1:1', '27:1:1', 'طسٓ'),
  ('28:1:1', '28:1:1', 'طسٓمٓ'),
  ('29:1:1', '29:1:1', 'الٓمٓ'),
  ('30:1:1', '30:1:1', 'الٓمٓ'),
  ('31:1:1', '31:1:1', 'الٓمٓ'),
  ('32:1:1', '32:1:1', 'الٓمٓ'),
  ('36:1:1', '36:1:1', 'يسٓ'),
  ('38:1:1', '38:1:1', 'صٓ'),
  ('40:1:1', '40:1:1', 'حمٓ'),
  ('41:1:1', '41:1:1', 'حمٓ'),
  ('42:1:1', '42:1:1', 'حمٓ'),
  ('42:2:1', '42:2:1', 'عٓسٓقٓ'),
  ('43:1:1', '43:1:1', 'حمٓ'),
  ('44:1:1', '44:1:1', 'حمٓ'),
  ('45:1:1', '45:1:1', 'حمٓ'),
  ('46:1:1', '46:1:1', 'حمٓ'),
  ('50:1:1', '50:1:1', 'قٓ'),
  ('68:1:1', '68:1:1', 'نٓ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'نقل حركة الهمزة إلى الساكن قبلها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'نقل حركة الهمزة إلى الساكن قبلها'), true, 'بغير سكت' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'نقل حركة الهمزة إلى الساكن قبلها'), false, 'بالسكت على كل حرف من حروف الهجاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:sakt2'), '1'::text, '16'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 62);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'السكت على حروف فواتح السور' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إمالة «يوحى إليهم» في يوسف: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'إمالة «يوحى إليهم» في يوسف', 'يُمال في قراءة من فتح الحاء، ولا إمالة لحفص لأنه يكسرها.', '{"fn": "fixed", "args": {"occ": [["12:109:7", "12:109:7", "يُوح۪ىٰٓ"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('12:109:7', '12:109:7', 'يُوح۪ىٰٓ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, 'يقرؤه بالنون وكسر الحاء، فلا ألف فيه تُمال'::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha12'), '1'::text, '168'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في يوسف' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إمالة «يوحى إليهم» في النحل: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'إمالة «يوحى إليهم» في النحل', 'يُمال في قراءة من فتح الحاء، ولا إمالة لحفص لأنه يكسرها.', '{"fn": "fixed", "args": {"occ": [["16:43:7", "16:43:7", "يُوح۪ىٰٓ"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في النحل' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في النحل' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في النحل' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في النحل' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('16:43:7', '16:43:7', 'يُوح۪ىٰٓ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, 'يقرؤه بالنون وكسر الحاء، فلا ألف فيه تُمال'::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha16'), '1'::text, '180'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في النحل' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إمالة «يوحى إليهم» في أول الأنبياء: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'إمالة «يوحى إليهم» في أول الأنبياء', 'يُمال في قراءة من فتح الحاء، ولا إمالة لحفص لأنه يكسرها.', '{"fn": "fixed", "args": {"occ": [["21:7:6", "21:7:6", "يُوح۪ىٰٓ"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في أول الأنبياء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في أول الأنبياء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في أول الأنبياء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في أول الأنبياء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('21:7:6', '21:7:6', 'يُوح۪ىٰٓ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, 'يقرؤه بالنون وكسر الحاء، فلا ألف فيه تُمال'::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yuha21'), '1'::text, '210'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إمالة «يوحى إليهم» في أول الأنبياء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إمالة «توفاه رسلنا» في الأنعام: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'إمالة «توفاه رسلنا» في الأنعام', 'لحمزة وحده، لأن غيره يقرأ بالتاء.', '{"fn": "fixed", "args": {"occ": [["6:61:13", "6:61:13", "تَوَفّ۪ىٰهُ"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «توفاه رسلنا» في الأنعام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('6:61:13', '6:61:13', 'تَوَفّ۪ىٰهُ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالتاء بلا ألف' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:tawaffa'), '1'::text, '105'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إمالة «توفاه رسلنا» في الأنعام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إمالة «ويرى فرعون» في القصص: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'إمالة «ويرى فرعون» في القصص', 'يُمال لمن فتح الراء، ولا إمالة لغيرهم لأنهم يكسرونها.', '{"fn": "fixed", "args": {"occ": [["28:6:5", "28:6:5", "وَيَر۪ىٰ"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «ويرى فرعون» في القصص' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «ويرى فرعون» في القصص' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إمالة «ويرى فرعون» في القصص' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('28:6:5', '28:6:5', 'وَيَر۪ىٰ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بكسر الراء بلا ألف' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:yara'), '1'::text, '239'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إمالة «ويرى فرعون» في القصص' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- تسهيل همزة «إسرائيل»: 43 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمز المفرد'), 'تسهيل همزة «إسرائيل»', 'لأبي جعفر تسهيل الهمزة مع المد والقصر وصلًا ووقفًا، والباقون بالتحقيق وصلًا.', '{"fn": "fixed", "args": {"occ": [["2:40:2", "2:40:2", "إِسۡرَٰٓءِيلَ"], ["2:47:2", "2:47:2", "إِسۡرَٰٓءِيلَ"], ["2:83:5", "2:83:5", "إِسۡرَٰٓءِيلَ"], ["2:122:2", "2:122:2", "إِسۡرَٰٓءِيلَ"], ["2:211:3", "2:211:3", "إِسۡرَٰٓءِيلَ"], ["2:246:7", "2:246:7", "إِسۡرَٰٓءِيلَ"], ["3:49:4", "3:49:4", "إِسۡرَٰٓءِيلَ"], ["3:93:6", "3:93:6", "إِسۡرَٰٓءِيلَ"], ["3:93:10", "3:93:10", "إِسۡرَٰٓءِيلُ"], ["5:12:6", "5:12:6", "إِسۡرَٰٓءِيلَ"], ["5:32:7", "5:32:7", "إِسۡرَٰٓءِيلَ"], ["5:70:5", "5:70:5", "إِسۡرَٰٓءِيلَ"], ["5:72:14", "5:72:14", "إِسۡرَٰٓءِيلَ"], ["5:78:6", "5:78:6", "إِسۡرَٰٓءِيلَ"], ["5:110:50", "5:110:50", "إِسۡرَٰٓءِيلَ"], ["7:105:18", "7:105:18", "إِسۡرَٰٓءِيلَ"], ["7:134:22", "7:134:22", "إِسۡرَٰٓءِيلَ"], ["7:137:18", "7:137:18", "إِسۡرَٰٓءِيلَ"], ["7:138:3", "7:138:3", "إِسۡرَٰٓءِيلَ"], ["10:90:3", "10:90:3", "إِسۡرَٰٓءِيلَ"], ["10:90:24", "10:90:24", "إِسۡرَٰٓءِيلَ"], ["10:93:4", "10:93:4", "إِسۡرَٰٓءِيلَ"], ["17:2:7", "17:2:7", "إِسۡرَٰٓءِيلَ"], ["17:4:4", "17:4:4", "إِسۡرَٰٓءِيلَ"], ["17:101:9", "17:101:9", "إِسۡرَٰٓءِيلَ"], ["17:104:5", "17:104:5", "إِسۡرَٰٓءِيلَ"], ["19:58:18", "19:58:18", "وَإِسۡرَٰٓءِيلَ"], ["20:47:9", "20:47:9", "إِسۡرَٰٓءِيلَ"], ["20:80:2", "20:80:2", "إِسۡرَٰٓءِيلَ"], ["20:94:15", "20:94:15", "إِسۡرَٰٓءِيلَ"], ["26:17:5", "26:17:5", "إِسۡرَٰٓءِيلَ"], ["26:22:8", "26:22:8", "إِسۡرَٰٓءِيلَ"], ["26:59:4", "26:59:4", "إِسۡرَٰٓءِيلَ"], ["26:197:9", "26:197:9", "إِسۡرَٰٓءِيلَ"], ["27:76:7", "27:76:7", "إِسۡرَٰٓءِيلَ"], ["32:23:14", "32:23:14", "إِسۡرَٰٓءِيلَ"], ["40:53:7", "40:53:7", "إِسۡرَٰٓءِيلَ"], ["43:59:10", "43:59:10", "إِسۡرَٰٓءِيلَ"], ["44:30:4", "44:30:4", "إِسۡرَٰٓءِيلَ"], ["45:16:4", "45:16:4", "إِسۡرَٰٓءِيلَ"], ["46:10:14", "46:10:14", "إِسۡرَٰٓءِيلَ"], ["61:6:7", "61:6:7", "إِسۡرَٰٓءِيلَ"], ["61:14:26", "61:14:26", "إِسۡرَٰٓءِيلَ"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'تسهيل همزة «إسرائيل»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:40:2', '2:40:2', 'إِسۡرَٰٓءِيلَ'),
  ('2:47:2', '2:47:2', 'إِسۡرَٰٓءِيلَ'),
  ('2:83:5', '2:83:5', 'إِسۡرَٰٓءِيلَ'),
  ('2:122:2', '2:122:2', 'إِسۡرَٰٓءِيلَ'),
  ('2:211:3', '2:211:3', 'إِسۡرَٰٓءِيلَ'),
  ('2:246:7', '2:246:7', 'إِسۡرَٰٓءِيلَ'),
  ('3:49:4', '3:49:4', 'إِسۡرَٰٓءِيلَ'),
  ('3:93:6', '3:93:6', 'إِسۡرَٰٓءِيلَ'),
  ('3:93:10', '3:93:10', 'إِسۡرَٰٓءِيلُ'),
  ('5:12:6', '5:12:6', 'إِسۡرَٰٓءِيلَ'),
  ('5:32:7', '5:32:7', 'إِسۡرَٰٓءِيلَ'),
  ('5:70:5', '5:70:5', 'إِسۡرَٰٓءِيلَ'),
  ('5:72:14', '5:72:14', 'إِسۡرَٰٓءِيلَ'),
  ('5:78:6', '5:78:6', 'إِسۡرَٰٓءِيلَ'),
  ('5:110:50', '5:110:50', 'إِسۡرَٰٓءِيلَ'),
  ('7:105:18', '7:105:18', 'إِسۡرَٰٓءِيلَ'),
  ('7:134:22', '7:134:22', 'إِسۡرَٰٓءِيلَ'),
  ('7:137:18', '7:137:18', 'إِسۡرَٰٓءِيلَ'),
  ('7:138:3', '7:138:3', 'إِسۡرَٰٓءِيلَ'),
  ('10:90:3', '10:90:3', 'إِسۡرَٰٓءِيلَ'),
  ('10:90:24', '10:90:24', 'إِسۡرَٰٓءِيلَ'),
  ('10:93:4', '10:93:4', 'إِسۡرَٰٓءِيلَ'),
  ('17:2:7', '17:2:7', 'إِسۡرَٰٓءِيلَ'),
  ('17:4:4', '17:4:4', 'إِسۡرَٰٓءِيلَ'),
  ('17:101:9', '17:101:9', 'إِسۡرَٰٓءِيلَ'),
  ('17:104:5', '17:104:5', 'إِسۡرَٰٓءِيلَ'),
  ('19:58:18', '19:58:18', 'وَإِسۡرَٰٓءِيلَ'),
  ('20:47:9', '20:47:9', 'إِسۡرَٰٓءِيلَ'),
  ('20:80:2', '20:80:2', 'إِسۡرَٰٓءِيلَ'),
  ('20:94:15', '20:94:15', 'إِسۡرَٰٓءِيلَ'),
  ('26:17:5', '26:17:5', 'إِسۡرَٰٓءِيلَ'),
  ('26:22:8', '26:22:8', 'إِسۡرَٰٓءِيلَ'),
  ('26:59:4', '26:59:4', 'إِسۡرَٰٓءِيلَ'),
  ('26:197:9', '26:197:9', 'إِسۡرَٰٓءِيلَ'),
  ('27:76:7', '27:76:7', 'إِسۡرَٰٓءِيلَ'),
  ('32:23:14', '32:23:14', 'إِسۡرَٰٓءِيلَ'),
  ('40:53:7', '40:53:7', 'إِسۡرَٰٓءِيلَ'),
  ('43:59:10', '43:59:10', 'إِسۡرَٰٓءِيلَ'),
  ('44:30:4', '44:30:4', 'إِسۡرَٰٓءِيلَ'),
  ('45:16:4', '45:16:4', 'إِسۡرَٰٓءِيلَ'),
  ('46:10:14', '46:10:14', 'إِسۡرَٰٓءِيلَ'),
  ('61:6:7', '61:6:7', 'إِسۡرَٰٓءِيلَ'),
  ('61:14:26', '61:14:26', 'إِسۡرَٰٓءِيلَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمز المفرد', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمز المفرد'), true, 'بتحقيق الهمزة' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمز المفرد'), false, 'بتسهيل الهمزة مع المد والقصر' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:israil'), '1'::text, '30'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 34);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'تسهيل همزة «إسرائيل»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- تسهيل همزة «كائن»: 7 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الهمز المفرد'), 'تسهيل همزة «كائن»', 'أبو جعفر يقرؤها بألف ممدودة وهمزة مكسورة مسهلة مع المد والقصر، وابن كثير مثله مع التحقيق.', '{"fn": "fixed", "args": {"occ": [["3:146:1", "3:146:1", "وَكَآئِن"], ["12:105:1", "12:105:1", "وَكَآئِن"], ["22:45:1", "22:45:1", "فَكَآئِن"], ["22:48:1", "22:48:1", "وَكَآئِن"], ["29:60:1", "29:60:1", "وَكَآئِن"], ["47:13:1", "47:13:1", "وَكَآئِن"], ["65:8:1", "65:8:1", "وَكَآئِن"]]}}', (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'تسهيل همزة «كائن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('3:146:1', '3:146:1', 'وَكَآئِن'),
  ('12:105:1', '12:105:1', 'وَكَآئِن'),
  ('22:45:1', '22:45:1', 'فَكَآئِن'),
  ('22:48:1', '22:48:1', 'وَكَآئِن'),
  ('29:60:1', '29:60:1', 'وَكَآئِن'),
  ('47:13:1', '47:13:1', 'وَكَآئِن'),
  ('65:8:1', '65:8:1', 'وَكَآئِن');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الهمز المفرد', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الهمز المفرد'), true, 'بتحقيق الهمزة' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
SELECT 1 FROM i;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'الهمز المفرد'), false, 'بتسهيل الهمزة مع المد والقصر' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '725_takmila:kain'), '1'::text, '297'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 34);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'تسهيل همزة «كائن»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '725_takmila:%';
