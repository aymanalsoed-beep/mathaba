-- مولَّد بـ scripts/gen_usul.py من data/usul/724_imala_huruf.json — لا يُحرَّر يدويًا
-- الفتح والإمالة (الكلمات ذوات الأحكام الخاصة، ورأى ونأى، وفواتح السور) على الشاطبية والدرة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '145', 'أمال حمزة والكسائي معا هذه الألفاظ الأربعة وهي: وَضُحاها في وَالشَّمْسِ وَضُحاها وَالضُّحى وَاللَّيْلِ والرِّبَوا كيف وقع في القرآن الكريم.', '724_imala_huruf:riba');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '148', 'واحتاج الناظم إلى ذكر إمالة كلاهما؛ لأن ألفه لم ترسم في المصاحف ياء ولكن ثبتت إمالته؛ لانقلاب ألفه عن الياء فنص عليها خوفا من إهمالها.', '724_imala_huruf:kila');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '148', 'واستثنى العلماء من هذا لفظ مَرْضاتِ حيث وقع في القرآن الكريم سواء كان منصوبا أم مجرورا، وسواء كان مضافا أم مجردا عن الإضافة، ولفظ الرِّبَوا حيث ورد في القرآن الكريم، ولفظ كِلاهُما في سورة الإسراء، ولفظ كَمِشْكاةٍ في سورة النور، فلا تقليل لورش في شيء من هذه المستثنيات بل له فيها الفتح قولا واحدا.', '724_imala_huruf:mustathna');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '145', 'والثالث: مَرْضاتِ كيف جاء في القرآن سواء كان منصوبا نحو تَبْتَغِي مَرْضاتَ أَزْواجِكَ أم مجرورا نحو ابْتِغاءَ مَرْضاتِ اللَّهِ.', '724_imala_huruf:marda');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '144-145', 'الأول: رُءْيايَ المضاف لياء المتكلم وهو في موضعين بيوسف رُءْيايَ إِنْ كُنْتُمْ، هذا تَأْوِيلُ رُءْيايَ مِنْ قَبْلُ.', '724_imala_huruf:ruya1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '145', 'الثاني: الرؤيا المعروف وهو في يوسف لِلرُّءْيا تَعْبُرُونَ والصافات قَدْ صَدَّقْتَ الرُّؤْيا والفتح لَقَدْ صَدَقَ اللَّهُ رَسُولَهُ الرُّؤْيا والإسراء وَما جَعَلْنَا الرُّؤْيَا عند الوقف عليه.', '724_imala_huruf:ruya');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '145', 'ثم ذكر الكلمات التي اختص حفص الدوري عن الكسائي بإمالتها وهي: (رؤيا) المضاف للكاف في رُؤْياكَ عَلى إِخْوَتِكَ في يوسف مَثْوايَ في أَحْسَنَ مَثْوايَ في يوسف.', '724_imala_huruf:duri');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '145', 'وَمَحْيايَ في وَمَحْيايَ وَمَماتِي لِلَّهِ بالأنعام. كَمِشْكاةٍ فِيها مِصْباحٌ بالنور. هُدايَ في فَمَنِ اتَّبَعَ هُدايَ في البقرة، فَمَنِ اتَّبَعَ هُدايَ في طه.', '724_imala_huruf:duri2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '148', 'كذلك له الفتح والتقليل في جميع الألفات التي لم تقع بعد راء ويميلها حمزة والكسائي أو الكسائي وحده، أو الدوري وحده عن الكسائي', '724_imala_huruf:warsh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '149', 'أن ألف التأنيث المقصورة الواقعة فيما كان على وزن فعلى مثلث الفاء، والألفات التي هي أواخر آي السور الإحدى عشرة، كل منهما يقلل للبصري', '724_imala_huruf:fila');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '152', 'ثم ذكر أن الدوري عن الكسائي ينفرد بإمالة ألف لفظ جَبَّارِينَ وهو في سورة المائدة إِنَّ فِيها قَوْماً جَبَّارِينَ وفي سورة الشعراء وَإِذا بَطَشْتُمْ بَطَشْتُمْ جَبَّارِينَ. وبإمالة ألف لفظ وَالْجارِ في موضعي النساء وَالْجارِ ذِي الْقُرْبى وَالْجارِ الْجُنُبِ', '724_imala_huruf:jabb');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '153', 'إلا أنه اختلف عنه في لفظ جَبَّارِينَ في موضعيه. ولفظ وَالْجارِ في موضعيه؛ فروي عنه في كل من اللفظين الفتح والتقليل', '724_imala_huruf:jabb_w');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '154', 'ثم أخبر أن لفظ ضعافا في ضِعافاً خافُوا عَلَيْهِمْ في النساء أمال ألفه التي بعد العين، ويلزمه إمالة العين خلاد بخلاف عنه، وخلف بلا خلاف', '724_imala_huruf:difaf');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '154', 'وأمال أيضا خلاد الألف التي بعد الهمزة ويلزمه إمالة الهمزة في لفظ آتِيكَ في موضعيه من سورة النمل.', '724_imala_huruf:atik');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '154', 'وأمال هشام عن ابن عامر الألف في وَمَشارِبُ في سورة يس.', '724_imala_huruf:mash');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '154', 'وأمال أيضا الألف التي بعد الهمز مع إمالة الهمزة في آنِيَةٍ في هل أتاك حديث الغاشية، وقيدها بهل أتاك للاحتراز عن: وَيُطافُ عَلَيْهِمْ بِآنِيَةٍ مِنْ فِضَّةٍ في الدهر. فلا إمالة لأحد.', '724_imala_huruf:aniya');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '154', 'وأمال هشام أيضا الألف التي بعد العين مع إمالة العين في وَلا أَنْتُمْ عابِدُونَ في الموضعين وَلا أَنا عابِدٌ الثلاثة في سورة الكافرين.', '724_imala_huruf:abid');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '154-155', 'ثم ذكر أنه عن ابن ذكوان في إمالة الألف في الكلمات الآتية: حِمارِكَ في وَانْظُرْ إِلى حِمارِكَ في البقرة، كَمَثَلِ الْحِمارِ في الجمعة، زَكَرِيَّا الْمِحْرابَ بآل عمران، إِذْ تَسَوَّرُوا الْمِحْرابَ في ص، مِنْ بَعْدِ إِكْراهِهِنَّ في النور. وَالْإِكْرامِ في الموضعين في الرحمن، وعِمْرانَ في آل عمران، وامْرَأَتُ عِمْرانَ في التحريم. فروى عنه في كل من هذه الكلمات الفتح والإمالة', '724_imala_huruf:ibndh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '155', 'وثبتت عنه الإمالة قولا واحدا في لفظ الْمِحْرابِ المجرور، وهو في موضعين يُصَلِّي فِي الْمِحْرابِ بآل عمران، فَخَرَجَ عَلى قَوْمِهِ مِنَ الْمِحْرابِ في مريم.', '724_imala_huruf:mihrab');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '230', 'أن ابن ذكوان والكسائي وأبا عمرو أمالوا الألف من لفظ التَّوْراةَ حيث وقع في القرآن الكريم', '724_imala_huruf:tawr');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '230', 'وقرأ حمزة وورش بتقليل هذه الألف وهو الإمالة الصغرى', '724_imala_huruf:tawr2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '230', 'واختلف فيها عن قالون؛ فروي عنه فيها وجهان: الفتح، والتقليل. وقرأ الباقون بالفتح', '724_imala_huruf:tawr3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'أن البصري والمذكورين قبل، وهم: ابن ذكوان، وشعبة، وحمزة، والكسائي، أمالوا ألف (أدرى) حيث ورد وكيف نزل في القرآن نحو: وَلا أَدْراكُمْ بِهِ، وَما أَدْراكَ ما يَوْمُ الدِّينِ.', '724_imala_huruf:adra');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'أنه اختلف عن ابن ذكوان في إمالة أدرى، فروي عنه في ألفه وجهان: الفتح والإمالة', '724_imala_huruf:adra2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'أن ورشا يقلل الألف (ذا الراء) أي: الواقع بعد راء فيما ذكر وذلك في الر فاتحة يونس وهود ويوسف وإبراهيم والحجر والمر فاتحة الرعد، وفي لفظ أدرى حيث وقع.', '724_imala_huruf:thura');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '260', 'أن ابن ذكوان وشعبة وحمزة والكسائي يقرءون بإمالة الحرفين الأولين من هذا الفعل وهما الراء والهمزة نحو: رَأى كَوْكَباً، رَأى قَمِيصَهُ رَأى ناراً، وَإِذا رَآكَ الَّذِينَ كَفَرُوا، رَآها تَهْتَزُّ، فَرَآهُ حَسَناً.', '724_imala_huruf:raa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '260', 'أن أبا عمرو يقرأ بإمالة الهمزة فقط دون الراء.', '724_imala_huruf:raa_aa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '260', 'أن ابن ذكوان اختلف عنه في إمالة الراء والهمزة إذا كان الحرف الذي بعد الفعل ضميرا فروى عنه إمالتهما وروى عنه فتحهما.', '724_imala_huruf:raa_dh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '260', 'أنه روى عن ورش تقليل الراء والهمزة في كل المواضع، سواء كان الحرف الذي بعد الفعل ضميرا أم غير ضمير.', '724_imala_huruf:raa_w');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '261', 'أن هذا القسم يميل الراء فيه شعبة وحمزة ولا يميل أحد فيه همزه.', '724_imala_huruf:raa_s');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '261', 'إذا وقفت على (رأى) الواقع قبل ساكن كان حكمه حكم الواقع قبل متحرك فيميل الراء والهمزة فيه ابن ذكوان وشعبة وحمزة والكسائي، ويميل الهمزة فقط أبو عمرو، ويقللهما ورش.', '724_imala_huruf:raa_q');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '147', 'أن خلفا والكسائي يميلان النون والألف مع الهمزة في موضعي الإسراء وفصلت، وأن خلادا يميل الألف مع الهمزة في الموضعين ولا إمالة له في النون، وأن شعبة يميل الألف مع الهمزة في موضع الإسراء فقط ولا شيء له في موضع فصلت.', '724_imala_huruf:naa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '146-147', 'وأمال حمزة وحده راء (تراءا) مع الألف بعدها في سورة الشعراء في الحالين وعند الوقف على (تراءا) يميل حمزة والكسائي الهمزة مع الألف التى بعدها.', '724_imala_huruf:taraa');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '147', 'ثم ذكر أن حفصا عن عاصم يوافق المميلين في إمالة الألف الواقعة بعد الراء مع إمالة الراء في لفظ مَجْراها في سورة هود، وليس لحفص إمالة في القرآن إلا في هذا اللفظ.', '724_imala_huruf:majra');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '147', 'إذا وقعت هذه الألفات بعد الراء فإن أبا عمرو وحمزة والكسائي يميلونها مع إمالة الراء قبلها', '724_imala_huruf:baadra');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '149', 'أن ورشا يقلل الألفات الواقعة بعد راء قولا واحدا سواء كانت رأس آية أم لم تكن', '724_imala_huruf:warsh_ra');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '294-295', 'وأمال ألف بُشْرى إمالة محضة: حمزة والكسائي، وأمالها ورش بين بين أي قللها، وروي هذان الوجهان الإمالة والتقليل عن أبي عمرو وروي عنه الفتح أيضا، وهو مفضل على الوجهين فيكون له ثلاثة أوجه.', '724_imala_huruf:bushra');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '157', 'فأما حمزة والكسائي فيقرءان بترك التنوين فلا خلاف عندهما في إمالة الألف وقفا ووصلا، وورش يقلله قولا واحدا.', '724_imala_huruf:tatra');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '284', 'أمال أبو عمرو وابن عامر وشعبة وحمزة والكسائي ألف (را) في فواتح السور الست وهي: الر فاتحة يونس وهود ويوسف وإبراهيم والحجر المر فاتحة الرعد', '724_imala_huruf:f_ra');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '284-285', 'وأمال شعبة وحمزة والكسائي ألف (طا) من طه، طسم أول الشعراء والقصص طس النمل، وألف (يا) من يس (١) وَالْقُرْآنِ الْحَكِيمِ', '724_imala_huruf:f_ta');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'وأمال ابن عامر وشعبة وحمزة والكسائي ألف (يا) من كهيعص أول مريم.', '724_imala_huruf:f_ya');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'وأمال شعبة والكسائي وأبو عمرو (ألف ها) من كهيعص أول مريم.', '724_imala_huruf:f_ha');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'ولكن المحققين على أن تقليل قالون في (ها ويا) أول مريم ليس من طرق الناظم فلا يقرأ له من طرقه إلا بالفتح، فيكون التقليل مقصورا فيهما على ورش.', '724_imala_huruf:f_naf');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'وأمال ورش، وأبو عمرو، وحمزة، والكسائي وشعبة ألف (ها) من طه', '724_imala_huruf:f_taha');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'وأمال ابن ذكوان وشعبة وحمزة والكسائي ألف (حا) من حم فاتحة السور السبع.', '724_imala_huruf:f_hm');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'أن ورشا وأبا عمرو يقللان الألف في (حم) أول السور السبع', '724_imala_huruf:f_hm2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '285', 'ولا يخفى أن من لم يذكر من القراء في التراجم السابقة فقراءته بالفتح.', '724_imala_huruf:f_rest');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '34-35', 'وكذا لفظ (الرءيا) حيث وقع مصحوباً بآل. وكذا التوراة حيث حل', '724_imala_huruf:kh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '35', 'وسوى ياء ﴿يس﴾ من رواية روح.', '724_imala_huruf:rawh');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '35', 'يعنى أن مرموز حائى حز وحط وهو يعقوب لم يمل شيئاً من الكلمات الممالة لأصله سوى ﴿أعمى﴾ الأول بسورة سبحان', '724_imala_huruf:b1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '35', 'يعنى أن مرموز همزة إذ وهو أبو جعفر لم يمل شيئاً من جميع الباب فى كل القرآن', '724_imala_huruf:b2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '10-11', 'أى إن خالف واحد من هؤلاء الثلاثة أصله فى الحروف المختلف فيها ذكره مع ترجمته ورمزه أو صريحه، وإن لم يخالفه بأن اتفق معه فى الترجمة أهمل ذكره وأحال إلى ما ذكر لأصله فى الشاطبية مثلاً إن خالف أبو جعفر نافعاً ذكره، وإن اتفق معه أهمل ذكره.', '724_imala_huruf:bahja_asl');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '34', 'يعنى أن مرموز فاء فد وهو خلف قرأ بفتح ﴿البوار﴾ بإبراهيم، ﴿القهار﴾ بإبراهيم والطول، ﴿ضعافاً﴾ فى النساء، وبفتح عين الفعل الثلاثى الماضى وهو باب ﴿خاب، وزاد، وزاغ، وحاق، وخاف، وطاب، وضاق﴾ لكنه أمال ﴿شاء وجاء وران﴾ وقرأ أيضاً بإمالة باب (الأبرار) مطلقاً، وهو كل ألف وقعت بين راءين ثانيتهما مجرورة معرفاً كان أو منكراً - إمالة كبرى', '724_imala_huruf:bb1');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 304, 'وَأَمَّا ضُحَاهَا وَالضُّحَى وَالرِّبا مَعَ الْـ', 'ـقُوَى فَأَمَالاَهَا وَبِالْوَاوِ تُخْتَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 313, 'إِنَاهُ لَهُ شَافٍ وَقُلْ أَوْ كِلاَهُمَا', 'شَفَا وَلِكَسْرٍ أَوْ لِيَاءٍ تَمَيَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 44, 'كَالابْرَارِ رُؤْيَا اللاَّمِ تَوْرَاةَ فِدْ وَلاَ', 'تُمِلْ حُزْ سِوَى أَعْمَى بِسُبْحَانَ أَوَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 299, 'وَرُءْيَايَ وَالرُّءْيَا وَمَرْضَاتِ كَيْفَمَا', 'أَتَى وَخَطَايَا مِثْلُهُ مُتَقَبَّلاً', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 314, 'وَذُو الرَّاءِ وَرْشٌ بَيْنَ بَيْنَ وَفي أَرَا', 'كَهُمْ وَذَوَاتِ الْيَا لَهُ الْخُلْفُ جُمِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 316, 'وَكَيْفَ أَتَتْ فَعْلَى وَآخِرُ آيِ مَا', 'تَقَدَّمَ لِلبَصْرِيْ سِوَى رَاهُمَا اعْتَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 305, 'وَرُؤيَاكَ مَعْ مَثْوَايَ عَنْهُ لِحَفْصِهِمْ', 'وَمَحْيَايَ مِشْكَاةٍ هُدَايَ قَدِ انجَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 324, 'بَدَارِ وَجَبَّارِينَ وَالْجَارِ تَمَّمُوا', 'وَوَرْشٌ جَمِيعَ الْبَابِ كَانَ مُقَلِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 325, 'وَهذَانِ عَنْهُ بِاخْتِلاَفٍ وَمَعَهُ في الْـ', 'ـبَوَارِ وَفي الْقَهَّارِ حَمْزَةُ قَلَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 329, 'يُوَارِي أُوَارِي فِي العُقُودِ بِخُلْفِهِ', 'ضِعَافًا وَحَرْفَا النَّمْلِ آتِيكَ قُوَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 330, 'بِخُلْفٍ ضَمَمْنَاهُ مَشَارِبُ لَامِعٌ', 'وَآنِيَةٍ فِي هَلْ أَتَاكَ لِأَعْدَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 43, 'وَبِالْفَتْحِ قَهَّارِ الْبَوَارِ ضِعَافَ مَعْـ', 'ـهُ عَيْنُ الثَّلاثِي رَانَ شَا جَاءَ مَيَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 331, 'وَفِي الْكَافِرُونَ عَابِدُونَ وَعَابِدٌ', 'وَخُلْفُهُمُ في النَّاسِ في الْجَرِّ حُصِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 332, 'حِمَارِكَ وَالمِحْرَابِ إِكْرَاهِهِنَّ وَالْـ', 'ـحِمَارِ وَفي الإِكْرَامِ عِمْرَانَ مُثِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 333, 'وَكُلٌّ بِخُلْفٍ لاِبْنِ ذَكْوَانَ غَيْرَ مَا', 'يُجَرُّ مِنَ الْمِحْرَابِ فَاعْلَمْ لِتَعْمَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 546, 'وَإِضْجَاعُكَ التَّوْرَاةَ مَا رُدَّ حُسْنُهُ', 'وَقُلِّلَ فِي جَوْدٍ وَبِالْخُلْفِ بَلَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 740, 'شَفَا صادِقًا حَم مُخْتَارُ صُحْبَةٍ', 'وَبَصْرٍ وَهُمْ أَدْرَى وَبِالْخُلْفِ مُثِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 741, 'وَذو الرَّا لِوَرْشٍ بَيْنَ بَيْنَ وَناَفِعٌ', 'لَدى مَرْيَمٍ هَايَا وَحَا جِيدُهُ حَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 646, 'وَحَرْفَيْ رَأَى كُلاًّ أَمِلْ مُزْنَ صُحْبَةٍ', 'وَفِي هَمْزِهِ حُسْنٌ وَفِي الرَّاءِ يُجْتَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 647, 'بِخُلْفٍ وَخُلْفٌ فِيهِماَ مَعَ مُضْمِرٍ', 'مُصِيبٌ وَعَنْ عُثْمَانَ في الْكُلِّ قَلِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 648, 'وَقَبلَ السُّكُونِ الرَّا أَمِلْ فِي صَفاَ يَدٍ', 'بِخُلْفٍ وَقُلْ فِي الْهَمْزِ خُلْفٌ يَقِي صِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 649, 'وَقِفْ فِيهِ كَالأُولَى وَنَحْوُ رَأَتْ رَأَوْا', 'رَأَيْتَ بِفَتْحِ الْكُلِّ وَقْفاً وَمَوْصِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 312, 'نَأَى شَرْعُ يُمْنٍ بِاخْتِلاَفٍ وَشُعْبَةٌ', 'في الاِسْرَا وَهُمْ وَالنُّونُ ضَوْءُ سَنًا تَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 310, 'وَرَاءُ تَراءَى فازَ فِي شُعَرَائِهِ', 'وَأَعْمى فِي الاِسْرا حُكْمُ صُحْبَةٍ اَوَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 311, 'وَمَا بَعْدَ رَاءٍ شَاعَ حُكْمًا وَحَفْصُهُمْ', 'يُوَالِي بِمَجْرَاهَا وَفي هُودَ أُنْزِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 775, 'وَيَرْتَعْ سُكُونُ الْكَسْرِ فِي الْعَيْنِ ذُو حِماً', 'وَبُشْرَايَ حَذْفُ الْيَاءِ ثَبْتٌ وَمُيِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 776, 'شِفَاءٌ وَقَلِّلْ جِهْبِذَا وَكِلاَهُمَا', 'عَنِ ابْنِ الْعَلاَ وَالْفَتْحُ عَنْهُ تَفَضَّلاَ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 738, 'وَإِضْجَاعُ رَا كُلِّ الْفَوَاتِحِ ذِكْرُهُ', 'حِمًى غَيْرَ حَفْصٍ طَا وَيَا صُحْبَةٌ وَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 739, 'وَكَمْ صُحْبَةٍ يَا كَافَ والْخُلْفُ يَاسِرٌ', 'وَهَا صِفْ رِضًى حُلْوًا وَتَحْتَ جَنًى حَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 45, 'وَطُلْ كَافِرِيْنَ الْكُلَّ وَالنَّمْلَ حُطْ وَيَا', 'ءُ يَاسِيْنَ يُمْنٌ وَافْتَحِ الْبَابَ إِذْ عَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- «الربا» و«كلاهما»: 8 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«الربا» و«كلاهما»', '«الربا» حيث وقع و«كلاهما» (الإسراء): يميلهما حمزة والكسائي وخلف، والباقون بالفتح. ولا تقليل فيهما لورش.', '{"fn": "fixed", "args": {"occ": [["2:275:3", "2:275:3", "ٱلرِّب۪وٰاْ"], ["2:275:20", "2:275:20", "ٱلرِّب۪وٰاْۗ"], ["2:275:25", "2:275:25", "ٱلرِّب۪وٰاْۚ"], ["2:276:3", "2:276:3", "ٱلرِّب۪وٰاْ"], ["2:278:10", "2:278:10", "ٱلرِّب۪وٰٓاْ"], ["3:130:6", "3:130:6", "ٱلرِّب۪وٰٓاْ"], ["4:161:2", "4:161:2", "ٱلرِّب۪وٰاْ"], ["17:23:15", "17:23:15", "كِل۪اهُمَا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:riba'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الربا» و«كلاهما»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الربا» و«كلاهما»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الربا» و«كلاهما»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الربا» و«كلاهما»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الربا» و«كلاهما»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:275:3', '2:275:3', 'ٱلرِّب۪وٰاْ'),
  ('2:275:20', '2:275:20', 'ٱلرِّب۪وٰاْۗ'),
  ('2:275:25', '2:275:25', 'ٱلرِّب۪وٰاْۚ'),
  ('2:276:3', '2:276:3', 'ٱلرِّب۪وٰاْ'),
  ('2:278:10', '2:278:10', 'ٱلرِّب۪وٰٓاْ'),
  ('3:130:6', '3:130:6', 'ٱلرِّب۪وٰٓاْ'),
  ('4:161:2', '4:161:2', 'ٱلرِّب۪وٰاْ'),
  ('17:23:15', '17:23:15', 'كِل۪اهُمَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:riba'), NULL::text, '145'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:riba'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:riba'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:riba'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:riba'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mustathna'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 304) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 313) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 44);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('2:275:3', 'ٱلرِّب۪وٰاْ'), ('2:275:20', 'ٱلرِّب۪وٰاْۗ'), ('2:275:25', 'ٱلرِّب۪وٰاْۚ'), ('2:276:3', 'ٱلرِّب۪وٰاْ'), ('2:278:10', 'ٱلرِّب۪وٰٓاْ'), ('3:130:6', 'ٱلرِّب۪وٰٓاْ'), ('4:161:2', 'ٱلرِّب۪وٰاْ'), ('17:23:15', 'كِل۪اهُمَا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:riba'), NULL::text, '145'::text, NULL::text, NULL::text[], ARRAY['17:23:15']::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:riba'), NULL::text, '145'::text, NULL::text, NULL::text[], ARRAY['17:23:15']::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:kila'), NULL::text, '148'::text, NULL::text, ARRAY['17:23:15']::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:kila'), NULL::text, '148'::text, NULL::text, ARRAY['17:23:15']::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 304) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 313) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 44);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«الربا» و«كلاهما»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «مرضات»: 5 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«مرضات»', '«مرضات» كيف جاء: يميله الكسائي وحده، والباقون بالفتح. ولا تقليل فيه لورش.', '{"fn": "fixed", "args": {"occ": [["2:207:7", "2:207:7", "مَرۡض۪اتِ"], ["2:265:6", "2:265:6", "مَرۡض۪اتِ"], ["4:114:21", "4:114:21", "مَرۡض۪اتِ"], ["60:1:32", "60:1:32", "مَرۡض۪اتِيۚ"], ["66:1:10", "66:1:10", "مَرۡض۪اتَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:marda'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مرضات»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:207:7', '2:207:7', 'مَرۡض۪اتِ'),
  ('2:265:6', '2:265:6', 'مَرۡض۪اتِ'),
  ('4:114:21', '4:114:21', 'مَرۡض۪اتِ'),
  ('60:1:32', '60:1:32', 'مَرۡض۪اتِيۚ'),
  ('66:1:10', '66:1:10', 'مَرۡض۪اتَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:marda'), NULL::text, '145'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:marda'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:marda'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:marda'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:marda'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:marda'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الفتح'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mustathna'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 299);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('2:207:7', 'مَرۡض۪اتِ'), ('2:265:6', 'مَرۡض۪اتِ'), ('4:114:21', 'مَرۡض۪اتِ'), ('60:1:32', 'مَرۡض۪اتِيۚ'), ('66:1:10', 'مَرۡض۪اتَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:marda'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 299);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«مرضات»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «رؤياي» (يوسف): 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«رؤياي» (يوسف)', '«رؤياي» في موضعي يوسف: يميله الكسائي، ويقلله أبو عمرو، ولورش الفتح والتقليل، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["12:43:20", "12:43:20", "رُءۡيٰ۪يَ"], ["12:100:12", "12:100:12", "رُءۡيٰ۪يَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya1'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رؤياي» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رؤياي» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رؤياي» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('12:43:20', '12:43:20', 'رُءۡيٰ۪يَ'),
  ('12:100:12', '12:100:12', 'رُءۡيٰ۪يَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya1'), NULL::text, '144-145'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya1'), NULL::text, '144-145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya1'), NULL::text, '144-145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya1'), NULL::text, '144-145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya1'), NULL::text, '144-145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الفتح'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 299) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 316);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:43:20', 'رُءۡيَٰيَ'), ('12:100:12', 'رُءۡيَٰيَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:fila'), NULL::text, '149'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 299) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 316);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:43:20', 'رُءۡيٰ۪يَ'), ('12:100:12', 'رُءۡيٰ۪يَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya1'), NULL::text, '144-145'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 299) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 316);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«رؤياي» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «الرؤيا» المعرّف باللام: 4 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«الرؤيا» المعرّف باللام', '«الرؤيا» المعرّف: يميله الكسائي وخلف، ويقلله أبو عمرو، ولورش الفتح والتقليل، والباقون بالفتح. وموضع الإسراء لقيه ساكن فالخلاف فيه عند الوقف عليه.', '{"fn": "fixed", "args": {"occ": [["12:43:23", "12:43:23", "لِلرُّءۡي۪ا"], ["17:60:10", "17:60:10", "ٱلرُّءۡي۪ا"], ["37:105:3", "37:105:3", "ٱلرُّءۡي۪آۚ"], ["48:27:5", "48:27:5", "ٱلرُّءۡي۪ا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الرؤيا» المعرّف باللام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الرؤيا» المعرّف باللام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الرؤيا» المعرّف باللام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الرؤيا» المعرّف باللام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('12:43:23', '12:43:23', 'لِلرُّءۡي۪ا'),
  ('17:60:10', '17:60:10', 'ٱلرُّءۡي۪ا'),
  ('37:105:3', '37:105:3', 'ٱلرُّءۡي۪آۚ'),
  ('48:27:5', '48:27:5', 'ٱلرُّءۡي۪ا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya'), NULL::text, '145'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 299) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 316) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 44);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:43:23', 'لِلرُّءۡيَا'), ('17:60:10', 'ٱلرُّءۡيَا'), ('37:105:3', 'ٱلرُّءۡيَآۚ'), ('48:27:5', 'ٱلرُّءۡيَا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:fila'), NULL::text, '149'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 299) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 316) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 44);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:43:23', 'لِلرُّءۡي۪ا'), ('17:60:10', 'ٱلرُّءۡي۪ا'), ('37:105:3', 'ٱلرُّءۡي۪آۚ'), ('48:27:5', 'ٱلرُّءۡي۪ا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ruya'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:kh'), NULL::text, '34-35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 299) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 316) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 44);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«الرؤيا» المعرّف باللام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «رؤياك» (يوسف): 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«رؤياك» (يوسف)', '«رؤياك»: يميله الدوري عن الكسائي، ويقلله أبو عمرو، ولورش الفتح والتقليل، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["12:5:5", "12:5:5", "رُءۡي۪اكَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رؤياك» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رؤياك» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رؤياك» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الدوري'), riwaya('الكسائي', 'الدوري'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('12:5:5', '12:5:5', 'رُءۡي۪اكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الفتح'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 305) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 316);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:5:5', 'رُءۡيَاكَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:fila'), NULL::text, '149'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 305) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 316);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:5:5', 'رُءۡي۪اكَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 305) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 316);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«رؤياك» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «مثواي» و«هداي» و«محياي»: 4 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«مثواي» و«هداي» و«محياي»', '«مثواي» (يوسف) و«هداي» (البقرة وطه) و«محياي» (الأنعام): يميلها الدوري عن الكسائي، ولورش الفتح والتقليل، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["2:38:11", "2:38:11", "هُد۪ايَ"], ["6:162:5", "6:162:5", "وَمَحۡي۪ايَ"], ["12:23:19", "12:23:19", "مَثۡو۪ايَۖ"], ["20:123:14", "20:123:14", "هُد۪ايَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مثواي» و«هداي» و«محياي»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مثواي» و«هداي» و«محياي»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الدوري'), riwaya('الكسائي', 'الدوري'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مثواي» و«هداي» و«محياي»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الدوري'), riwaya('الكسائي', 'الدوري'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:38:11', '2:38:11', 'هُد۪ايَ'),
  ('6:162:5', '6:162:5', 'وَمَحۡي۪ايَ'),
  ('12:23:19', '12:23:19', 'مَثۡو۪ايَۖ'),
  ('20:123:14', '20:123:14', 'هُد۪ايَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الفتح'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 305) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('2:38:11', 'هُدَايَ'), ('6:162:5', 'وَمَحۡيَايَ'), ('12:23:19', 'مَثۡوَايَۖ'), ('20:123:14', 'هُدَايَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 305) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('2:38:11', 'هُد۪ايَ'), ('6:162:5', 'وَمَحۡي۪ايَ'), ('12:23:19', 'مَثۡو۪ايَۖ'), ('20:123:14', 'هُد۪ايَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri'), NULL::text, '145'::text, NULL::text, ARRAY['12:23:19']::text[], NULL::text[]),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'), NULL::text, '145'::text, NULL::text, NULL::text[], ARRAY['12:23:19']::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 305) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«مثواي» و«هداي» و«محياي»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «مشكاة» (النور): 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«مشكاة» (النور)', '«كمشكاة»: يميله الدوري عن الكسائي، والباقون بالفتح. ولا تقليل فيه لورش.', '{"fn": "fixed", "args": {"occ": [["24:35:7", "24:35:7", "كَمِشۡك۪وٰةࣲ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مشكاة» (النور)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الدوري'), riwaya('الكسائي', 'الدوري'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('24:35:7', '24:35:7', 'كَمِشۡك۪وٰةࣲ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'), NULL::text, '145'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الفتح'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mustathna'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 305);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('24:35:7', 'كَمِشۡك۪وٰةࣲ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:duri2'), NULL::text, '145'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 305);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«مشكاة» (النور)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «الجار» و«جبارين»: 4 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«الجار» و«جبارين»', '«الجار» في موضعي النساء و«جبارين» في المائدة والشعراء: يميلهما الدوري عن الكسائي، ولورش الفتح والتقليل، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["4:36:13", "4:36:13", "وَٱلۡج۪ارِ"], ["4:36:16", "4:36:16", "وَٱلۡج۪ارِ"], ["5:22:6", "5:22:6", "جَبّ۪ارِينَ"], ["26:130:4", "26:130:4", "جَبّ۪ارِينَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الجار» و«جبارين»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«الجار» و«جبارين»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الدوري'), riwaya('الكسائي', 'الدوري'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('4:36:13', '4:36:13', 'وَٱلۡج۪ارِ'),
  ('4:36:16', '4:36:16', 'وَٱلۡج۪ارِ'),
  ('5:22:6', '5:22:6', 'جَبّ۪ارِينَ'),
  ('26:130:4', '26:130:4', 'جَبّ۪ارِينَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb'), NULL::text, '152'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb'), NULL::text, '152'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb'), NULL::text, '152'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb'), NULL::text, '152'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb'), NULL::text, '152'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb'), NULL::text, '152'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb'), NULL::text, '152'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الفتح'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb_w'), NULL::text, '153'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 324) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 325);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('4:36:13', 'وَٱلۡجَارِ'), ('4:36:16', 'وَٱلۡجَارِ'), ('5:22:6', 'جَبَّارِينَ'), ('26:130:4', 'جَبَّارِينَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb_w'), NULL::text, '153'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 324) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 325);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('4:36:13', 'وَٱلۡج۪ارِ'), ('4:36:16', 'وَٱلۡج۪ارِ'), ('5:22:6', 'جَبّ۪ارِينَ'), ('26:130:4', 'جَبّ۪ارِينَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:jabb'), NULL::text, '152'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 324) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 325);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«الجار» و«جبارين»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «ضعافا» (النساء): 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«ضعافا» (النساء)', '«ضعافا»: يميله خلف عن حمزة، وخلاد بخلف عنه، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["4:9:8", "4:9:8", "ضِعٰ۪فًا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«ضعافا» (النساء)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), riwaya('حمزة', 'خلف'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«ضعافا» (النساء)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلاد'), riwaya('حمزة', 'خلاد'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('4:9:8', '4:9:8', 'ضِعٰ۪فًا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'), NULL::text, '154'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bb1'), NULL::text, '34'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 329) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 330) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 43);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('4:9:8', 'ضِعٰ۪فًا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:difaf'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 329) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 330) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 43);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«ضعافا» (النساء)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «آتيك» (النمل): 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«آتيك» (النمل)', '«آتيك» في موضعي النمل: يميله خلف عن حمزة، وخلاد بخلف عنه، وخلف في اختياره، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["27:39:6", "27:39:6", "ء۪اتِيكَ"], ["27:40:8", "27:40:8", "ء۪اتِيكَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«آتيك» (النمل)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), riwaya('حمزة', 'خلف'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«آتيك» (النمل)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلاد'), riwaya('حمزة', 'خلاد'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«آتيك» (النمل)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('27:39:6', '27:39:6', 'ء۪اتِيكَ'),
  ('27:40:8', '27:40:8', 'ء۪اتِيكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'), NULL::text, '154'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'), NULL::text, '154'::text, 'الخلف من قول الناظم (قوّلا بخلف)'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 329) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 330);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('27:39:6', 'ء۪اتِيكَ'), ('27:40:8', 'ء۪اتِيكَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'), NULL::text, '154'::text, 'لم تذكره عبارة الوافي، وهو من قول الناظم (بخلف ضممناه) فالضاد رمز خلف'::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:atik'), NULL::text, '154'::text, 'الخلف من قول الناظم (قوّلا بخلف)'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 329) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 330);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«آتيك» (النمل)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «مشارب» و«آنية» و«عابد» و«عابدون»: 5 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«مشارب» و«آنية» و«عابد» و«عابدون»', '«مشارب» (يس) و«آنية» (الغاشية) و«عابدون» و«عابد» (الكافرون): يميلها هشام، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["36:73:4", "36:73:4", "وَمَش۪ارِبُۚ"], ["88:5:4", "88:5:4", "ء۪انِيَةࣲ"], ["109:3:3", "109:3:3", "عٰ۪بِدُونَ"], ["109:4:3", "109:4:3", "ع۪ابِدࣱ"], ["109:5:3", "109:5:3", "عٰ۪بِدُونَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mash'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مشارب» و«آنية» و«عابد» و«عابدون»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مشارب» و«آنية» و«عابد» و«عابدون»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مشارب» و«آنية» و«عابد» و«عابدون»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('36:73:4', '36:73:4', 'وَمَش۪ارِبُۚ'),
  ('88:5:4', '88:5:4', 'ء۪انِيَةࣲ'),
  ('109:3:3', '109:3:3', 'عٰ۪بِدُونَ'),
  ('109:4:3', '109:4:3', 'ع۪ابِدࣱ'),
  ('109:5:3', '109:5:3', 'عٰ۪بِدُونَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mash'), NULL::text, '154'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mash'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mash'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mash'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mash'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mash'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mash'), NULL::text, '154'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الفتح'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 330) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 331);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('36:73:4', 'وَمَش۪ارِبُۚ'), ('88:5:4', 'ء۪انِيَةࣲ'), ('109:3:3', 'عٰ۪بِدُونَ'), ('109:4:3', 'ع۪ابِدࣱ'), ('109:5:3', 'عٰ۪بِدُونَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mash'), NULL::text, '154'::text, NULL::text, ARRAY['36:73:4']::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:aniya'), NULL::text, '154'::text, NULL::text, ARRAY['88:5:4']::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:abid'), NULL::text, '154'::text, NULL::text, ARRAY['109:3:3', '109:4:3', '109:5:3']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 330) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 331);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«مشارب» و«آنية» و«عابد» و«عابدون»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «المحراب» المنصوب و«عمران» و«إكراههن» و«الإكرام»: 8 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«المحراب» المنصوب و«عمران» و«إكراههن» و«الإكرام»', '«المحراب» المنصوب (آل عمران وص) و«عمران» و«إكراههن» و«الإكرام»: لابن ذكوان الفتح والإمالة، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["3:33:9", "3:33:9", "عِمۡرٰ۪نَ"], ["3:35:4", "3:35:4", "عِمۡرٰ۪نَ"], ["3:37:14", "3:37:14", "ٱلۡمِحۡر۪ابَ"], ["24:33:46", "24:33:46", "إِكۡرٰ۪هِهِنَّ"], ["38:21:7", "38:21:7", "ٱلۡمِحۡر۪ابَ"], ["55:27:6", "55:27:6", "وَٱلۡإِكۡر۪امِ"], ["55:78:6", "55:78:6", "وَٱلۡإِكۡر۪امِ"], ["66:12:3", "66:12:3", "عِمۡرٰ۪نَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«المحراب» المنصوب و«عمران» و«إكراههن» و«الإكرام»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('3:33:9', '3:33:9', 'عِمۡرٰ۪نَ'),
  ('3:35:4', '3:35:4', 'عِمۡرٰ۪نَ'),
  ('3:37:14', '3:37:14', 'ٱلۡمِحۡر۪ابَ'),
  ('24:33:46', '24:33:46', 'إِكۡرٰ۪هِهِنَّ'),
  ('38:21:7', '38:21:7', 'ٱلۡمِحۡر۪ابَ'),
  ('55:27:6', '55:27:6', 'وَٱلۡإِكۡر۪امِ'),
  ('55:78:6', '55:78:6', 'وَٱلۡإِكۡر۪امِ'),
  ('66:12:3', '66:12:3', 'عِمۡرٰ۪نَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'), NULL::text, '154-155'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'), NULL::text, '154-155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'), NULL::text, '154-155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'), NULL::text, '154-155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'), NULL::text, '154-155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'), NULL::text, '154-155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'), NULL::text, '154-155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الفتح'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'), NULL::text, '154-155'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 332) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 333);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('3:33:9', 'عِمۡرٰ۪نَ'), ('3:35:4', 'عِمۡرٰ۪نَ'), ('3:37:14', 'ٱلۡمِحۡر۪ابَ'), ('24:33:46', 'إِكۡرٰ۪هِهِنَّ'), ('38:21:7', 'ٱلۡمِحۡر۪ابَ'), ('55:27:6', 'وَٱلۡإِكۡر۪امِ'), ('55:78:6', 'وَٱلۡإِكۡر۪امِ'), ('66:12:3', 'عِمۡرٰ۪نَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:ibndh'), NULL::text, '154-155'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 332) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 333);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«المحراب» المنصوب و«عمران» و«إكراههن» و«الإكرام»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «المحراب» المجرور: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«المحراب» المجرور', '«المحراب» المجرور (آل عمران ومريم): يميله ابن ذكوان بلا خلاف، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["3:39:7", "3:39:7", "ٱلۡمِحۡر۪ابِ"], ["19:11:5", "19:11:5", "ٱلۡمِحۡر۪ابِ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mihrab'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«المحراب» المجرور' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('3:39:7', '3:39:7', 'ٱلۡمِحۡر۪ابِ'),
  ('19:11:5', '19:11:5', 'ٱلۡمِحۡر۪ابِ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mihrab'), NULL::text, '155'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mihrab'), NULL::text, '155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mihrab'), NULL::text, '155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mihrab'), NULL::text, '155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mihrab'), NULL::text, '155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mihrab'), NULL::text, '155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mihrab'), NULL::text, '155'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الفتح'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 332) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 333);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('3:39:7', 'ٱلۡمِحۡر۪ابِ'), ('19:11:5', 'ٱلۡمِحۡر۪ابِ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:mihrab'), NULL::text, '155'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 332) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 333);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«المحراب» المجرور' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «التوراة»: 18 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«التوراة»', '«التوراة» حيث وقع: يميله أبو عمرو وابن ذكوان والكسائي وخلف، ويقلله حمزة وورش، ولقالون الفتح والتقليل، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["3:3:10", "3:3:10", "ٱلتَّوۡر۪ىٰةَ"], ["3:48:4", "3:48:4", "وَٱلتَّوۡر۪ىٰةَ"], ["3:50:6", "3:50:6", "ٱلتَّوۡر۪ىٰةِ"], ["3:65:9", "3:65:9", "ٱلتَّوۡر۪ىٰةُ"], ["3:93:17", "3:93:17", "ٱلتَّوۡر۪ىٰةُۚ"], ["3:93:20", "3:93:20", "بِٱلتَّوۡر۪ىٰةِ"], ["5:43:4", "5:43:4", "ٱلتَّوۡر۪ىٰةُ"], ["5:44:3", "5:44:3", "ٱلتَّوۡر۪ىٰةَ"], ["5:46:12", "5:46:12", "ٱلتَّوۡر۪ىٰةِۖ"], ["5:46:23", "5:46:23", "ٱلتَّوۡر۪ىٰةِ"], ["5:66:4", "5:66:4", "ٱلتَّوۡر۪ىٰةَ"], ["5:68:9", "5:68:9", "ٱلتَّوۡر۪ىٰةَ"], ["5:110:25", "5:110:25", "وَٱلتَّوۡر۪ىٰةَ"], ["7:157:11", "7:157:11", "ٱلتَّوۡر۪ىٰةِ"], ["9:111:21", "9:111:21", "ٱلتَّوۡر۪ىٰةِ"], ["48:29:28", "48:29:28", "ٱلتَّوۡر۪ىٰةِۚ"], ["61:6:17", "61:6:17", "ٱلتَّوۡر۪ىٰةِ"], ["62:5:4", "62:5:4", "ٱلتَّوۡر۪ىٰةَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«التوراة»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«التوراة»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«التوراة»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«التوراة»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«التوراة»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«التوراة»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«التوراة»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('3:3:10', '3:3:10', 'ٱلتَّوۡر۪ىٰةَ'),
  ('3:48:4', '3:48:4', 'وَٱلتَّوۡر۪ىٰةَ'),
  ('3:50:6', '3:50:6', 'ٱلتَّوۡر۪ىٰةِ'),
  ('3:65:9', '3:65:9', 'ٱلتَّوۡر۪ىٰةُ'),
  ('3:93:17', '3:93:17', 'ٱلتَّوۡر۪ىٰةُۚ'),
  ('3:93:20', '3:93:20', 'بِٱلتَّوۡر۪ىٰةِ'),
  ('5:43:4', '5:43:4', 'ٱلتَّوۡر۪ىٰةُ'),
  ('5:44:3', '5:44:3', 'ٱلتَّوۡر۪ىٰةَ'),
  ('5:46:12', '5:46:12', 'ٱلتَّوۡر۪ىٰةِۖ'),
  ('5:46:23', '5:46:23', 'ٱلتَّوۡر۪ىٰةِ'),
  ('5:66:4', '5:66:4', 'ٱلتَّوۡر۪ىٰةَ'),
  ('5:68:9', '5:68:9', 'ٱلتَّوۡر۪ىٰةَ'),
  ('5:110:25', '5:110:25', 'وَٱلتَّوۡر۪ىٰةَ'),
  ('7:157:11', '7:157:11', 'ٱلتَّوۡر۪ىٰةِ'),
  ('9:111:21', '9:111:21', 'ٱلتَّوۡر۪ىٰةِ'),
  ('48:29:28', '48:29:28', 'ٱلتَّوۡر۪ىٰةِۚ'),
  ('61:6:17', '61:6:17', 'ٱلتَّوۡر۪ىٰةِ'),
  ('62:5:4', '62:5:4', 'ٱلتَّوۡر۪ىٰةَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr3'), NULL::text, '230'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr3'), NULL::text, '230'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr3'), NULL::text, '230'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr3'), NULL::text, '230'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 546) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 44);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('3:3:10', 'ٱلتَّوۡرَىٰةَ'), ('3:48:4', 'وَٱلتَّوۡرَىٰةَ'), ('3:50:6', 'ٱلتَّوۡرَىٰةِ'), ('3:65:9', 'ٱلتَّوۡرَىٰةُ'), ('3:93:17', 'ٱلتَّوۡرَىٰةُۚ'), ('3:93:20', 'بِٱلتَّوۡرَىٰةِ'), ('5:43:4', 'ٱلتَّوۡرَىٰةُ'), ('5:44:3', 'ٱلتَّوۡرَىٰةَ'), ('5:46:12', 'ٱلتَّوۡرَىٰةِۖ'), ('5:46:23', 'ٱلتَّوۡرَىٰةِ'), ('5:66:4', 'ٱلتَّوۡرَىٰةَ'), ('5:68:9', 'ٱلتَّوۡرَىٰةَ'), ('5:110:25', 'وَٱلتَّوۡرَىٰةَ'), ('7:157:11', 'ٱلتَّوۡرَىٰةِ'), ('9:111:21', 'ٱلتَّوۡرَىٰةِ'), ('48:29:28', 'ٱلتَّوۡرَىٰةِۚ'), ('61:6:17', 'ٱلتَّوۡرَىٰةِ'), ('62:5:4', 'ٱلتَّوۡرَىٰةَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr2'), NULL::text, '230'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr2'), NULL::text, '230'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr3'), NULL::text, '230'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 546) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 44);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('3:3:10', 'ٱلتَّوۡر۪ىٰةَ'), ('3:48:4', 'وَٱلتَّوۡر۪ىٰةَ'), ('3:50:6', 'ٱلتَّوۡر۪ىٰةِ'), ('3:65:9', 'ٱلتَّوۡر۪ىٰةُ'), ('3:93:17', 'ٱلتَّوۡر۪ىٰةُۚ'), ('3:93:20', 'بِٱلتَّوۡر۪ىٰةِ'), ('5:43:4', 'ٱلتَّوۡر۪ىٰةُ'), ('5:44:3', 'ٱلتَّوۡر۪ىٰةَ'), ('5:46:12', 'ٱلتَّوۡر۪ىٰةِۖ'), ('5:46:23', 'ٱلتَّوۡر۪ىٰةِ'), ('5:66:4', 'ٱلتَّوۡر۪ىٰةَ'), ('5:68:9', 'ٱلتَّوۡر۪ىٰةَ'), ('5:110:25', 'وَٱلتَّوۡر۪ىٰةَ'), ('7:157:11', 'ٱلتَّوۡر۪ىٰةِ'), ('9:111:21', 'ٱلتَّوۡر۪ىٰةِ'), ('48:29:28', 'ٱلتَّوۡر۪ىٰةِۚ'), ('61:6:17', 'ٱلتَّوۡر۪ىٰةِ'), ('62:5:4', 'ٱلتَّوۡر۪ىٰةَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr'), NULL::text, '230'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr'), NULL::text, '230'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tawr'), NULL::text, '230'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:kh'), NULL::text, '34-35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 546) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 44);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«التوراة»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «أدراك» و«أدراكم»: 14 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«أدراك» و«أدراكم»', '«أدراك» و«أدراكم» حيث وقعا: يميلهما أبو عمرو وشعبة وحمزة والكسائي وخلف، ولابن ذكوان الفتح والإمالة، ويقللهما ورش، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["10:16:9", "10:16:9", "أَدۡر۪ىٰكُم"], ["69:3:2", "69:3:2", "أَدۡر۪ىٰكَ"], ["74:27:2", "74:27:2", "أَدۡر۪ىٰكَ"], ["77:14:2", "77:14:2", "أَدۡر۪ىٰكَ"], ["82:17:2", "82:17:2", "أَدۡر۪ىٰكَ"], ["82:18:3", "82:18:3", "أَدۡر۪ىٰكَ"], ["83:8:2", "83:8:2", "أَدۡر۪ىٰكَ"], ["83:19:2", "83:19:2", "أَدۡر۪ىٰكَ"], ["86:2:2", "86:2:2", "أَدۡر۪ىٰكَ"], ["90:12:2", "90:12:2", "أَدۡر۪ىٰكَ"], ["97:2:2", "97:2:2", "أَدۡر۪ىٰكَ"], ["101:3:2", "101:3:2", "أَدۡر۪ىٰكَ"], ["101:10:2", "101:10:2", "أَدۡر۪ىٰكَ"], ["104:5:2", "104:5:2", "أَدۡر۪ىٰكَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:adra'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«أدراك» و«أدراكم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«أدراك» و«أدراكم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«أدراك» و«أدراكم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«أدراك» و«أدراكم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«أدراك» و«أدراكم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«أدراك» و«أدراكم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«أدراك» و«أدراكم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('10:16:9', '10:16:9', 'أَدۡر۪ىٰكُم'),
  ('69:3:2', '69:3:2', 'أَدۡر۪ىٰكَ'),
  ('74:27:2', '74:27:2', 'أَدۡر۪ىٰكَ'),
  ('77:14:2', '77:14:2', 'أَدۡر۪ىٰكَ'),
  ('82:17:2', '82:17:2', 'أَدۡر۪ىٰكَ'),
  ('82:18:3', '82:18:3', 'أَدۡر۪ىٰكَ'),
  ('83:8:2', '83:8:2', 'أَدۡر۪ىٰكَ'),
  ('83:19:2', '83:19:2', 'أَدۡر۪ىٰكَ'),
  ('86:2:2', '86:2:2', 'أَدۡر۪ىٰكَ'),
  ('90:12:2', '90:12:2', 'أَدۡر۪ىٰكَ'),
  ('97:2:2', '97:2:2', 'أَدۡر۪ىٰكَ'),
  ('101:3:2', '101:3:2', 'أَدۡر۪ىٰكَ'),
  ('101:10:2', '101:10:2', 'أَدۡر۪ىٰكَ'),
  ('104:5:2', '104:5:2', 'أَدۡر۪ىٰكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:adra2'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 740) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('10:16:9', 'أَدۡرَىٰكُم'), ('69:3:2', 'أَدۡرَىٰكَ'), ('74:27:2', 'أَدۡرَىٰكَ'), ('77:14:2', 'أَدۡرَىٰكَ'), ('82:17:2', 'أَدۡرَىٰكَ'), ('82:18:3', 'أَدۡرَىٰكَ'), ('83:8:2', 'أَدۡرَىٰكَ'), ('83:19:2', 'أَدۡرَىٰكَ'), ('86:2:2', 'أَدۡرَىٰكَ'), ('90:12:2', 'أَدۡرَىٰكَ'), ('97:2:2', 'أَدۡرَىٰكَ'), ('101:3:2', 'أَدۡرَىٰكَ'), ('101:10:2', 'أَدۡرَىٰكَ'), ('104:5:2', 'أَدۡرَىٰكَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:thura'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 740) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('10:16:9', 'أَدۡر۪ىٰكُم'), ('69:3:2', 'أَدۡر۪ىٰكَ'), ('74:27:2', 'أَدۡر۪ىٰكَ'), ('77:14:2', 'أَدۡر۪ىٰكَ'), ('82:17:2', 'أَدۡر۪ىٰكَ'), ('82:18:3', 'أَدۡر۪ىٰكَ'), ('83:8:2', 'أَدۡر۪ىٰكَ'), ('83:19:2', 'أَدۡر۪ىٰكَ'), ('86:2:2', 'أَدۡر۪ىٰكَ'), ('90:12:2', 'أَدۡر۪ىٰكَ'), ('97:2:2', 'أَدۡر۪ىٰكَ'), ('101:3:2', 'أَدۡر۪ىٰكَ'), ('101:10:2', 'أَدۡر۪ىٰكَ'), ('104:5:2', 'أَدۡر۪ىٰكَ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:adra'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:adra'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:adra'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:adra'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:adra2'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 740) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«أدراك» و«أدراكم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «رأى» قبل متحرك غير ضمير: 7 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«رأى» قبل متحرك غير ضمير', '«رأى» قبل متحرك ليس بضمير: يميل الراء والهمزة ابن ذكوان وشعبة وحمزة والكسائي وخلف، ويميل الهمزة وحدها أبو عمرو، ويقللهما ورش، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["6:76:5", "6:76:5", "ر۪ء۪ا"], ["11:70:2", "11:70:2", "ر۪ء۪آ"], ["12:24:8", "12:24:8", "رّ۪ء۪ا"], ["12:28:2", "12:28:2", "ر۪ء۪ا"], ["20:10:2", "20:10:2", "ر۪ء۪ا"], ["53:11:5", "53:11:5", "ر۪أ۪ىٰٓ"], ["53:18:2", "53:18:2", "ر۪أ۪ىٰ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل متحرك غير ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل متحرك غير ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل متحرك غير ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل متحرك غير ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل متحرك غير ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل متحرك غير ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل متحرك غير ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('6:76:5', '6:76:5', 'ر۪ء۪ا'),
  ('11:70:2', '11:70:2', 'ر۪ء۪آ'),
  ('12:24:8', '12:24:8', 'رّ۪ء۪ا'),
  ('12:28:2', '12:28:2', 'ر۪ء۪ا'),
  ('20:10:2', '20:10:2', 'ر۪ء۪ا'),
  ('53:11:5', '53:11:5', 'ر۪أ۪ىٰٓ'),
  ('53:18:2', '53:18:2', 'ر۪أ۪ىٰ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 646) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 647);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('6:76:5', 'رَءَا'), ('11:70:2', 'رَءَآ'), ('12:24:8', 'رَّءَا'), ('12:28:2', 'رَءَا'), ('20:10:2', 'رَءَا'), ('53:11:5', 'رَأَىٰٓ'), ('53:18:2', 'رَأَىٰ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_w'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 646) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 647);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('6:76:5', 'رَء۪ا'), ('11:70:2', 'رَء۪آ'), ('12:24:8', 'رَّء۪ا'), ('12:28:2', 'رَء۪ا'), ('20:10:2', 'رَء۪ا'), ('53:11:5', 'رَأ۪ىٰٓ'), ('53:18:2', 'رَأ۪ىٰ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الهمزة وحدها' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_aa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 646) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 647);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('6:76:5', 'ر۪ء۪ا'), ('11:70:2', 'ر۪ء۪آ'), ('12:24:8', 'رّ۪ء۪ا'), ('12:28:2', 'ر۪ء۪ا'), ('20:10:2', 'ر۪ء۪ا'), ('53:11:5', 'ر۪أ۪ىٰٓ'), ('53:18:2', 'ر۪أ۪ىٰ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الراء والهمزة' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 646) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 647);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«رأى» قبل متحرك غير ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «رأى» قبل ضمير: 9 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«رأى» قبل ضمير', '«رآك» و«رآه» و«رآها»: يميل الراء والهمزة شعبة وحمزة والكسائي وخلف، وابن ذكوان بخلف عنه، ويميل الهمزة وحدها أبو عمرو، ويقللهما ورش، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["21:36:2", "21:36:2", "ر۪ء۪اكَ"], ["27:10:4", "27:10:4", "ر۪ء۪اهَا"], ["27:40:16", "27:40:16", "ر۪ء۪اهُ"], ["28:31:5", "28:31:5", "ر۪ء۪اهَا"], ["35:8:6", "35:8:6", "فَر۪ء۪اهُ"], ["37:55:2", "37:55:2", "فَر۪ء۪اهُ"], ["53:13:2", "53:13:2", "ر۪ء۪اهُ"], ["81:23:2", "81:23:2", "ر۪ء۪اهُ"], ["96:7:2", "96:7:2", "رّ۪ء۪اهُ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('21:36:2', '21:36:2', 'ر۪ء۪اكَ'),
  ('27:10:4', '27:10:4', 'ر۪ء۪اهَا'),
  ('27:40:16', '27:40:16', 'ر۪ء۪اهُ'),
  ('28:31:5', '28:31:5', 'ر۪ء۪اهَا'),
  ('35:8:6', '35:8:6', 'فَر۪ء۪اهُ'),
  ('37:55:2', '37:55:2', 'فَر۪ء۪اهُ'),
  ('53:13:2', '53:13:2', 'ر۪ء۪اهُ'),
  ('81:23:2', '81:23:2', 'ر۪ء۪اهُ'),
  ('96:7:2', '96:7:2', 'رّ۪ء۪اهُ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_dh'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 646) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 647);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('21:36:2', 'رَءَاكَ'), ('27:10:4', 'رَءَاهَا'), ('27:40:16', 'رَءَاهُ'), ('28:31:5', 'رَءَاهَا'), ('35:8:6', 'فَرَءَاهُ'), ('37:55:2', 'فَرَءَاهُ'), ('53:13:2', 'رَءَاهُ'), ('81:23:2', 'رَءَاهُ'), ('96:7:2', 'رَّءَاهُ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_w'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 646) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 647);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('21:36:2', 'رَء۪اكَ'), ('27:10:4', 'رَء۪اهَا'), ('27:40:16', 'رَء۪اهُ'), ('28:31:5', 'رَء۪اهَا'), ('35:8:6', 'فَرَء۪اهُ'), ('37:55:2', 'فَرَء۪اهُ'), ('53:13:2', 'رَء۪اهُ'), ('81:23:2', 'رَء۪اهُ'), ('96:7:2', 'رَّء۪اهُ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الهمزة وحدها' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_aa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 646) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 647);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('21:36:2', 'ر۪ء۪اكَ'), ('27:10:4', 'ر۪ء۪اهَا'), ('27:40:16', 'ر۪ء۪اهُ'), ('28:31:5', 'ر۪ء۪اهَا'), ('35:8:6', 'فَر۪ء۪اهُ'), ('37:55:2', 'فَر۪ء۪اهُ'), ('53:13:2', 'ر۪ء۪اهُ'), ('81:23:2', 'ر۪ء۪اهُ'), ('96:7:2', 'رّ۪ء۪اهُ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الراء والهمزة' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_dh'), NULL::text, '260'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 646) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 647);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«رأى» قبل ضمير' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «رأى» قبل ساكن: 6 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«رأى» قبل ساكن', '«رأى» قبل ساكن: يميل الراء وحدها وصلًا شعبة وحمزة وخلف، والباقون بالفتح. فإذا وُقف عليه فحكمه حكم «رأى» قبل المتحرك: يميل الراء والهمزة ابن ذكوان وشعبة وحمزة والكسائي وخلف، والهمزةَ وحدها أبو عمرو، ويقللهما ورش.', '{"fn": "fixed", "args": {"occ": [["6:77:2", "6:77:2", "ر۪ءَا"], ["6:78:2", "6:78:2", "ر۪ءَا"], ["16:85:2", "16:85:2", "ر۪ءَا"], ["16:86:2", "16:86:2", "ر۪ءَا"], ["18:53:1", "18:53:1", "وَر۪ءَا"], ["33:22:2", "33:22:2", "ر۪ءَا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_s'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ساكن' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ساكن' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«رأى» قبل ساكن' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('6:77:2', '6:77:2', 'ر۪ءَا'),
  ('6:78:2', '6:78:2', 'ر۪ءَا'),
  ('16:85:2', '16:85:2', 'ر۪ءَا'),
  ('16:86:2', '16:86:2', 'ر۪ءَا'),
  ('18:53:1', '18:53:1', 'وَر۪ءَا'),
  ('33:22:2', '33:22:2', 'ر۪ءَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_s'), NULL::text, '261'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_s'), NULL::text, '261'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_s'), NULL::text, '261'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_s'), NULL::text, '261'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_q'), NULL::text, '261'::text, 'وصلًا، ويميل الراء والهمزة وقفًا'::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_q'), NULL::text, '261'::text, 'وصلًا، ويميل الراء والهمزة وقفًا'::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_q'), NULL::text, '261'::text, 'وصلًا، ويميل الهمزة وقفًا'::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_q'), NULL::text, '261'::text, 'وصلًا، ويقللهما وقفًا'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 648) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 649);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('6:77:2', 'ر۪ءَا'), ('6:78:2', 'ر۪ءَا'), ('16:85:2', 'ر۪ءَا'), ('16:86:2', 'ر۪ءَا'), ('18:53:1', 'وَر۪ءَا'), ('33:22:2', 'ر۪ءَا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الراء وصلًا' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_s'), NULL::text, '261'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:raa_s'), NULL::text, '261'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 648) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 649);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«رأى» قبل ساكن' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «نأى» (الإسراء وفصلت): 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«نأى» (الإسراء وفصلت)', '«نأى»: يميل النون والهمزة خلف عن حمزة والكسائي وخلف في اختياره، ويميل الهمزة وحدها خلاد في الموضعين وشعبة في الإسراء، ولورش في الهمزة الفتح والتقليل، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["17:83:6", "17:83:6", "وَن۪ـ۪ٔا"], ["41:51:6", "41:51:6", "وَن۪ـ۪ٔا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«نأى» (الإسراء وفصلت)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«نأى» (الإسراء وفصلت)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلاد'), riwaya('حمزة', 'خلاد'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«نأى» (الإسراء وفصلت)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«نأى» (الإسراء وفصلت)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), riwaya('حمزة', 'خلف'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«نأى» (الإسراء وفصلت)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«نأى» (الإسراء وفصلت)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('17:83:6', '17:83:6', 'وَن۪ـ۪ٔا'),
  ('41:51:6', '41:51:6', 'وَن۪ـ۪ٔا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, NULL::text, ARRAY['41:51:6']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 312) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('17:83:6', 'وَنَـَٔا'), ('41:51:6', 'وَنَـَٔا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 312) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('17:83:6', 'وَنَـ۪ٔا'), ('41:51:6', 'وَنَـ۪ٔا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الهمزة وحدها' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('خلاد'), riwaya('حمزة', 'خلاد'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, NULL::text, ARRAY['17:83:6']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 312) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('17:83:6', 'وَن۪ـ۪ٔا'), ('41:51:6', 'وَن۪ـ۪ٔا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في النون والهمزة' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:naa'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 312) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«نأى» (الإسراء وفصلت)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «تراءى الجمعان» (الشعراء): 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«تراءى الجمعان» (الشعراء)', '«تراءى» في الشعراء: يميل الراء مع الألف بعدها حمزة وخلف وصلًا ووقفًا، فإذا وُقف عليه أمالا الهمزة أيضًا، ومعهما الكسائي في الهمزة وحدها، ولورش فيها الفتح والتقليل. والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["26:61:2", "26:61:2", "تَرٰ۪ٓءَا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:taraa'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«تراءى الجمعان» (الشعراء)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«تراءى الجمعان» (الشعراء)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('26:61:2', '26:61:2', 'تَرٰ۪ٓءَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:taraa'), NULL::text, '146-147'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:taraa'), NULL::text, '146-147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:taraa'), NULL::text, '146-147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:taraa'), NULL::text, '146-147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:taraa'), NULL::text, '146-147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:taraa'), NULL::text, '146-147'::text, 'وصلًا، ويميل الهمزة وقفًا'::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh'), NULL::text, '148'::text, 'وصلًا، وله في الهمزة وقفًا الفتح والتقليل'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 310);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('26:61:2', 'تَرٰ۪ٓءَا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الراء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:taraa'), NULL::text, '146-147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 310);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«تراءى الجمعان» (الشعراء)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «مجراها» (هود): 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«مجراها» (هود)', '«مجراها»: يميله حفص وأبو عمرو وحمزة والكسائي وخلف، ويقلله ورش، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["11:41:6", "11:41:6", "مَجۡرٜىٰهَا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:majra'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مجراها» (هود)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مجراها» (هود)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مجراها» (هود)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مجراها» (هود)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مجراها» (هود)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مجراها» (هود)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«مجراها» (هود)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('11:41:6', '11:41:6', 'مَجۡرٜىٰهَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:majra'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:baadra'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:baadra'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:baadra'), NULL::text, '147'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 311) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('11:41:6', 'مُجۡرَىٰهَا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 311) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('11:41:6', 'مُجۡرَىٰهَا')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:warsh_ra'), NULL::text, '149'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 311) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«مجراها» (هود)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «يا بشرى» (يوسف): 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«يا بشرى» (يوسف)', '«يا بشراي»: يميله حمزة والكسائي وخلف، ويقلله ورش، ولأبي عمرو الفتح (وهو المقدَّم) والتقليل والإمالة، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["12:19:8", "12:19:8", "يَٰبُشۡر۪ىٰ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«يا بشرى» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«يا بشرى» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«يا بشرى» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«يا بشرى» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«يا بشرى» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«يا بشرى» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('12:19:8', '12:19:8', 'يَٰبُشۡر۪ىٰ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, 'وهو المقدَّم'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 775) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 776);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:19:8', 'يَٰبُشۡرَىٰ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 775) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 776);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('12:19:8', 'يَٰبُشۡر۪ىٰ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bushra'), NULL::text, '294-295'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 775) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 776);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«يا بشرى» (يوسف)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- «تترا» (المؤمنون): 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), '«تترا» (المؤمنون)', '«تترا»: يميله حمزة والكسائي وخلف، ويقلله ورش، والباقون بالفتح. ومن نوّنه (ابن كثير وأبو عمرو وأبو جعفر) فلا إمالة له وصلًا.', '{"fn": "fixed", "args": {"occ": [["23:44:4", "23:44:4", "تَتۡر۪اۖ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tatra'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«تترا» (المؤمنون)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«تترا» (المؤمنون)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«تترا» (المؤمنون)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = '«تترا» (المؤمنون)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('23:44:4', '23:44:4', 'تَتۡر۪اۖ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tatra'), NULL::text, '157'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tatra'), NULL::text, '157'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tatra'), NULL::text, '157'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tatra'), NULL::text, '157'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tatra'), NULL::text, '157'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 311) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('23:44:4', 'تَتۡرَاۖ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tatra'), NULL::text, '157'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 311) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('23:44:4', 'تَتۡر۪اۖ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tatra'), NULL::text, '157'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:tatra'), NULL::text, '157'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 311) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 314);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = '«تترا» (المؤمنون)' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الراء من «الر» و«المر»: 6 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'الراء من «الر» و«المر»', 'الراء في فواتح يونس وهود ويوسف والرعد وإبراهيم والحجر: يميلها أبو عمرو وابن عامر وشعبة وحمزة والكسائي وخلف، ويقللها ورش، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["10:1:1", "10:1:1", "الٓر۪ۚ"], ["11:1:1", "11:1:1", "الٓر۪ۚ"], ["12:1:1", "12:1:1", "الٓر۪ۚ"], ["13:1:1", "13:1:1", "الٓمٓر۪ۚ"], ["14:1:1", "14:1:1", "الٓر۪ۚ"], ["15:1:1", "15:1:1", "الٓر۪ۚ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ra'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الراء من «الر» و«المر»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الراء من «الر» و«المر»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الراء من «الر» و«المر»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الراء من «الر» و«المر»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الراء من «الر» و«المر»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الراء من «الر» و«المر»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الراء من «الر» و«المر»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('10:1:1', '10:1:1', 'الٓر۪ۚ'),
  ('11:1:1', '11:1:1', 'الٓر۪ۚ'),
  ('12:1:1', '12:1:1', 'الٓر۪ۚ'),
  ('13:1:1', '13:1:1', 'الٓمٓر۪ۚ'),
  ('14:1:1', '14:1:1', 'الٓر۪ۚ'),
  ('15:1:1', '15:1:1', 'الٓر۪ۚ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('10:1:1', 'الٓرۚ'), ('11:1:1', 'الٓرۚ'), ('12:1:1', 'الٓرۚ'), ('13:1:1', 'الٓمٓرۚ'), ('14:1:1', 'الٓرۚ'), ('15:1:1', 'الٓرۚ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:thura'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('10:1:1', 'الٓر۪ۚ'), ('11:1:1', 'الٓر۪ۚ'), ('12:1:1', 'الٓر۪ۚ'), ('13:1:1', 'الٓمٓر۪ۚ'), ('14:1:1', 'الٓر۪ۚ'), ('15:1:1', 'الٓر۪ۚ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ra'), NULL::text, '284'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ra'), NULL::text, '284'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ra'), NULL::text, '284'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ra'), NULL::text, '284'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ra'), NULL::text, '284'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الراء من «الر» و«المر»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الهاء والياء من «كهيعص»: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'الهاء والياء من «كهيعص»', '«كهيعص»: يميل الهاء والياء شعبة والكسائي، ويميل الهاء وحدها أبو عمرو، والياء وحدها ابن عامر وحمزة وخلف، ويقللهما ورش، والباقون بفتحهما.', '{"fn": "fixed", "args": {"occ": [["19:1:1", "19:1:1", "كٓه۪ي۪عٓصٓ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ya'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهاء والياء من «كهيعص»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهاء والياء من «كهيعص»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهاء والياء من «كهيعص»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهاء والياء من «كهيعص»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهاء والياء من «كهيعص»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهاء والياء من «كهيعص»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الهاء والياء من «كهيعص»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('19:1:1', '19:1:1', 'كٓه۪ي۪عٓصٓ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_naf'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 739) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('19:1:1', 'كٓهيعٓصٓ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_naf'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 739) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('19:1:1', 'كٓه۪يعٓصٓ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الهاء وحدها' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ha'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 739) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('19:1:1', 'كٓهي۪عٓصٓ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الياء وحدها' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ya'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ya'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 739) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('19:1:1', 'كٓه۪ي۪عٓصٓ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الهاء والياء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ya'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ya'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 739) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الهاء والياء من «كهيعص»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الطاء والهاء من «طه»: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'الطاء والهاء من «طه»', '«طه»: يميل الطاء والهاء شعبة وحمزة والكسائي وخلف، ويميل الهاء وحدها ورش وأبو عمرو، والباقون بفتحهما. ولا يميل ورش إمالة كبرى إلا هاء «طه».', '{"fn": "fixed", "args": {"occ": [["20:1:1", "20:1:1", "ط۪ه۪"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء والهاء من «طه»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء والهاء من «طه»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء والهاء من «طه»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء والهاء من «طه»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء والهاء من «طه»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء والهاء من «طه»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('20:1:1', '20:1:1', 'ط۪ه۪');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 739) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 740);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('20:1:1', 'طه۪')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الهاء وحدها' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_taha'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_taha'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 739) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 740);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('20:1:1', 'ط۪ه۪')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى في الطاء والهاء' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'), NULL::text, '284-285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'), NULL::text, '284-285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'), NULL::text, '284-285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 739) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 740);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الطاء والهاء من «طه»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الطاء من «طسم» و«طس»: 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'الطاء من «طسم» و«طس»', 'الطاء من «طسم» (الشعراء والقصص) و«طس» (النمل): يميلها شعبة وحمزة والكسائي وخلف، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["26:1:1", "26:1:1", "ط۪سٓمٓ"], ["27:1:1", "27:1:1", "ط۪سٓۚ"], ["28:1:1", "28:1:1", "ط۪سٓمٓ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء من «طسم» و«طس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء من «طسم» و«طس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء من «طسم» و«طس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الطاء من «طسم» و«طس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('26:1:1', '26:1:1', 'ط۪سٓمٓ'),
  ('27:1:1', '27:1:1', 'ط۪سٓۚ'),
  ('28:1:1', '28:1:1', 'ط۪سٓمٓ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('26:1:1', 'ط۪سٓمٓ'), ('27:1:1', 'ط۪سٓۚ'), ('28:1:1', 'ط۪سٓمٓ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'), NULL::text, '284-285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'), NULL::text, '284-285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'), NULL::text, '284-285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الطاء من «طسم» و«طس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الياء من «يس»: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'الياء من «يس»', 'الياء من «يس»: يميلها شعبة وحمزة والكسائي وخلف وروح، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["36:1:1", "36:1:1", "ي۪سٓ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الياء من «يس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الياء من «يس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الياء من «يس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الياء من «يس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('روح'), riwaya('يعقوب', 'روح'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الياء من «يس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('36:1:1', '36:1:1', 'ي۪سٓ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 45);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('36:1:1', 'ي۪سٓ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'), NULL::text, '284-285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'), NULL::text, '284-285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_ta'), NULL::text, '284-285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:rawh'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 738) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 45);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الياء من «يس»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- الحاء من «حم»: 7 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), 'الحاء من «حم»', 'الحاء من «حم» في السور السبع: يميلها ابن ذكوان وشعبة وحمزة والكسائي وخلف، ويقللها ورش وأبو عمرو، والباقون بالفتح.', '{"fn": "fixed", "args": {"occ": [["40:1:1", "40:1:1", "ح۪مٓ"], ["41:1:1", "41:1:1", "ح۪مٓ"], ["42:1:1", "42:1:1", "ح۪مٓ"], ["43:1:1", "43:1:1", "ح۪مٓ"], ["44:1:1", "44:1:1", "ح۪مٓ"], ["45:1:1", "45:1:1", "ح۪مٓ"], ["46:1:1", "46:1:1", "ح۪مٓ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_hm'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الحاء من «حم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الحاء من «حم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الحاء من «حم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الحاء من «حم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الحاء من «حم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الحاء من «حم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'الحاء من «حم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('40:1:1', '40:1:1', 'ح۪مٓ'),
  ('41:1:1', '41:1:1', 'ح۪مٓ'),
  ('42:1:1', '42:1:1', 'ح۪مٓ'),
  ('43:1:1', '43:1:1', 'ح۪مٓ'),
  ('44:1:1', '44:1:1', 'ح۪مٓ'),
  ('45:1:1', '45:1:1', 'ح۪مٓ'),
  ('46:1:1', '46:1:1', 'ح۪مٓ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'الفتح والإمالة وبين اللفظين', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), true, 'بالفتح' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, 'ومن لم يُذكر في الإمالة والتقليل فهو على الفتح'::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_rest'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b1'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:b2'), NULL::text, '35'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 740) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('40:1:1', 'حمٓ'), ('41:1:1', 'حمٓ'), ('42:1:1', 'حمٓ'), ('43:1:1', 'حمٓ'), ('44:1:1', 'حمٓ'), ('45:1:1', 'حمٓ'), ('46:1:1', 'حمٓ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالتقليل (بين اللفظين)' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_hm2'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_hm2'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 740) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, COALESCE((SELECT x.f FROM (VALUES ('40:1:1', 'ح۪مٓ'), ('41:1:1', 'ح۪مٓ'), ('42:1:1', 'ح۪مٓ'), ('43:1:1', 'ح۪مٓ'), ('44:1:1', 'ح۪مٓ'), ('45:1:1', 'ح۪مٓ'), ('46:1:1', 'ح۪مٓ')) x(k, f) WHERE x.k = o.k1), o.t), 'usul', (SELECT id FROM abwab WHERE name = 'الفتح والإمالة وبين اللفظين'), false, 'بالإمالة الكبرى' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_hm'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_hm'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_hm'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:f_hm'), NULL::text, '285'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '724_imala_huruf:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة، الإمالة'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 740) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 741);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'الحاء من «حم»' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '724_imala_huruf:%';
