// الحسابات و«لقط» في مثابة: الدخول بحساب Google، وإضافة فائدة أو اقتباس أو تدبّر على آية أو مقطع أو سورة،
// ومراجعتها قبل ظهورها للناس. تعمل في المتصفح وتتصل بـ Firebase مباشرة.
//
// المجموعات في Firestore:
//   submissions/{id}  الفائدة كما أرسلها صاحبها، وحالتها: pending | needs_edit | published | rejected. يقرؤها صاحبها والمشرفون.
//   fawaid/{id}       الفوائد المقبولة، نسخة للعرض يقرؤها الجميع. يكتبها المشرف عند القبول.
//   users/{uid}       الاسم الذي يظهر مع فوائد صاحب الحساب.
//   admins/{uid}      وجود المستند يجعل صاحبه مشرفًا. بلا الحقل sections فهو مدير كامل (يُضاف من لوحة Firebase)،
//                     ومعه sections فهو مشرف على تلك الأقسام فقط (يعيّنه المدير الكامل من صفحة المراجعة).
import { initializeApp } from 'firebase/app';
import {
  getAuth, onAuthStateChanged, GoogleAuthProvider, signInWithPopup, signOut, reauthenticateWithPopup, deleteUser, type User,
} from 'firebase/auth';
import {
  getFirestore, collection, doc, addDoc, getDoc, getDocs, setDoc, deleteDoc, query, where, orderBy, limit,
  serverTimestamp, writeBatch, updateDoc, type Timestamp,
} from 'firebase/firestore/lite';
import { firebaseConfig } from './firebase-config';
import { startSync, stopSync } from './sync';
export { stopSync };

export type SiteId = 'fasr' | 'marqum' | 'maknaz' | 'afnan';
export type Kind = 'faida' | 'iqtibas' | 'tadabbur';
export type Source = { kind: 'book'; book: string; author?: string; vol?: string; page?: string } | { kind: 'tadabbur' };
export type Faida = {
  id: string; uid?: string; kind?: Kind; author: string; showName?: boolean; title: string; body: string;
  s: number; from: number; to: number; // from = 0 تعني السورة كلها
  keys: string[]; site: SiteId; source: Source;
  status?: 'pending' | 'needs_edit' | 'published' | 'rejected'; note?: string;
  createdAt?: Timestamp; publishedAt?: Timestamp;
};

export const enabled = !!firebaseConfig;
const app = firebaseConfig ? initializeApp(firebaseConfig) : null;
export const auth = app ? getAuth(app) : null;
const db = app ? getFirestore(app) : null;
if (auth) auth.languageCode = 'ar';

// ---------- الحساب ----------
let current: User | null = null;
let admin = false;
const listeners = new Set<(u: User | null, isAdmin: boolean) => void>();
export const onUser = (f: (u: User | null, isAdmin: boolean) => void) => { listeners.add(f); f(current, admin); return () => listeners.delete(f); };
export const user = () => current;
export const isAdmin = () => admin; // مشرف بأي درجة (يفتح صفحة المراجعة)
let sections: SiteId[] | null = null; // أقسام مشرف القسم، أو null للمدير الكامل
export const modSections = () => sections;
export const isFullAdmin = () => admin && !sections;

if (auth && db) {
  onAuthStateChanged(auth, async (u) => {
    current = u; admin = false; sections = null;
    if (u) {
      try {
        const a = await getDoc(doc(db, 'admins', u.uid));
        admin = a.exists(); if (admin && Array.isArray(a.data()!.sections)) sections = a.data()!.sections;
      } catch { /* ليس مشرفًا */ }
    }
    listeners.forEach((f) => f(current, admin));
    // «وضع المعاينة» (public/preview.js): المدير الكامل يرى الميزات التي لم تُفتح للجميع
    try { if (admin && !sections) localStorage.setItem('mathaba-admin', '1'); else localStorage.removeItem('mathaba-admin'); dispatchEvent(new Event('mathaba:admin')); } catch { /* */ }
    // مزامنة الإعدادات والمحفوظات: إن جاء من الحساب ما يغيّر هذه الصفحة أُعيد تحميلها مرة واحدة
    if (u) startSync(db, u.uid).then((changed) => {
      if (changed && !sessionStorage.getItem('mathaba-synced')) { sessionStorage.setItem('mathaba-synced', '1'); location.reload(); }
    }).catch(() => {});
    else stopSync();
  });
}

// مفاتيح «وضع المعاينة» (config/flags): { <الميزة>: 'admin' | 'all' }
export async function flags(): Promise<Record<string, string>> {
  const d = await getDoc(doc(db!, 'config', 'flags'));
  return (d.exists() ? d.data() : {}) as Record<string, string>;
}
export const setFlags = (f: Record<string, string>) => setDoc(doc(db!, 'config', 'flags'), f);

