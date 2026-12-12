# مثابة

بوابة علوم القرآن، من مشاريع [يمن](https://aaas.sa/). واجهتها مصحف المدينة بالصفحات: ينقر القارئ أي آية فتُفتح لوحة تجمع ما في المواقع الأربعة عن هذه الآية، وفي كل قسم رابط «المزيد» إلى الآية نفسها في الموقع المتخصص.

| الموقع | علمه | الرابط |
|---|---|---|
| مرقوم | الرسم والضبط والعدّ والمصاحف والوقف والابتداء | marqum.aaas.sa |
| فسر | لغة القرآن وتفسيره | fasr.aaas.sa |
| مكنز | القراءات والتجويد والأداء والمصاحف المسجلة | maknaz.aaas.sa |
| أفنان | سائر علوم القرآن | afnan.aaas.sa |

روابط المواقع كلها في ملف واحد: `src/lib/sites.ts`. إذا انتقل موقع إلى نطاق يمن غُيّر سطره هناك فقط.

## التشغيل

```sh
npm install
npm run dev      # http://localhost:4321
npm run build    # الموقع الثابت في dist/
```

خطوط صفحات المصحف (`public/fonts/pages/p*.ttf`) لا تُحفظ هنا؛ يجلبها سير النشر من مستودع مرقوم. وللتشغيل المحلي انسخها من `data/mushaf-data/qul/fonts/page-fonts/qpc-v2-1421-604-pages/` في مرقوم.

## البنية

| المسار | المحتوى |
|---|---|
| `src/pages/صفحة/[p].astro` | المصحف بالصفحات، وفتح الآية من الرابط: `/صفحة/42/#2:255` |
| `src/components/AyahPanel.astro` | لوحة الآية: تقرأ ملفات البيانات التي ينشرها كل موقع، وما لم يتوفر يبقى رابطًا |
| `src/data/mushaf-pages.json` | صفحات مصحف المدينة (1421هـ) من بيانات QUL، منسوخة من فسر |

يُنشر على GitHub Pages عند كل دمج في `main`، والنطاق `mathaba.aaas.sa`.

## الخطوات القادمة

- أن يصدر كل موقع ملف خلاصة لكل آية (`/data/ayah/{s}.json`) تقرؤه اللوحة.
- توحيد صيغة روابط الآيات في المواقع الأربعة.

## المواقع الأربعة داخل المستودع (المرحلة 1 من الدمج)

نُقلت مستودعات المواقع الأربعة إلى `sites/` بتاريخ التزاماتها كاملًا، تمهيدًا لدمجها في تطبيق واحد. لم يتغير فيها شيء بعد، وما زالت المواقع الحية تُنشر من مستودعاتها الأصلية.

| المجلد | المستودع الأصلي |
|---|---|
| `sites/marqum/` | [marqum](https://github.com/aymanalsoed-beep/marqum) |
| `sites/fasr/` | [fasr](https://github.com/aymanalsoed-beep/fasr) |
| `sites/maknaz/` | [maknaz](https://github.com/aymanalsoed-beep/maknaz) |
| `sites/afnan/` | [afnan](https://github.com/aymanalsoed-beep/afnan) |

- ملفات المجمع وQUL الخام في مرقوم (`data/mushaf-data/`، نحو 680 م.ب، منها خطوط الصفحات) لم تُنقل، فهي تبقى في مستودع مرقوم ويجلبها البناء منه كما يفعل فسر ومثابة اليوم. وأُزيلت من تاريخ النسخة المنقولة أيضًا حتى لا يتضخم المستودع.
- سير العمل في `sites/*/.github/` لا يعمل من هنا، لأن GitHub لا يقرأ إلا `.github/` في جذر المستودع.
- خطة الدمج: [مثابة الموحّدة: جرد المواقع الأربعة وخطة الدمج](https://claude.ai/artifact/XaNPe6y7xT6ATi7X3NdkgS).

## النواة (المرحلة 2)

النواة هي قاعدة مرقوم نفسها، ومعرّف الكلمة المشترك بين الأقسام `سورة:آية:كلمة` على مصحف حفص والعدّ الكوفي (77,432 كلمة).

| الملف | المحتوى |
|---|---|
| `db/core/001_core.sql` | مخطط `core`: جدول `word_keys` (نُقل من مكنز) ودالة تحديثه، وعرض `hafs_words` بنص حفص لكل مفتاح. يُحمَّل بعد قاعدة مرقوم |
| `data/core/words.tsv` | قائمة الكلمات المرجعية: المفتاح، وموضع الكلمة في مرقوم، ورقمها في قاعدته، ونصها. يولّدها `scripts/core/export_words.sh` |
| `scripts/core/check_words.py` | يطابق كلمات مرقوم وفسر وأفنان وصفحات المصحف على النواة، ويفشل عند أي اختلاف. يعمل في كل طلب دمج (`.github/workflows/core-check.yml`) |
| `data/core/books.json` | جدول الكتب الموحّد من الأقسام الأربعة، بمفتاح كل كتاب في كل قسم. يولّده `scripts/core/build_books.py` |

```sh
createdb mathaba && pg_restore --no-owner -d mathaba sites/marqum/data/marqum.dump
psql -d mathaba -f db/core/001_core.sql
scripts/core/export_words.sh mathaba     # بعد كل تحديث لنسخة مرقوم
python3 -I scripts/core/check_words.py
python3 -I scripts/core/build_books.py
```
