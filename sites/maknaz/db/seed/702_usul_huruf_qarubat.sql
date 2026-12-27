-- مولَّد بـ scripts/gen_usul.py من data/usul/702_huruf_qarubat.json — لا يُحرَّر يدويًا
-- حروف قربت مخارجها على الشاطبية والدرة
-- كل السجلات «مسودة» حتى تُراجع.
SET search_path = maknaz, quran, public;

INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '135', 'المعنى: أدغم الباء المجزومة في الفاء خلاد والكسائي وأبو عمرو، وقد وقع ذلك في القرآن في خمسة مواضع', '702_huruf_qarubat:w1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '135', 'إلا أنه اختلف عن خلاد في هذا الموضع فروي عنه فيه الإظهار والإدغام. وهذا معنى قوله: (وخيّر في يتب قاصدا ولا) وباقي القراء يقرءون بالإظهار في جميع المواضع.', '702_huruf_qarubat:w2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '135', 'ثم أخبر أن أبا الحارث عن الكسائي قرأ بإدغام اللام في الذال في لفظ يَفْعَلُ ذلِكَ مجزوم اللام حيث وقع في القرآن الكريم.', '702_huruf_qarubat:w3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '136', 'وباقي القراء على الإظهار في المواضع الستة.', '702_huruf_qarubat:w4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '136', 'ثم ذكر أن الكسائي أدغم الفاء في الباء في: إِنْ نَشَأْ نَخْسِفْ بِهِمُ الْأَرْضَ في سبأ. والباقون بالإظهار.', '702_huruf_qarubat:w5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '136', 'المعنى: أدغم حمزة والكسائي وأبو عمرو الذال في التاء في كلمتين: الأولى عُذْتُ في وَإِنِّي عُذْتُ بِرَبِّي وَرَبِّكُمْ في غافر والدخان، الثانية فَنَبَذْتُها في طه.', '702_huruf_qarubat:w6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '136', 'وأدغم أبو عمرو وهشام وحمزة والكسائي الثاء في التاء في لفظ أُورِثْتُمُوها في الأعراف والزخرف.', '702_huruf_qarubat:w7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '136', 'وأدغم الدوري عن أبي عمرو بخلف عنه والسوسى بلا خلاف الراء المجزومة في اللام نحو: وَاصْبِرْ لِحُكْمِ رَبِّكَ، نَغْفِرْ لَكُمْ. وقرأ الباقون بالإظهار في كل ما تقدم وهو الوجه الثاني للدورى في الراء المجزومة.', '702_huruf_qarubat:w8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '136', 'أمر ﵁ بإظهار نون يس عند واو وَالْقُرْآنِ الْحَكِيمِ، ونون ن عند واو وَالْقَلَمِ لحفص وحمزة وابن كثير وأبي عمرو وقالون.', '702_huruf_qarubat:w9');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '136-137', 'ثم ذكر أن في ن وَالْقَلَمِ الخلف عن ورش فله فيه الإظهار والإدغام فيكون له الإدغام قولا واحدا في يس وَالْقُرْآنِ وله الوجهان في ن وَالْقَلَمِ. وقرأ الباقون بالإدغام في اللفظين.', '702_huruf_qarubat:w10');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '137', 'ثم بين أن (حرمىّ نصر) وهم: نافع وابن كثير وعاصم أظهروا الدال عند الذال في كهيعص أول مريم، والدال عند الثاء في يُرِدْ ثَوابَ في الموضعين بآل عمران، والثاء عند التاء في لَبِثْتَ وما تصرف منه إفرادا وجمعا في القرآن الكريم نحو: كَمْ لَبِثْتُمْ. وقرأ الباقون بالإدغام في كل ما ذكر.', '702_huruf_qarubat:w11');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '137', 'ثم بين أن حمزة قرأ بإظهار النون عند الميم في طسم أولى الشعراء والقصص. وقرأ غيره بإدغام النون في الميم.', '702_huruf_qarubat:w12');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '137', 'وقرأ حفص وابن كثير بإظهار الذال عند التاء في اتَّخَذْتُمُ جمعا كهذا المثال أو فردا نحو: لَئِنِ اتَّخَذْتَ إِلهَاً غَيْرِي.', '702_huruf_qarubat:w13');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '137', 'وكذا في أَخَذْتُمْ. كيف وقع، سواء كانت التاء فيه ضمير جمع كهذا المثال، وَأَخَذْتُمْ عَلى ذلِكُمْ إِصْرِي. أم ضمير فرد نحو: فَأَخَذَتْهُمُ، ثُمَّ أَخَذْتُ الَّذِينَ كَفَرُوا وقرأ الباقون بالإدغام.', '702_huruf_qarubat:w14');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '137', 'ثم بين أن البزى وقالون وخلادا قرءوا بخلف عنهم بإظهار الباء عند الميم في ارْكَبْ مَعَنا في هود. فيكون لكل منهم الإظهار والإدغام، وقرأ ابن عامر وخلف وورش بالإظهار قولا واحدا. وقرأ الباقون بالإدغام قولا واحدا وهم قنبل وأبو عمرو وعاصم والكسائي.', '702_huruf_qarubat:w15');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'الوافي'), NULL, '137', 'ثم ذكر أن هشاما وابن كثير وورشا أظهروا الثاء عند الذال في يَلْهَثْ ذلِكَ بالأعراف. وأن قالون ذو خلف فله فيها الإظهار والإدغام. وقرأ الباقون وهم أبو عمرو وابن ذكوان وعاصم وحمزة والكسائي بالإدغام قولا واحدا.', '702_huruf_qarubat:w16');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '31-32', 'يعنى أن مرموز حاء حوّلا وهو يعقوب قرأ بإظهار لام هل عند التاء فى ﴿هل ترى﴾ فى الملك والحاقة، وإظهار الباء المجزومة عند التاء. وإظهار الباء المجزومة عند الفاء فى المواضع الخمسة، وهى - أو يغلب فسوف - وإن تعذب فعذب. قال اذهب فمن، قال اذهب فإن، ومن لم يتب فأولئك. وإظهار الذال عند التاء فى ﴿فنبذتها﴾ بطه، وإظهار الراء المجزومة عند اللام نحو، ﴿وإلا تغفر لى، واصبر لحكم﴾ وإظهار الدال المهملة عند الثاء المثلثة فى - ﴿ومن يرد ثواب﴾ معاً - بآل عمران وعند الذال من ﴿كهيعص ذكر﴾ كعاصم وموافقيه.', '702_huruf_qarubat:y1');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '32', 'يعنى أن مرموز طاء طلا وهو رويس قرأ بإظهار باب ﴿أخذتم، واتخذتم﴾ كيف جاءا جمعاً وإفراداً كحفص وابن كثير.', '702_huruf_qarubat:y2');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '32', 'يعنى أن مرموزى حاء حم وفاء فد وهما يعقوب وخلف قرآ بإظهار الثاء عند التاء من ﴿أورثتموها﴾ بالأعراف والزخرف كنافع ومن وافقه', '702_huruf_qarubat:y3');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '32', 'الضمير فى عنهما عائد على يعقوب وخلف يعنى أنهما قرآ بإظهار الثاء عند التاء من - لبثت - كيف جاء نحو: ﴿لبثتم، ولبثت﴾ كنافع ومن معه', '702_huruf_qarubat:y4');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '32', 'يعنى أن مرموز همزة أب وهو أبو جعفر قرأ بإدغام ﴿لبثت، ولبثتم﴾ حيث وقعا وكيف أتيا، وبإدغام الذال فى التاء من ﴿عذت﴾ فى غافر والدخان كأبى عمرو وموافقيه.', '702_huruf_qarubat:y5');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '33', 'ذا اسم إشارة عائد إلى القريب وهو عذت يعنى أن مرموز حاء حلا وهو يعقوب قرأ بإظهار ﴿عذت﴾ فى الموضعين عكس قراءة أبى جعفر', '702_huruf_qarubat:y6');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '33', 'يعنى أن مرموزى فاء فدا وحاء حط وهما خلف ويعقوب قرآ بإدغام النون فى الواو من - ﴿يس والقرءان، ن والقلم﴾ كالكسائى ومن معه', '702_huruf_qarubat:y7');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '33', 'يعنى أن مرموز فاء فز وهو خلف قرأ بإدغام النون فى الميم من - طسم - فى الشعراء والقصص كغير حمزة.', '702_huruf_qarubat:y8');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '33', 'يعنى أن مرموز همزة أذ وهو أبو جعفر قرأ بإظهار الثاء عند الذال من ﴿يلهث ذلك﴾ بالأعراف بلا خلاف كورش ومن معه', '702_huruf_qarubat:y9');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '33', 'يعنى أن مرموزى فاء فشا وهمزة ألا وهما خلف وأبو جعفر قرآ بإظهار الباء عند الميم من ﴿اركب معنا﴾ بهود كابن عامر ومن وافقه', '702_huruf_qarubat:y10');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), NULL, '10-11', 'أى إن خالف واحد من هؤلاء الثلاثة أصله فى الحروف المختلف فيها ذكره مع ترجمته ورمزه أو صريحه، وإن لم يخالفه بأن اتفق معه فى الترجمة أهمل ذكره وأحال إلى ما ذكر لأصله فى الشاطبية مثلاً إن خالف أبو جعفر نافعاً ذكره، وإن اتفق معه أهمل ذكره.', '702_huruf_qarubat:bahja_asl');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '82', '" الصغير " أو يغلب فسوف للبصري وخلاد والكسائي. يدرككم للجميع.', '702_huruf_qarubat:bd_ghalab');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '264', '" يس والقرآن " سكت أبو جعفر على يا وسين سكتة لطيفة من غير تنفس، ولا يخفى أنه يلزم من السكت على نون يس إظهارها. وقرأ ورش والشامي وشعبة والكسائي ويعقوب وخلف في اختياره بإدغام النون في الواو مع الغنة والباقون بإظهارها، ولا يخفى نقل والقرآن لابن كثير في الحالين ولحمزة في الوقف.', '702_huruf_qarubat:bd_yasin');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '325', '" ن والقلم " سكت أبو جعفر على نون سكتة لطيفة من غير تنفس ويلزم منه الإظهار وأدغم نون " ن " في واو والقلم مع الغنة ابن عامر وشعبة والكسائي ويعقوب وخلف في اختياره وورش بخلف عنه وأظهرها غيرهم وهو الوجه الثاني لورش.', '702_huruf_qarubat:bd_nun');
INSERT INTO source_texts (source_id, volume, page, text, notes) VALUES ((SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), '1', '239', '" طسم " سكت أبو جعفر على طاوسين وميم ويلزم من السكت على سين إظهار نونها وعدم إدغامها في ميم.', '702_huruf_qarubat:bd_tasim2');
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 277, 'وَإِدْغَامُ بَاءِ الْجَزْمِ فِي الْفَاءِ قَدْ رَسَا', 'حَمِيداً وَخَيِّرْ فِي يَتُبْ قاَصِداً وَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 39, 'وَهَلْ بَلْ فَتىً هَلْ مَعْ تَرَى وَلِبَا بِفَا', 'نَبَذْتُ وَكَاغْفِرْ لِي يُرِدْ صَادَ حُوِّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 265, 'إِدْغَامُ بَاءِ الْجَزْمِ فِى الْفَا لِيْ قَلاَ', 'خُلْفُهُمَا رُمْ حُزْ يُعَذِّبْ مَنْ حَلاَ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 278, 'وَمَعْ جَزْمِهِ يَفْعَلْ بِذَلِكَ سَلَّمُوا', 'وَنَخْسِفْ بِهِمْ رَاعَوْا وَشَذَّا تَثَقُّلاً', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 266, 'رَوَى وَخُلْفٌ فِى دَوًا بِنْ وَلِرَا', 'فِى اللاَّمِ طِبْ خُلفٌ يَدٍ يَفْعَلْ سَرَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 279, 'وَعُذْتُ عَلَى إِدْغَامِهِ وَنَبَذْتُهاَ', 'شَوَاهِدُ حَمَّادٍ وَأُورِثْتُمُوا حَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 40, 'أَخَذْتُ طُلُ اُوْرِثْتُمْ حِمىً فِدْ لَبِثْتُ عَنْـ', 'ـهُمَا وَادَّغِمْ مَعْ عُذْتُ أُبْ ذَا اِعْكِسَنْ حَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 267, 'نَخْسِفْ بِهِمْ رُبًا وَفِى ارْكَبْ رُضْ حِمَا', 'وَالخُلْفُ دِنْ بِي نَلْ قُوًى عُذْتُ لُمَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 268, 'خُلْفٌ شَفَا حُزْ ثِقْ وَصَادَ ذِكْرُ مَعْ', 'يُرِدْ شَفَا كَمْ حُطْ نَبَذْتُ حُزْ لُمَعْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 280, 'لَهُ شَرْعُهُ وَالرَّاءُ جَزْماً بِلاَمِهاَ', 'كَوَاصْبِرْ لِحُكْمِ طالَ بِالْخُلْفِ يَذْبُلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 269, 'خُلْفٌ شَفَا أُورِثْتُمُو رِضىً لَجَا', 'حُزْ مِثْلَ خُلْفٍ وَلَبِثْتُ كَيْفَ جَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 281, 'وَيَاسِيْنَ أَظْهِرْ عنْ فَتًى حَقُّهُ بَدَا', 'وَنُونَ وَفيهِ الْخُلْفُ عَنْ وَرْشِهِمْ خَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الدرة'), 41, 'وَيَاسِيْنَ نُوْنَ اَدْغِمْ فِدًا حُطْ وَسِيْنَ مِيْـ', 'ـمَ فُزْ يَلْهَثَ اَظْهِرْ أُدْ وَفِي ارْكَبْ فَشَا أَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 270, 'حُطْ كَمْ ثَنَا رِضىً وَيَس رَوَى', 'ظَعْنٌ لِوًى وَالْخُلْفُ مِزْ نَلْ إِذْ هوَى', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 271, 'كَنُونَ لاَ قَالُونَ يَلْهَثْ أَظْهِرِ', 'حِرْمٍ لَهُمْ نَالَ خَلاَفُهُم وُرِيْ', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 282, 'وَحِرْمِيُّ نَصْرٍ صَادَ مَرْيَمَ مَنْ يُرِدْ', 'ثَوَابَ لَبِثْتَ الْفَرْدَ وَالجَمْعَ وَصَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 283, 'وَطاسِيْنَ عِنْدَ الْمِيْمِ فَازَ اتَّخَذْتُمُ', 'أَخَذْتُمْ وَفِي الإِفْرَادِ عاشَرَ دَغْفَلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الطيبة'), 272, 'وَفى أَخَذْتُ وَاتَّخَذْتُ عَنْ دَرَى', 'وَالْخُلْفُ غِثْ طَس مِيْمٍ فِدْ ثَرَى', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 284, 'وَفِي ارْكَبْ هُدَى بَرٍّ قَرِيبٍ بِخُلْفِهِمْ', 'كَمَا ضاَعَ جاَ يَلْهَثْ لَهُ دَارِ جُهَّلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;
INSERT INTO matn_verses (source_id, verse_no, sadr, ajuz, rumuz) VALUES ((SELECT id FROM sources WHERE short_title = 'الشاطبية'), 285, 'وَقَالُونُ ذُو خُلْفٍ وَفِي الْبَقَرَهْ فَقُلْ', 'يُعَذِّبْ دَنَا بِالْخُلْفِ جَوْداً وَمُوبِلَا', NULL) ON CONFLICT (source_id, verse_no) DO NOTHING;