export const signInGoogle = () => signInWithPopup(auth!, new GoogleAuthProvider());
export const logout = () => signOut(auth!);

// الملف الشخصي (users/{uid}): الاسم الظاهر والصورة.
// photo: '' صورة حساب Google، و'none' الحرف الأول من الاسم، أو صورة مصغّرة يرفعها صاحبها (data URL، ١٦٠ بكسل)
export type Profile = { name: string; photo: string; bio?: string; public?: boolean };
let prof: Profile | null = null, profUid = '';
export async function profile(): Promise<Profile> {
  if (!current) return { name: '', photo: '' };
  if (prof && profUid === current.uid) return prof;
  let d: any = {};
  try {
    const x = await getDoc(doc(db!, 'users', current.uid));
    if (x.exists()) d = x.data();
    // أول دخول: يُنشأ المستند باسم حساب Google، ليظهر صاحبه للمدير في قائمة تعيين المشرفين
    else if (current.displayName) setDoc(doc(db!, 'users', current.uid), { name: current.displayName.slice(0, 80) }).catch(() => {});
  } catch { /* جديد */ }
  profUid = current.uid;
  return (prof = { name: d.name || current.displayName || '', photo: typeof d.photo === 'string' ? d.photo : '', bio: d.bio || '', public: d.public === true });
}
export async function saveProfile(p: Partial<Profile>) {
  await setDoc(doc(db!, 'users', current!.uid), p, { merge: true });
  prof = { ...(await profile()), ...p };
  document.dispatchEvent(new CustomEvent('mathaba:profile', { detail: prof }));
}
// رابط الصورة الظاهرة، أو '' حين يظهر الحرف الأول
export const photoUrl = (p: Profile) => p.photo === 'none' ? '' : p.photo || current?.photoURL || '';
export async function displayName(): Promise<string> { return (await profile()).name; }
export const saveName = (name: string) => saveProfile({ name });

// ---------- الفوائد ----------
export const keysFor = (s: number, from: number, to: number) =>
  from === 0 ? [`${s}:0`] : Array.from({ length: to - from + 1 }, (_, i) => `${s}:${from + i}`);

export async function submit(f: Omit<Faida, 'id' | 'keys' | 'status' | 'uid'>) {
  const data = { ...f, uid: current!.uid, keys: keysFor(f.s, f.from, f.to), status: 'pending', createdAt: serverTimestamp() };
  return (await addDoc(collection(db!, 'submissions'), data)).id;
}
const rows = (snap: any): Faida[] => snap.docs.map((d: any) => ({ id: d.id, ...d.data() }));
const byPlace = (a: Faida, b: Faida) => a.s - b.s || a.from - b.from;

/** الفوائد المنشورة على آية: ما رُبط بها، وما رُبط بسورتها كلها. */
export async function published(s: number, a: number) {
  const snap = await getDocs(query(collection(db!, 'fawaid'), where('keys', 'array-contains-any', [`${s}:${a}`, `${s}:0`])));
  return rows(snap).sort(byPlace);
}
/** أحدث ما نُشر، لقائمة «لقط» في فسر. */
export async function latest(n = 200) {
  return rows(await getDocs(query(collection(db!, 'fawaid'), orderBy('publishedAt', 'desc'), limit(n))));
}
export async function mine() {
  const snap = await getDocs(query(collection(db!, 'submissions'), where('uid', '==', current!.uid)));
  return rows(snap).sort((a, b) => (b.createdAt?.seconds ?? 0) - (a.createdAt?.seconds ?? 0));
}
export const removeMine = (id: string) => deleteDoc(doc(db!, 'submissions', id));
/** صاحب الفائدة يعدّلها بعد أن طلب المشرف تعديلًا، فتعود إلى طابور المراجعة. */
export type Content = Pick<Faida, 'kind' | 'author' | 'showName' | 'title' | 'body' | 's' | 'from' | 'to' | 'site' | 'source'>;
export const resubmit = (id: string, f: Content) =>
  updateDoc(doc(db!, 'submissions', id), { ...f, keys: keysFor(f.s, f.from, f.to), status: 'pending', note: '' });

