// يرفع مداخل إلى «موثّق» (status: reviewed) بعد مراجعتها في وضع المراجعة (صفحة /مراجعة/).
// الاستعمال:
//   node scripts/promote.mjs ids.txt            ملف فيه المعرّفات (النص المنسوخ من شريط المراجعة كما هو)
//   node scripts/promote.mjs sabab-2-1 naskh-8-65
//   --dry   يعرض ما سيتغير ولا يكتب
// يغيّر سطر الحالة وحده في ملف المدخل، فيبقى تنسيق الملف كما هو، ثم يتحقق بقراءة الملف.
import fs from 'node:fs';
import path from 'node:path';

const args = process.argv.slice(2);
const dry = args.includes('--dry');
const want = new Set();
for (const a of args.filter((x) => x !== '--dry')) {
  const words = fs.existsSync(a) ? fs.readFileSync(a, 'utf8').split(/\s+/) : [a];
  for (const w of words) if (/^[a-z]+(-[\w.]+)+$/i.test(w)) want.add(w);
}
if (!want.size) { console.error('لا معرّفات. انظر رأس الملف.'); process.exit(1); }

const files = [];
for (const d of fs.readdirSync('content')) {
  const dir = path.join('content', d);
  if (['library', 'surahs'].includes(d) || !fs.statSync(dir).isDirectory()) continue;
  for (const f of fs.readdirSync(dir)) if (f.endsWith('.json')) files.push(path.join(dir, f));
}
const done = new Set(), already = new Set();
for (const f of files) {
  let src = fs.readFileSync(f, 'utf8');
  const before = src;
  const list = [].concat(JSON.parse(src));
  for (const e of list) {
    if (!want.has(e.id)) continue;
    if (e.status === 'reviewed') { already.add(e.id); continue; }
    // من موضع المعرّف إلى أول "status" بعده، بشرط ألا يقع بينهما معرّف مدخل آخر
    const key = `"id": "${e.id}"`;
    const i = src.indexOf(key);
    const j = src.indexOf('"status": "draft"', i);
    const between = src.slice(i + key.length, j);
    if (i < 0 || j < 0 || /"id": "/.test(between)) { console.error(`تعذّر تحديد حالة ${e.id} في ${f}`); continue; }
    src = src.slice(0, j) + '"status": "reviewed"' + src.slice(j + '"status": "draft"'.length);
    done.add(e.id);
  }
  if (src !== before) {
    const check = [].concat(JSON.parse(src)); // يتحقق أن الملف ما زال JSON صحيحًا وأن الحالة تغيرت حيث أريد
    for (const e of check) if (done.has(e.id) && e.status !== 'reviewed') throw new Error(`لم تتغير حالة ${e.id}`);
    if (!dry) fs.writeFileSync(f, src);
  }
}
const missing = [...want].filter((x) => !done.has(x) && !already.has(x));
console.log(`${dry ? '(تجربة) ' : ''}رُفع إلى «موثّق»: ${done.size}${already.size ? `، وكان موثّقًا من قبل: ${already.size}` : ''}${missing.length ? `، ولم يوجد: ${missing.join(' ')}` : ''}`);
