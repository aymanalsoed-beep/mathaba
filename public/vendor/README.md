# مكتبات خارجية تستعملها مثابة كما هي

- `html-to-image.js`: html-to-image 1.11.11 (رخصة MIT، https://github.com/bubkoo/html-to-image)، من npm بلا تعديل. يرسم بطاقة «شارك الفائدة» صورةً في جهاز القارئ.
- `qrcode.js`: qrcode-generator 1.4.4 (رخصة MIT، Kazuhiko Arase)، من npm بلا تعديل. يرسم باركود الآية في البطاقة.

يستعملهما `public/share.js`، ولا يُحمَّلان إلا حين يفتح القارئ نافذة المشاركة.

لصنع ملفات PDF (`public/malaf/`)، ولا تُحمَّل إلا حين يطلب القارئ ملفًا:

- `harfbuzz/`: harfbuzzjs 1.6.4 (رخصة MIT، https://github.com/harfbuzz/harfbuzzjs)، من npm بلا تعديل سوى تسمية `index.mjs` باسم `index.js`. يشكّل الحروف العربية، و`harfbuzz-subset.wasm` يقتصر من الخط على الحروف المستعملة.
- `woff2-decompress.js`: woff2-encoder 2.0.0 (رخصة MIT، https://github.com/itskyedo/woff2-encoder)، من npm بلا تعديل. يفك ضغط ملفات الخطوط في جهاز القارئ.

وخطوط `public/fonts/malaf/` (أميري، وأميري قرآن، وعارف رقعة) برخصة OFL 1.1، من حزم fontsource بلا تعديل.