-- إدغام الباء المجزومة في الفاء: 5 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الباء المجزومة في الفاء', 'يدغم الباء المجزومة في الفاء في المواضع الخمسة أبو عمرو والكسائي وخلاد (وله الوجهان في «يتب» بالحجرات)، ويظهرها الباقون.', '{"fn": "fixed", "args": {"occ": [["4:74:17", "4:74:18", "يَغۡلِب فَّسَوۡفَ"], ["13:5:2", "13:5:3", "تَعۡجَب فَّعَجَبࣱ"], ["17:63:2", "17:63:3", "ٱذۡهَب فَّمَن"], ["20:97:2", "20:97:3", "فَٱذۡهَب فَّإِنَّ"], ["49:11:36", "49:11:37", "يَتُب فَّأُوْلَٰٓئِكَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w1'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلاد'), riwaya('حمزة', 'خلاد'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلاد'), riwaya('حمزة', 'خلاد'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('4:74:17', '4:74:18', 'يَغۡلِب فَّسَوۡفَ'),
  ('13:5:2', '13:5:3', 'تَعۡجَب فَّعَجَبࣱ'),
  ('17:63:2', '17:63:3', 'ٱذۡهَب فَّمَن'),
  ('20:97:2', '20:97:3', 'فَٱذۡهَب فَّإِنَّ'),
  ('49:11:36', '49:11:37', 'يَتُب فَّأُوْلَٰٓئِكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w2'), NULL::text, '135'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w2'), NULL::text, '135'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w2'), NULL::text, '135'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w2'), NULL::text, '135'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w2'), NULL::text, '135'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w2'), NULL::text, '135'::text, NULL::text, ARRAY['49:11:36']::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y1'), NULL::text, '31-32'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الإظهار'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bd_ghalab'), '1'::text, '82'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 277) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 39) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 265);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w1'), NULL::text, '135'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w1'), NULL::text, '135'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w1'), NULL::text, '135'::text, NULL::text, NULL::text[], ARRAY['49:11:36']::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w2'), NULL::text, '135'::text, NULL::text, ARRAY['49:11:36']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 277) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 39) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 265);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الباء المجزومة في الفاء' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام لام يفعل المجزوم في ذال ذلك: 6 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام لام يفعل المجزوم في ذال ذلك', 'يدغم أبو الحارث عن الكسائي اللام المجزومة من «يفعل» في ذال «ذلك» في المواضع الستة، ويظهرها الباقون.', '{"fn": "fixed", "args": {"occ": [["2:231:16", "2:231:17", "يَفۡعَل ذَّٰلِكَ"], ["3:28:10", "3:28:11", "يَفۡعَل ذَّٰلِكَ"], ["4:30:2", "4:30:3", "يَفۡعَل ذَّٰلِكَ"], ["4:114:18", "4:114:19", "يَفۡعَل ذَّٰلِكَ"], ["25:68:19", "25:68:20", "يَفۡعَل ذَّٰلِكَ"], ["63:9:13", "63:9:14", "يَفۡعَل ذَّٰلِكَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w3'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام لام يفعل المجزوم في ذال ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:231:16', '2:231:17', 'يَفۡعَل ذَّٰلِكَ'),
  ('3:28:10', '3:28:11', 'يَفۡعَل ذَّٰلِكَ'),
  ('4:30:2', '4:30:3', 'يَفۡعَل ذَّٰلِكَ'),
  ('4:114:18', '4:114:19', 'يَفۡعَل ذَّٰلِكَ'),
  ('25:68:19', '25:68:20', 'يَفۡعَل ذَّٰلِكَ'),
  ('63:9:13', '63:9:14', 'يَفۡعَل ذَّٰلِكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w4'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w4'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w4'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w4'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w4'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w4'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الدوري'), riwaya('الكسائي', 'الدوري'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w4'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الإظهار'::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الإظهار'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الإظهار'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 278) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 266);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو الحارث'), riwaya('الكسائي', 'أبو الحارث'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w3'), NULL::text, '135'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 278) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 266);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام لام يفعل المجزوم في ذال ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام الذال في التاء في عذت ونبذتها: 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الذال في التاء في عذت ونبذتها', 'يدغم الذال في التاء في «عذت» (غافر والدخان) و«فنبذتها» (طه) أبو عمرو وحمزة والكسائي، ويظهرها الباقون.', '{"fn": "fixed", "args": {"occ": [["40:27:4", "40:27:4", "عُذتُّ"], ["44:20:2", "44:20:2", "عُذتُّ"], ["20:96:12", "20:96:12", "فَنَبَذتُّهَا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w6'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('40:27:4', '40:27:4', 'عُذتُّ'),
  ('44:20:2', '44:20:2', 'عُذتُّ'),
  ('20:96:12', '20:96:12', 'فَنَبَذتُّهَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y6'), NULL::text, '33'::text, NULL::text, ARRAY['40:27:4', '44:20:2']::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y1'), NULL::text, '31-32'::text, NULL::text, ARRAY['20:96:12']::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الإظهار'::text, ARRAY['20:96:12']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 279) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 39) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 40) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 267) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 268);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w6'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w6'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w6'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y5'), NULL::text, '32'::text, NULL::text, ARRAY['40:27:4', '44:20:2']::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الإدغام'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 279) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 39) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 40) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 267) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 268);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في عذت ونبذتها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام الثاء في التاء في أورثتموها: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الثاء في التاء في أورثتموها', 'يدغم الثاء في التاء في «أورثتموها» (الأعراف والزخرف) أبو عمرو وهشام وحمزة والكسائي، ويظهرها الباقون.', '{"fn": "fixed", "args": {"occ": [["7:43:33", "7:43:33", "أُورِثتُّمُوهَا"], ["43:72:4", "43:72:4", "أُورِثتُّمُوهَا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w7'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('7:43:33', '7:43:33', 'أُورِثتُّمُوهَا'),
  ('43:72:4', '43:72:4', 'أُورِثتُّمُوهَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y3'), NULL::text, '32'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y3'), NULL::text, '32'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الإظهار'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 279) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 280) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 40) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 269);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w7'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w7'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w7'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w7'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 279) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 280) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 40) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 269);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في أورثتموها' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام الراء الساكنة في اللام: 52 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الراء الساكنة في اللام', 'يدغم السوسي الراء المجزومة في اللام، وللدوري عن أبي عمرو الوجهان، ويظهرها الباقون.', '{"fn": "fixed", "args": {"occ": [["2:58:16", "2:58:17", "نَّغۡفِر لَّكُمۡ"], ["2:286:41", "2:286:42", "وَٱغۡفِر لَّنَا"], ["3:16:6", "3:16:7", "فَٱغۡفِر لَّنَا"], ["3:31:9", "3:31:10", "وَيَغۡفِر لَّكُمۡ"], ["3:147:8", "3:147:9", "ٱغۡفِر لَّنَا"], ["3:159:17", "3:159:18", "وَٱسۡتَغۡفِر لَّهُمۡ"], ["3:193:12", "3:193:13", "فَٱغۡفِر لَّنَا"], ["5:118:6", "5:118:7", "تَغۡفِر لَّهُمۡ"], ["7:23:7", "7:23:8", "تَغۡفِر لَّنَا"], ["7:149:14", "7:149:15", "وَيَغۡفِر لَّنَا"], ["7:151:3", "7:151:4", "ٱغۡفِر لِّي"], ["7:155:36", "7:155:37", "فَٱغۡفِر لَّنَا"], ["7:161:16", "7:161:17", "نَّغۡفِر لَّكُمۡ"], ["8:29:13", "8:29:14", "وَيَغۡفِر لَّكُمۡۗ"], ["8:38:6", "8:38:7", "يُغۡفَر لَّهُم"], ["8:70:20", "8:70:21", "وَيَغۡفِر لَّكُمۡۚ"], ["9:80:1", "9:80:2", "ٱسۡتَغۡفِر لَّهُمۡ"], ["9:80:5", "9:80:6", "تَسۡتَغۡفِر لَّهُمۡ"], ["9:80:8", "9:80:9", "تَسۡتَغۡفِر لَّهُمۡ"], ["11:47:14", "11:47:15", "تَغۡفِر لِّي"], ["12:97:3", "12:97:4", "ٱسۡتَغۡفِر لَّنَا"], ["14:41:2", "14:41:3", "ٱغۡفِر لِّي"], ["18:16:10", "18:16:11", "يَنشُر لَّكُمۡ"], ["19:65:7", "19:65:8", "وَٱصۡطَبِر لِّعِبَٰدَتِهِۦۚ"], ["20:26:1", "20:26:2", "وَيَسِّر لِّيٓ"], ["23:109:9", "23:109:10", "فَٱغۡفِر لَّنَا"], ["24:62:33", "24:62:34", "وَٱسۡتَغۡفِر لَّهُمُ"], ["26:86:1", "26:86:2", "وَٱغۡفِر لِّأَبِيٓ"], ["28:16:6", "28:16:7", "فَٱغۡفِر لِّي"], ["31:12:6", "31:12:7", "ٱشۡكُر لِّلَّهِۚ"], ["31:14:13", "31:14:14", "ٱشۡكُر لِّي"], ["33:71:4", "33:71:5", "وَيَغۡفِر لَّكُمۡ"], ["38:35:3", "38:35:4", "ٱغۡفِر لِّي"], ["40:7:20", "40:7:21", "فَٱغۡفِر لِّلَّذِينَ"], ["40:55:6", "40:55:7", "وَٱسۡتَغۡفِر لِّذَنۢبِكَ"], ["46:31:7", "46:31:8", "يَغۡفِر لَّكُم"], ["47:19:7", "47:19:8", "وَٱسۡتَغۡفِر لِّذَنۢبِكَ"], ["48:11:9", "48:11:10", "فَٱسۡتَغۡفِر لَّنَاۚ"], ["52:48:1", "52:48:2", "وَٱصۡبِر لِّحُكۡمِ"], ["57:28:17", "57:28:18", "وَيَغۡفِر لَّكُمۡۚ"], ["59:10:7", "59:10:8", "ٱغۡفِر لَّنَا"], ["60:5:7", "60:5:8", "وَٱغۡفِر لَّنَا"], ["60:12:32", "60:12:33", "وَٱسۡتَغۡفِر لَّهُنَّ"], ["61:12:1", "61:12:2", "يَغۡفِر لَّكُمۡ"], ["63:5:5", "63:5:6", "يَسۡتَغۡفِر لَّكُمۡ"], ["63:6:7", "63:6:8", "تَسۡتَغۡفِر لَّهُمۡ"], ["64:17:8", "64:17:9", "وَيَغۡفِر لَّكُمۡۚ"], ["66:8:39", "66:8:40", "وَٱغۡفِر لَّنَآۖ"], ["68:48:1", "68:48:2", "فَٱصۡبِر لِّحُكۡمِ"], ["71:4:1", "71:4:2", "يَغۡفِر لَّكُم"], ["71:28:2", "71:28:3", "ٱغۡفِر لِّي"], ["76:24:1", "76:24:2", "فَٱصۡبِر لِّحُكۡمِ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الراء الساكنة في اللام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('السوسي'), riwaya('أبو عمرو', 'السوسي'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الراء الساكنة في اللام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الدوري'), riwaya('أبو عمرو', 'الدوري'), true) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:58:16', '2:58:17', 'نَّغۡفِر لَّكُمۡ'),
  ('2:286:41', '2:286:42', 'وَٱغۡفِر لَّنَا'),
  ('3:16:6', '3:16:7', 'فَٱغۡفِر لَّنَا'),
  ('3:31:9', '3:31:10', 'وَيَغۡفِر لَّكُمۡ'),
  ('3:147:8', '3:147:9', 'ٱغۡفِر لَّنَا'),
  ('3:159:17', '3:159:18', 'وَٱسۡتَغۡفِر لَّهُمۡ'),
  ('3:193:12', '3:193:13', 'فَٱغۡفِر لَّنَا'),
  ('5:118:6', '5:118:7', 'تَغۡفِر لَّهُمۡ'),
  ('7:23:7', '7:23:8', 'تَغۡفِر لَّنَا'),
  ('7:149:14', '7:149:15', 'وَيَغۡفِر لَّنَا'),
  ('7:151:3', '7:151:4', 'ٱغۡفِر لِّي'),
  ('7:155:36', '7:155:37', 'فَٱغۡفِر لَّنَا'),
  ('7:161:16', '7:161:17', 'نَّغۡفِر لَّكُمۡ'),
  ('8:29:13', '8:29:14', 'وَيَغۡفِر لَّكُمۡۗ'),
  ('8:38:6', '8:38:7', 'يُغۡفَر لَّهُم'),
  ('8:70:20', '8:70:21', 'وَيَغۡفِر لَّكُمۡۚ'),
  ('9:80:1', '9:80:2', 'ٱسۡتَغۡفِر لَّهُمۡ'),
  ('9:80:5', '9:80:6', 'تَسۡتَغۡفِر لَّهُمۡ'),
  ('9:80:8', '9:80:9', 'تَسۡتَغۡفِر لَّهُمۡ'),
  ('11:47:14', '11:47:15', 'تَغۡفِر لِّي'),
  ('12:97:3', '12:97:4', 'ٱسۡتَغۡفِر لَّنَا'),
  ('14:41:2', '14:41:3', 'ٱغۡفِر لِّي'),
  ('18:16:10', '18:16:11', 'يَنشُر لَّكُمۡ'),
  ('19:65:7', '19:65:8', 'وَٱصۡطَبِر لِّعِبَٰدَتِهِۦۚ'),
  ('20:26:1', '20:26:2', 'وَيَسِّر لِّيٓ'),
  ('23:109:9', '23:109:10', 'فَٱغۡفِر لَّنَا'),
  ('24:62:33', '24:62:34', 'وَٱسۡتَغۡفِر لَّهُمُ'),
  ('26:86:1', '26:86:2', 'وَٱغۡفِر لِّأَبِيٓ'),
  ('28:16:6', '28:16:7', 'فَٱغۡفِر لِّي'),
  ('31:12:6', '31:12:7', 'ٱشۡكُر لِّلَّهِۚ'),
  ('31:14:13', '31:14:14', 'ٱشۡكُر لِّي'),
  ('33:71:4', '33:71:5', 'وَيَغۡفِر لَّكُمۡ'),
  ('38:35:3', '38:35:4', 'ٱغۡفِر لِّي'),
  ('40:7:20', '40:7:21', 'فَٱغۡفِر لِّلَّذِينَ'),
  ('40:55:6', '40:55:7', 'وَٱسۡتَغۡفِر لِّذَنۢبِكَ'),
  ('46:31:7', '46:31:8', 'يَغۡفِر لَّكُم'),
  ('47:19:7', '47:19:8', 'وَٱسۡتَغۡفِر لِّذَنۢبِكَ'),
  ('48:11:9', '48:11:10', 'فَٱسۡتَغۡفِر لَّنَاۚ'),
  ('52:48:1', '52:48:2', 'وَٱصۡبِر لِّحُكۡمِ'),
  ('57:28:17', '57:28:18', 'وَيَغۡفِر لَّكُمۡۚ'),
  ('59:10:7', '59:10:8', 'ٱغۡفِر لَّنَا'),
  ('60:5:7', '60:5:8', 'وَٱغۡفِر لَّنَا'),
  ('60:12:32', '60:12:33', 'وَٱسۡتَغۡفِر لَّهُنَّ'),
  ('61:12:1', '61:12:2', 'يَغۡفِر لَّكُمۡ'),
  ('63:5:5', '63:5:6', 'يَسۡتَغۡفِر لَّكُمۡ'),
  ('63:6:7', '63:6:8', 'تَسۡتَغۡفِر لَّهُمۡ'),
  ('64:17:8', '64:17:9', 'وَيَغۡفِر لَّكُمۡۚ'),
  ('66:8:39', '66:8:40', 'وَٱغۡفِر لَّنَآۖ'),
  ('68:48:1', '68:48:2', 'فَٱصۡبِر لِّحُكۡمِ'),
  ('71:4:1', '71:4:2', 'يَغۡفِر لَّكُم'),
  ('71:28:2', '71:28:3', 'ٱغۡفِر لِّي'),
  ('76:24:1', '76:24:2', 'فَٱصۡبِر لِّحُكۡمِ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الدوري'), riwaya('أبو عمرو', 'الدوري'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y1'), NULL::text, '31-32'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الإظهار'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الإظهار'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 280) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 39) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 266);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('السوسي'), riwaya('أبو عمرو', 'السوسي'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الدوري'), riwaya('أبو عمرو', 'الدوري'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w8'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 280) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 39) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 266);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الراء الساكنة في اللام' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام النون في الواو في يس والقرآن ون والقلم: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام النون في الواو في يس والقرآن ون والقلم', 'يظهر النون عند الواو في «يس والقرآن» و«ن والقلم» قالون وابن كثير وأبو عمرو وحمزة وحفص وأبو جعفر (مع السكت على الحرف)، ولورش الإدغام في يس والوجهان في ن، ويدغمها الباقون.', '{"fn": "fixed", "args": {"occ": [["36:1:1", "36:2:1", "يسٓ وَّٱلۡقُرۡءَانِ"], ["68:1:1", "68:1:2", "نٓ وَّٱلۡقَلَمِ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w9'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('يعقوب'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('36:1:1', '36:2:1', 'يسٓ وَّٱلۡقُرۡءَانِ'),
  ('68:1:1', '68:1:2', 'نٓ وَّٱلۡقَلَمِ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قالون'), riwaya('نافع', 'قالون'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w9'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w9'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w9'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w9'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w9'), NULL::text, '136'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w10'), NULL::text, '136-137'::text, NULL::text, ARRAY['68:1:1']::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bd_yasin'), '1'::text, '264'::text, 'مع السكت على الحرف'::text, ARRAY['36:1:1']::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bd_nun'), '1'::text, '325'::text, 'مع السكت على الحرف'::text, ARRAY['68:1:1']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 281) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 41) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 270) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 271);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w10'), NULL::text, '136-137'::text, NULL::text, ARRAY['36:1:1']::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w10'), NULL::text, '136-137'::text, NULL::text, ARRAY['68:1:1']::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w10'), NULL::text, '136-137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w10'), NULL::text, '136-137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w10'), NULL::text, '136-137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y7'), NULL::text, '33'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y7'), NULL::text, '33'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 281) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 41) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 270) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 271);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام النون في الواو في يس والقرآن ون والقلم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب: 3 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب', 'يظهر الدال عند الذال في «كهيعص ذكر» وعند الثاء في «يرد ثواب» (موضعي آل عمران) نافع وابن كثير وعاصم، ويدغمها الباقون.', '{"fn": "fixed", "args": {"occ": [["19:1:1", "19:2:1", "كٓهيعٓصٓ ذِّكۡرُ"], ["3:145:12", "3:145:13", "يُرِد ثَّوَابَ"], ["3:145:18", "3:145:19", "يُرِد ثَّوَابَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('19:1:1', '19:2:1', 'كٓهيعٓصٓ ذِّكۡرُ'),
  ('3:145:12', '3:145:13', 'يُرِد ثَّوَابَ'),
  ('3:145:18', '3:145:19', 'يُرِد ثَّوَابَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y1'), NULL::text, '31-32'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الإظهار'::text, ARRAY['3:145:12', '3:145:18']::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 282) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 39) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 268);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الإدغام'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 282) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 39) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 268);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الدال في الذال والثاء في كهيعص ذكر ويرد ثواب' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام الثاء في التاء في لبثت ولبثتم: 14 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الثاء في التاء في لبثت ولبثتم', 'يظهر الثاء عند التاء في «لبثت» وما تصرف منه نافع وابن كثير وعاصم، ويدغمها الباقون.', '{"fn": "fixed", "args": {"occ": [["2:259:25", "2:259:25", "لَبِثتَّۖ"], ["2:259:27", "2:259:27", "لَبِثتُّ"], ["2:259:34", "2:259:34", "لَّبِثتَّ"], ["10:16:12", "10:16:12", "لَبِثتُّ"], ["17:52:7", "17:52:7", "لَّبِثتُّمۡ"], ["18:19:9", "18:19:9", "لَبِثتُّمۡۖ"], ["18:19:20", "18:19:20", "لَبِثتُّمۡ"], ["20:40:25", "20:40:25", "فَلَبِثتَّ"], ["20:103:4", "20:103:4", "لَّبِثتُّمۡ"], ["20:104:10", "20:104:10", "لَّبِثتُّمۡ"], ["23:112:3", "23:112:3", "لَبِثتُّمۡ"], ["23:114:3", "23:114:3", "لَّبِثتُّمۡ"], ["26:18:6", "26:18:6", "وَلَبِثتَّ"], ["30:56:7", "30:56:7", "لَبِثتُّمۡ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:259:25', '2:259:25', 'لَبِثتَّۖ'),
  ('2:259:27', '2:259:27', 'لَبِثتُّ'),
  ('2:259:34', '2:259:34', 'لَّبِثتَّ'),
  ('10:16:12', '10:16:12', 'لَبِثتُّ'),
  ('17:52:7', '17:52:7', 'لَّبِثتُّمۡ'),
  ('18:19:9', '18:19:9', 'لَبِثتُّمۡۖ'),
  ('18:19:20', '18:19:20', 'لَبِثتُّمۡ'),
  ('20:40:25', '20:40:25', 'فَلَبِثتَّ'),
  ('20:103:4', '20:103:4', 'لَّبِثتُّمۡ'),
  ('20:104:10', '20:104:10', 'لَّبِثتُّمۡ'),
  ('23:112:3', '23:112:3', 'لَبِثتُّمۡ'),
  ('23:114:3', '23:114:3', 'لَّبِثتُّمۡ'),
  ('26:18:6', '26:18:6', 'وَلَبِثتَّ'),
  ('30:56:7', '30:56:7', 'لَبِثتُّمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y4'), NULL::text, '32'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y4'), NULL::text, '32'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 282) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 40) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 269) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 270);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w11'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y5'), NULL::text, '32'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 282) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 40) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 269) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 270);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في التاء في لبثت ولبثتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام نون سين في ميم طسم: 2 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام نون سين في ميم طسم', 'يظهر حمزة نون «سين» عند الميم في «طسم» أول الشعراء والقصص، وكذا أبو جعفر لسكته على الحروف، ويدغمها الباقون.', '{"fn": "fixed", "args": {"occ": [["26:1:1", "26:1:1", "طَا سِينۡ مِيمۡ"], ["28:1:1", "28:1:1", "طَا سِينۡ مِيمۡ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w12'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام نون سين في ميم طسم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام نون سين في ميم طسم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('26:1:1', '26:1:1', 'طَا سِينۡ مِيمۡ'),
  ('28:1:1', '28:1:1', 'طَا سِينۡ مِيمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w12'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w12'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w12'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w12'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w12'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w12'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y8'), NULL::text, '33'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الإدغام'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 283) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 41) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 272);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w12'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البدور الزاهرة'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bd_tasim2'), '1'::text, '239'::text, 'مع السكت على الحرف'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 283) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 41) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 272);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام نون سين في ميم طسم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام الذال في التاء في أخذتم واتخذتم: 17 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الذال في التاء في أخذتم واتخذتم', 'يظهر الذال عند التاء في «أخذتم» و«اتخذتم» وما تصرف منهما حفص وابن كثير، ويدغمها الباقون.', '{"fn": "fixed", "args": {"occ": [["2:51:7", "2:51:7", "ٱتَّخَذتُّمُ"], ["2:80:9", "2:80:9", "أَتَّخَذتُّمۡ"], ["2:92:6", "2:92:6", "ٱتَّخَذتُّمُ"], ["3:81:22", "3:81:22", "وَأَخَذتُّمۡ"], ["8:68:8", "8:68:8", "أَخَذتُّمۡ"], ["11:92:8", "11:92:8", "وَٱتَّخَذتُّمُوهُ"], ["13:16:9", "13:16:9", "أَفَٱتَّخَذتُّم"], ["13:32:10", "13:32:10", "أَخَذتُّهُمۡۖ"], ["22:44:8", "22:44:8", "أَخَذتُّهُمۡۖ"], ["22:48:9", "22:48:9", "أَخَذتُّهَا"], ["23:110:1", "23:110:1", "فَٱتَّخَذتُّمُوهُمۡ"], ["25:27:8", "25:27:8", "ٱتَّخَذتُّ"], ["26:29:3", "26:29:3", "ٱتَّخَذتَّ"], ["29:25:3", "29:25:3", "ٱتَّخَذتُّم"], ["35:26:2", "35:26:2", "أَخَذتُّ"], ["40:5:18", "40:5:18", "فَأَخَذتُّهُمۡۖ"], ["45:35:3", "45:35:3", "ٱتَّخَذتُّمۡ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w13'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('نافع'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو عمرو'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('شعبة'), riwaya('عاصم', 'شعبة'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('حمزة'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('الكسائي'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('روح'), riwaya('يعقوب', 'روح'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('2:51:7', '2:51:7', 'ٱتَّخَذتُّمُ'),
  ('2:80:9', '2:80:9', 'أَتَّخَذتُّمۡ'),
  ('2:92:6', '2:92:6', 'ٱتَّخَذتُّمُ'),
  ('3:81:22', '3:81:22', 'وَأَخَذتُّمۡ'),
  ('8:68:8', '8:68:8', 'أَخَذتُّمۡ'),
  ('11:92:8', '11:92:8', 'وَٱتَّخَذتُّمُوهُ'),
  ('13:16:9', '13:16:9', 'أَفَٱتَّخَذتُّم'),
  ('13:32:10', '13:32:10', 'أَخَذتُّهُمۡۖ'),
  ('22:44:8', '22:44:8', 'أَخَذتُّهُمۡۖ'),
  ('22:48:9', '22:48:9', 'أَخَذتُّهَا'),
  ('23:110:1', '23:110:1', 'فَٱتَّخَذتُّمُوهُمۡ'),
  ('25:27:8', '25:27:8', 'ٱتَّخَذتُّ'),
  ('26:29:3', '26:29:3', 'ٱتَّخَذتَّ'),
  ('29:25:3', '29:25:3', 'ٱتَّخَذتُّم'),
  ('35:26:2', '35:26:2', 'أَخَذتُّ'),
  ('40:5:18', '40:5:18', 'فَأَخَذتُّهُمۡۖ'),
  ('45:35:3', '45:35:3', 'ٱتَّخَذتُّمۡ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('حفص'), riwaya('عاصم', 'حفص'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w13'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w13'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('رويس'), riwaya('يعقوب', 'رويس'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y2'), NULL::text, '32'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 283) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 40) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 272);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('نافع'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w14'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w14'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w14'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('شعبة'), riwaya('عاصم', 'شعبة'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w14'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w14'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w14'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('روح'), riwaya('يعقوب', 'روح'), false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الإدغام'::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله نافع: الإدغام'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الإدغام'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 283) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 40) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 272);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الذال في التاء في أخذتم واتخذتم' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام الباء في الميم في اركب معنا: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الباء في الميم في اركب معنا', 'يدغم الباء في الميم في «اركب معنا» بهود قنبل وأبو عمرو وعاصم والكسائي، وللبزي وقالون وخلاد الوجهان، ويظهرها ابن عامر وخلف وورش.', '{"fn": "fixed", "args": {"occ": [["11:42:14", "11:42:15", "ٱرۡكَبۡ مَعَنَا"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن عامر'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), riwaya('حمزة', 'خلف'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('البزي'), riwaya('ابن كثير', 'البزي'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلاد'), riwaya('حمزة', 'خلاد'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('خلف'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('11:42:14', '11:42:15', 'ٱرۡكَبۡ مَعَنَا');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('قنبل'), riwaya('ابن كثير', 'قنبل'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الإدغام'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 284) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 41) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 267);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('ابن عامر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), riwaya('حمزة', 'خلف'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('البزي'), riwaya('ابن كثير', 'البزي'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلاد'), riwaya('حمزة', 'خلاد'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w15'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y10'), NULL::text, '33'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y10'), NULL::text, '33'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 284) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 41) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 267);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الباء في الميم في اركب معنا' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

-- إدغام الثاء في الذال في يلهث ذلك: 1 موضعًا
INSERT INTO usul_rules (bab_id, title, rule, conditions, source_id, source_text_id) VALUES ((SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), 'إدغام الثاء في الذال في يلهث ذلك', 'يظهر الثاء عند الذال في «يلهث ذلك» بالأعراف هشام وابن كثير وورش، ولقالون الوجهان، ويدغمها الباقون.', '{"fn": "fixed", "args": {"occ": [["7:176:20", "7:176:21", "يَلۡهَثۡ ذَٰلِكَ"]]}}', (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'));
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('هشام'), riwaya('ابن عامر', 'هشام'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ابن كثير'), NULL, false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('ورش'), riwaya('نافع', 'ورش'), false) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('قالون'), riwaya('نافع', 'قالون'), true) ON CONFLICT DO NOTHING;
INSERT INTO usul_rule_persons (rule_id, person_id, riwaya_id, with_khulf) VALUES ((SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), person('أبو جعفر'), NULL, false) ON CONFLICT DO NOTHING;
DROP TABLE IF EXISTS occ; CREATE TEMP TABLE occ (k1 text, k2 text, t text, sid bigint);
INSERT INTO occ (k1, k2, t) VALUES
  ('7:176:20', '7:176:21', 'يَلۡهَثۡ ذَٰلِكَ');
UPDATE occ SET sid = span_for_bab(k1, k2, 'حروف قربت مخارجها', 'sd');
DELETE FROM occ WHERE sid IS NULL;
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, hafs_text(o.k1, o.k2), 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), true, 'بالإدغام' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('أبو عمرو'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن ذكوان'), riwaya('ابن عامر', 'ابن ذكوان'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('عاصم'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('حمزة'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('الكسائي'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('يعقوب'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله أبو عمرو: الإدغام'::text, NULL::text[], NULL::text[]),
         (person('خلف'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:bahja_asl'), NULL::text, '10-11'::text, 'لم يذكره في الدرة فهو على أصله حمزة: الإدغام'::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 284) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 285) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 41) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 271);
WITH i AS (INSERT INTO wujuh (span_id, text, kind, bab_id, is_hafs, description) SELECT o.sid, o.t, 'usul', (SELECT id FROM abwab WHERE name = 'حروف قربت مخارجها'), false, 'بالإظهار' FROM occ o ORDER BY o.sid RETURNING id, span_id),
     a AS (INSERT INTO attributions (wajh_id, person_id, riwaya_id, grade, with_khulf, source_id, source_text_id, volume, page, notes)
       SELECT i.id, v.p, v.r, 'mutawatir', v.k, v.s, v.st, v.vol, v.pg, v.n FROM i JOIN occ o ON o.sid = i.span_id CROSS JOIN (VALUES
         (person('هشام'), riwaya('ابن عامر', 'هشام'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ابن كثير'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('ورش'), riwaya('نافع', 'ورش'), false, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('قالون'), riwaya('نافع', 'قالون'), true, (SELECT id FROM sources WHERE short_title = 'الوافي'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:w16'), NULL::text, '137'::text, NULL::text, NULL::text[], NULL::text[]),
         (person('أبو جعفر'), NULL::int, false, (SELECT id FROM sources WHERE short_title = 'البهجة المرضية'), (SELECT id FROM source_texts WHERE notes = '702_huruf_qarubat:y9'), NULL::text, '33'::text, NULL::text, NULL::text[], NULL::text[])
       ) v(p, r, k, s, st, vol, pg, n, only_k, except_k)
       WHERE (v.only_k IS NULL OR o.k1 = ANY(v.only_k)) AND (v.except_k IS NULL OR NOT o.k1 = ANY(v.except_k)))
INSERT INTO shawahid (matn_verse_id, wajh_id) SELECT mv.id, i.id FROM i JOIN matn_verses mv ON (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 284) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الشاطبية') AND mv.verse_no = 285) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الدرة') AND mv.verse_no = 41) OR (mv.source_id = (SELECT id FROM sources WHERE short_title = 'الطيبة') AND mv.verse_no = 271);
INSERT INTO rule_occurrences (rule_id, span_id) SELECT (SELECT id FROM usul_rules WHERE title = 'إدغام الثاء في الذال في يلهث ذلك' AND COALESCE(conditions->>'marja', 'sd') = 'sd'), sid FROM occ;

UPDATE source_texts SET notes = NULL WHERE notes LIKE '702_huruf_qarubat:%';