// ---------- المراجعة (للمشرفين) ----------
export async function pending() {
  // مشرف القسم لا يرى إلا فوائد أقسامه (والقواعد تشترط هذا القيد في الاستعلام)
  const q = sections ? query(collection(db!, 'submissions'), where('status', '==', 'pending'), where('site', 'in', sections))
    : query(collection(db!, 'submissions'), where('status', '==', 'pending'));
  const snap = await getDocs(q);
  return rows(snap).sort((a, b) => (a.createdAt?.seconds ?? 0) - (b.createdAt?.seconds ?? 0));
}
// بلاغات القراء عن الأخطاء (public/report.js تكتبها، والمدير يقرؤها هنا)
export type Report = { id: string; text: string; note: string; fix: string; cite: string; ayah: string; url: string; site: string; status: 'new' | 'done'; createdAt?: { seconds: number } };
export async function reports(): Promise<Report[]> {
  const snap = await getDocs(collection(db!, 'reports'));
  return snap.docs.map((d) => ({ id: d.id, ...(d.data() as Omit<Report, 'id'>) }))
    .sort((a, b) => (a.status === b.status ? 0 : a.status === 'new' ? -1 : 1) || (b.createdAt?.seconds ?? 0) - (a.createdAt?.seconds ?? 0));
}
export const reportDone = (id: string, done: boolean) => updateDoc(doc(db!, 'reports', id), { status: done ? 'done' : 'new' });
export const reportDelete = (id: string) => deleteDoc(doc(db!, 'reports', id));
export async function approve(f: Faida) {
  const b = writeBatch(db!);
  const { title, body, s, from, to, keys, site, source } = f, kind = f.kind ?? 'faida';
  const author = f.showName === false ? '' : f.author; // الكاتب اختار ألا يظهر اسمه
  // uid يربط الفائدة بصفحة صاحبها العامة، ولا يُحفظ إن اختار ألا يظهر اسمه
  b.set(doc(db!, 'fawaid', f.id), { kind, author, title, body, s, from, to, keys, site, source, publishedAt: serverTimestamp(), ...(author ? { uid: f.uid } : {}) });
  b.update(doc(db!, 'submissions', f.id), { status: 'published', reviewedBy: current!.uid, note: '' });
  await b.commit();
}
export const askEdit = (f: Faida, note: string) =>
  updateDoc(doc(db!, 'submissions', f.id), { status: 'needs_edit', reviewedBy: current!.uid, note });
export async function reject(f: Faida, note: string) {
  const b = writeBatch(db!);
  b.update(doc(db!, 'submissions', f.id), { status: 'rejected', reviewedBy: current!.uid, note });
  b.delete(doc(db!, 'fawaid', f.id)); // إن كانت منشورة من قبل
  await b.commit();
}

// ---------- المحفوظات (في المتصفح، وتُزامن مع الحساب) ----------
const SAVED = 'mathaba-saved-laqt';
export type Saved = Pick<Faida, 'id' | 'kind' | 'title' | 'body' | 's' | 'from' | 'to' | 'author'> & { t: number };
export const savedList = (): Saved[] => { try { return JSON.parse(localStorage.getItem(SAVED) || '[]'); } catch { return []; } };
export const isSaved = (id: string) => savedList().some((x) => x.id === id);
export function toggleSaved(f: Faida): boolean {
  let l = savedList();
  const on = !l.some((x) => x.id === f.id);
  if (on) l.unshift({ id: f.id, kind: f.kind, title: f.title, body: f.body, s: f.s, from: f.from, to: f.to, author: f.author, t: Date.now() });
  else l = l.filter((x) => x.id !== f.id);
  localStorage.setItem(SAVED, JSON.stringify(l.slice(0, 500)));
  return on;
}
export const saveBtn = (f: Faida) => `<button type="button" class="save" data-save="${esc(f.id)}" aria-pressed="${isSaved(f.id)}">${isSaved(f.id) ? 'محفوظة' : 'احفظ'}</button>`;

// ---------- أدوات العرض ----------
const AR = '٠١٢٣٤٥٦٧٨٩';
export const ar = (n: number | string) => String(n).replace(/\d/g, (d) => AR[+d]);
export const esc = (s: string) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]!));
export const SITE_NAMES: Record<SiteId, string> = { fasr: 'فسر', marqum: 'مرقوم', maknaz: 'مكنز', afnan: 'أفنان' };
export const KINDS: Record<Kind, string> = { faida: 'فائدة', iqtibas: 'اقتباس', tadabbur: 'تدبّر' };
export const STATUS: Record<string, string> = { pending: 'تنتظر المراجعة', needs_edit: 'مطلوب تعديل', published: 'منشورة', rejected: 'لم تُقبل' };
export const place = (f: Faida, names: Record<number, string>) =>
  `${names[f.s] ?? 'سورة ' + ar(f.s)}${f.from === 0 ? '' : f.from === f.to ? ` ${ar(f.from)}` : ` ${ar(f.from)}–${ar(f.to)}`}`;
export const sourceText = (src: Source) => src.kind === 'tadabbur' ? ''
  : [src.book, src.author, src.vol && `ج${ar(src.vol)}`, src.page && `ص${ar(src.page)}`].filter(Boolean).join('، ');
