# نسخة Firestore الاحتياطية

يصنعها كل ليلة سير `.github/workflows/firestore-backup.yml`، ويحفظها مشفّرة ٩٠ يومًا في صفحة كل تشغيل من تبويب Actions (قسم Artifacts)، ويمكن تشغيله يدويًّا من هناك أيضًا.

## الإعداد (مرة واحدة)

1. في Google Cloud Console ← IAM: أضف لحساب الخدمة الذي في السرّ `FIREBASE_SERVICE_ACCOUNT` دور **Cloud Datastore Viewer** (قراءة فقط).
2. في إعدادات المستودع ← Secrets and variables ← Actions: أضف سرًّا باسم `BACKUP_PASSPHRASE` فيه كلمة سر طويلة، واحفظها عندك؛ لا تُفتح النسخ بدونها.

## فتح نسخة

نزّل الملف من صفحة التشغيل، ثم:

```sh
gpg --decrypt mathaba-firestore-YYYY-MM-DD.json.gz.gpg | gunzip > backup.json
```

الملف: `{ project, at, collections: { <مجموعة>: { <معرّف>: { data, sub } } } }`، والتواريخ محفوظة `{"__ts": [ثوانٍ, نانو]}`، والمجموعات الفرعية (مثل `users/<uid>/data/prefs`) في `sub`.

الاستعادة تكون بمستند أو مجموعة بعينها عند الحاجة، بسكربت صغير يقرأ هذا الملف ويكتب بـ firebase-admin.
