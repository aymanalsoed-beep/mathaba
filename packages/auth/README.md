# packages/auth

الحساب الموحّد بُني على Firebase (الدخول بحساب Google)، وملفاته في `packages/mushaf/`:

- `lib/firebase-config.ts`: إعدادات المشروع. ما دامت `null` فالحسابات و«لقط» معطّلة.
- `lib/fawaid.ts`: الدخول، وإرسال ما يُلقط على الآيات، وفوائدي، والمراجعة.
- `components/Account.astro`: زر الحساب في الترويسة ونموذج «لقط».

وقواعد الحماية في `firestore.rules` في جذر المستودع.
