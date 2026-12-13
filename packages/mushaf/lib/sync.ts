// مزامنة الإعدادات والمحفوظات مع الحساب.
// كل ما يحفظه الموقع في المتصفح بمفاتيح مثابة وأقسامها (الطراز والخط والعلامات وآخر موضع وخطط تعاهد والمحفوظات…)
// يُنسخ إلى المستند users/{uid}/data/prefs، فيجده صاحبه على أي جهاز يدخل منه.
// لكل مفتاح وقت آخر تغيير، وعند الدخول يُؤخذ الأحدث من الطرفين مفتاحًا مفتاحًا.
import { doc, getDoc, setDoc, type Firestore } from 'firebase/firestore/lite';

const SYNCED = /^(mathaba-|taahud\.|fasr-|afnan-|maknaz\.)/;
const LOCAL_ONLY = new Set(['mathaba-email', 'mathaba-sync-meta', 'mathaba-sync-at']); // ما لا معنى لنقله بين الأجهزة
const META = 'mathaba-sync-meta';
type Item = { v: string; t: number };

const synced = (k: string | null): k is string => !!k && SYNCED.test(k) && !LOCAL_ONLY.has(k);
const readMeta = (): Record<string, number> => { try { return JSON.parse(localStorage.getItem(META) || '{}'); } catch { return {}; } };
const raw = { set: Storage.prototype.setItem, remove: Storage.prototype.removeItem };
const writeMeta = (m: Record<string, number>) => raw.set.call(localStorage, META, JSON.stringify(m));

let push: (() => void) | null = null;
let timer = 0;
const touch = (k: string) => {
  const m = readMeta(); m[k] = Date.now(); writeMeta(m);
  if (push) { clearTimeout(timer); timer = setTimeout(push, 2000) as unknown as number; }
};
// كل تغيير في المتصفح يُعلَّم بوقته، ويُرفع بعد ثانيتين إن كان صاحبه داخلًا
Storage.prototype.setItem = function (k: string, v: string) {
  const old = this.getItem(k); raw.set.call(this, k, v);
  if (this === localStorage && synced(k) && old !== String(v)) touch(k);
};
Storage.prototype.removeItem = function (k: string) {
  const had = this.getItem(k) !== null; raw.remove.call(this, k);
  if (this === localStorage && synced(k) && had) touch(k);
};

function localItems(): Record<string, Item | null> {
  const m = readMeta(), out: Record<string, Item | null> = {};
  for (let i = 0; i < localStorage.length; i++) {
    const k = localStorage.key(i);
    if (synced(k)) out[k] = { v: localStorage.getItem(k)!, t: m[k] ?? 0 };
  }
  for (const k of Object.keys(m)) if (!(k in out) && synced(k)) out[k] = null; // مفتاح حُذف هنا
  return out;
}

/** يبدأ المزامنة لصاحب الحساب، ويعيد true إن تغيّر شيء محلي يحتاج إعادة تحميل الصفحة. */
export async function startSync(db: Firestore, uid: string): Promise<boolean> {
  const ref = doc(db, 'users', uid, 'data', 'prefs');
  const cloud: Record<string, Item & { gone?: boolean }> = (await getDoc(ref)).data()?.items ?? {};
  const local = localItems(), meta = readMeta();
  let changed = false;
  for (const [k, c] of Object.entries(cloud)) {
    if (!synced(k)) continue;
    const l = local[k];
    if ((l?.t ?? 0) >= c.t && l !== undefined) continue; // المحلي أحدث أو مساوٍ
    if (c.gone) { if (localStorage.getItem(k) !== null) { raw.remove.call(localStorage, k); changed = true; } }
    else if (localStorage.getItem(k) !== c.v) { raw.set.call(localStorage, k, c.v); changed = true; }
    meta[k] = c.t;
  }
  // ما حُفظ هنا قبل أي مزامنة يأخذ أقدم وقت ممكن، فيغلبه ما في الحساب على الأجهزة الأخرى
  for (const k of Object.keys(local)) if (!(k in meta)) meta[k] = 1;
  writeMeta(meta);
  push = () => {
    const items: Record<string, Item & { gone?: boolean }> = {};
    for (const [k, l] of Object.entries(localItems())) items[k] = l ?? { v: '', t: readMeta()[k] ?? Date.now(), gone: true };
    setDoc(ref, { items }).then(() => { raw.set.call(localStorage, 'mathaba-sync-at', String(Date.now())); document.dispatchEvent(new Event('mathaba:synced')); }).catch(() => {});
  };
  push();
  addEventListener('visibilitychange', () => { if (document.visibilityState === 'hidden' && push) { clearTimeout(timer); push(); } });
  return changed;
}
export const stopSync = () => { push = null; clearTimeout(timer); };
/** يرفع الإعدادات الآن (زر «زامن الآن» في الإعدادات)، ويعيد false إن لم تكن المزامنة جارية. */
export const syncNow = () => { if (!push) return false; clearTimeout(timer); push(); return true; };
/** وقت آخر رفع ناجح أو آخر تغيير معلَّم. */
export const lastSync = () => +(localStorage.getItem('mathaba-sync-at') || 0);