/** نص الفائدة: فقرات، والآيات بين ﴿ ﴾ بخط المصحف. */
export const bodyHtml = (t: string) => esc(t).split(/\n{2,}/).map((p) =>
  `<p>${p.replace(/\n/g, '<br>').replace(/﴿([^﴾]*)﴾/g, '<span class="q">﴿$1﴾</span>')}</p>`).join('');
/** سطر بيانات: يُسقط الفارغ ويهرّب الباقي. */
export const metaLine = (...xs: (string | undefined)[]) => xs.filter(Boolean).map((x) => esc(x!)).join(' · ');
// سطر الكاتب والمصدر، واسم الكاتب رابط إلى صفحته العامة (/لاقط/?u=) إن عُرف
export const authorLine = (f: Faida, base: string) => {
  const a = f.author ? (f.uid ? `<a href="${base}لاقط/?u=${encodeURIComponent(f.uid)}">${esc(f.author)}</a>` : esc(f.author)) : '';
  return [a, esc(sourceText(f.source))].filter(Boolean).join(' · ');
};
export function errText(e: any) {
  const c = e?.code || '';
  if (c.includes('popup-closed')) return 'أُغلقت نافذة الدخول.';
  if (c.includes('operation-not-allowed')) return 'طريقة الدخول هذه لم تُفعَّل بعد.';
  if (c.includes('permission-denied')) return 'لا تملك صلاحية هذا الإجراء.';
  if (c.includes('network')) return 'تعذّر الاتصال، تحقّق من الشبكة.';
  return e?.message || String(e);
}
export function alertMsg(m: string) {
  const t = document.createElement('div'); t.className = 'toast'; t.textContent = m;
  document.body.append(t); setTimeout(() => t.remove(), 5000);
}

// ---------- إدارة المشرفين (للمدير الكامل) ----------
export type Person = { uid: string; name: string; photo: string; sections?: SiteId[] };
export async function people(): Promise<Person[]> {
  const [us, ad] = await Promise.all([getDocs(collection(db!, 'users')), getDocs(collection(db!, 'admins'))]);
  const mods: Record<string, any> = Object.fromEntries(ad.docs.map((d) => [d.id, d.data()]));
  return us.docs.map((d) => ({ uid: d.id, name: d.data().name || '', photo: d.data().photo || '', sections: mods[d.id]?.sections ?? (mods[d.id] ? undefined : []) }))
    .sort((a, b) => a.name.localeCompare(b.name, 'ar'));
}
// sections فارغة تُزيل الإشراف (ولا يُمسّ المدير الكامل)
export const setMod = (uid: string, secs: SiteId[]) => secs.length
  ? setDoc(doc(db!, 'admins', uid), { sections: secs }) : deleteDoc(doc(db!, 'admins', uid));

// ---------- بياناتي وحذف الحساب ----------
export async function myData() {
  const uid = current!.uid;
  const [p, subs, prefs] = await Promise.all([profile(), mine(), getDoc(doc(db!, 'users', uid, 'data', 'prefs')).catch(() => null)]);
  return { exported: new Date().toISOString(), uid, email: current!.email, profile: p, submissions: subs, prefs: prefs?.data() ?? null };
}
/** يحذف الحساب وكل ما فيه. withPublished: تُحذف الفوائد المنشورة أيضًا، وإلا تبقى منشورة باسمها كما نُشرت. */
export async function deleteAccount(withPublished: boolean) {
  const u = current!;
  await reauthenticateWithPopup(u, new GoogleAuthProvider()); // Firebase يشترط دخولًا حديثًا للحذف
  stopSync();
  const subs = await mine();
  for (let i = 0; i < subs.length; i += 200) {
    const b = writeBatch(db!);
    subs.slice(i, i + 200).forEach((f) => {
      if (f.status === 'published' && withPublished) b.delete(doc(db!, 'fawaid', f.id!));
      b.delete(doc(db!, 'submissions', f.id!));
    });
    await b.commit();
  }
  await deleteDoc(doc(db!, 'users', u.uid, 'data', 'prefs')).catch(() => {});
  await deleteDoc(doc(db!, 'users', u.uid)).catch(() => {});
  localStorage.removeItem('mathaba-sync-meta'); localStorage.removeItem('mathaba-sync-at');
  await deleteUser(u);
}

// ---------- الصفحة العامة للاقط ----------
export async function publicPage(uid: string) {
  const [u, fs] = await Promise.all([
    getDoc(doc(db!, 'users', uid)).then((d) => d.data() as any).catch(() => null),
    getDocs(query(collection(db!, 'fawaid'), where('uid', '==', uid))).then(rows).catch(() => [] as Faida[]),
  ]);
  if (!u?.public) return null;
  return { name: u.name || '', photo: u.photo && u.photo !== 'none' ? u.photo : '', bio: u.bio || '', fawaid: fs };
}
