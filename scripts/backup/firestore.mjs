// نسخة احتياطية من Firestore لمثابة (حسابات القراء وإعداداتهم وفوائدهم وبلاغاتهم): تمرّ على كل المجموعات
// والمجموعات الفرعية، وتكتبها ملف JSON واحدًا. يشغّلها سير .github/workflows/firestore-backup.yml كل ليلة،
// ثم يشفّر الملف قبل حفظه، لأن المستودع عام. الاستعادة: scripts/backup/README.md.
// الاستعمال: GOOGLE_APPLICATION_CREDENTIALS=sa.json node scripts/backup/firestore.mjs out.json
import { initializeApp, applicationDefault } from 'firebase-admin/app';
import { getFirestore, Timestamp } from 'firebase-admin/firestore';
import { writeFileSync } from 'node:fs';

const out = process.argv[2] ?? 'firestore-backup.json';
initializeApp({ credential: applicationDefault(), projectId: process.env.PROJECT ?? 'mathaba-78f48' });
const db = getFirestore();

// القيم الخاصة تُحفظ بنوعها لتُستعاد كما هي
const enc = (v) => v instanceof Timestamp ? { __ts: [v.seconds, v.nanoseconds] }
  : Array.isArray(v) ? v.map(enc)
  : v && typeof v === 'object' && v.constructor === Object ? Object.fromEntries(Object.entries(v).map(([k, x]) => [k, enc(x)]))
  : v;

let n = 0;
async function dump(cols) {
  const res = {};
  for (const c of cols) {
    const docs = {};
    for (const ref of await c.listDocuments()) {
      const snap = await ref.get();
      const sub = await ref.listCollections();
      docs[ref.id] = { data: snap.exists ? enc(snap.data()) : null, ...(sub.length ? { sub: await dump(sub) } : {}) };
      n++;
    }
    res[c.id] = docs;
  }
  return res;
}

const data = { project: db.projectId ?? 'mathaba-78f48', at: new Date().toISOString(), collections: await dump(await db.listCollections()) };
writeFileSync(out, JSON.stringify(data));
console.log(`${n} مستند ← ${out}`);
