// الحسابات والفوائد في مثابة: الدخول بحساب Google أو برابط على البريد، وإضافة فائدة على آية أو مقطع أو سورة،
// ومراجعتها قبل ظهورها للناس. تعمل في المتصفح وتتصل بـ Firebase مباشرة.
//
// المجموعات في Firestore:
//   submissions/{id}  الفائدة كما أرسلها صاحبها، وحالتها: pending | published | rejected. يقرؤها صاحبها والمشرفون.
//   fawaid/{id}       الفوائد المقبولة، نسخة للعرض يقرؤها الجميع. يكتبها المشرف عند القبول.
//   users/{uid}       الاسم الذي يظهر مع فوائد صاحب الحساب.
//   admins/{uid}      وجود المستند يجعل صاحبه مشرفًا. يُضاف من لوحة Firebase.
import { initializeApp } from 'firebase/app';
import {
  getAuth, onAuthStateChanged, GoogleAuthProvider, signInWithPopup, signOut,
  sendSignInLinkToEmail, isSignInWithEmailLink, signInWithEmailLink, type User,
} from 'firebase/auth';
import {
  getFirestore, collection, doc, addDoc, getDoc, getDocs, setDoc, deleteDoc, query, where,
  serverTimestamp, writeBatch, type Timestamp,
} from 'firebase/firestore/lite';
import { firebaseConfig } from '../lib/firebase-config';

export type SiteId = 'fasr' | 'marqum' | 'maknaz' | 'afnan';
export type Source = { kind: 'book'; book: string; author?: string; vol?: string; page?: string } | { kind: 'tadabbur' };
export type Faida = {
  id: string; uid?: string; author: string; title: string; body: string;
  s: number; from: number; to: number; // from = 0 تعني السورة كلها
  keys: string[]; site: SiteId; source: Source;
  status?: 'pending' | 'published' | 'rejected'; note?: string;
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
export const isAdmin = () => admin;

if (auth && db) {
  // إكمال الدخول برابط البريد إن فُتحت الصفحة منه
  if (isSignInWithEmailLink(auth, location.href)) {
    let email = localStorage.getItem('mathaba-email') || prompt('اكتب بريدك لإكمال الدخول') || '';
    signInWithEmailLink(auth, email, location.href)
      .then(() => { localStorage.removeItem('mathaba-email'); history.replaceState(null, '', location.pathname + location.hash); })
      .catch((e) => alertMsg('تعذّر الدخول بالرابط: ' + errText(e)));
  }
  onAuthStateChanged(auth, async (u) => {
    current = u; admin = false;
    if (u) { try { admin = (await getDoc(doc(db, 'admins', u.uid))).exists(); } catch { /* ليس مشرفًا */ } }
    listeners.forEach((f) => f(current, admin));
  });
}

export const signInGoogle = () => signInWithPopup(auth!, new GoogleAuthProvider());
export async function sendEmailLink(email: string) {
  await sendSignInLinkToEmail(auth!, email, { url: location.href.split('#')[0], handleCodeInApp: true });
  localStorage.setItem('mathaba-email', email);
}
export const logout = () => signOut(auth!);

export async function displayName(): Promise<string> {
  if (!current) return '';
  try { const d = await getDoc(doc(db!, 'users', current.uid)); if (d.exists() && d.data().name) return d.data().name; } catch { /* جديد */ }
  return current.displayName || '';
}
export const saveName = (name: string) => setDoc(doc(db!, 'users', current!.uid), { name }, { merge: true });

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
export async function mine() {
  const snap = await getDocs(query(collection(db!, 'submissions'), where('uid', '==', current!.uid)));
  return rows(snap).sort((a, b) => (b.createdAt?.seconds ?? 0) - (a.createdAt?.seconds ?? 0));
}
export const removeMine = (id: string) => deleteDoc(doc(db!, 'submissions', id));

// ---------- المراجعة (للمشرفين) ----------
export async function pending() {
  const snap = await getDocs(query(collection(db!, 'submissions'), where('status', '==', 'pending')));
  return rows(snap).sort((a, b) => (a.createdAt?.seconds ?? 0) - (b.createdAt?.seconds ?? 0));
}
export async function approve(f: Faida) {
  const b = writeBatch(db!);
  const { author, title, body, s, from, to, keys, site, source } = f;
  b.set(doc(db!, 'fawaid', f.id), { author, title, body, s, from, to, keys, site, source, publishedAt: serverTimestamp() });
  b.update(doc(db!, 'submissions', f.id), { status: 'published', reviewedBy: current!.uid, note: '' });
  await b.commit();
}
export async function reject(f: Faida, note: string) {
  const b = writeBatch(db!);
  b.update(doc(db!, 'submissions', f.id), { status: 'rejected', reviewedBy: current!.uid, note });
  b.delete(doc(db!, 'fawaid', f.id)); // إن كانت منشورة من قبل
  await b.commit();
}

// ---------- أدوات العرض ----------
const AR = '٠١٢٣٤٥٦٧٨٩';
export const ar = (n: number | string) => String(n).replace(/\d/g, (d) => AR[+d]);
export const esc = (s: string) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]!));
export const SITE_NAMES: Record<SiteId, string> = { fasr: 'فسر', marqum: 'مرقوم', maknaz: 'مكنز', afnan: 'أفنان' };
export const STATUS: Record<string, string> = { pending: 'تنتظر المراجعة', published: 'منشورة', rejected: 'لم تُقبل' };
export const place = (f: Faida, names: Record<number, string>) =>
  `${names[f.s] ?? 'سورة ' + ar(f.s)}${f.from === 0 ? '' : f.from === f.to ? ` ${ar(f.from)}` : ` ${ar(f.from)}–${ar(f.to)}`}`;
export const sourceText = (src: Source) => src.kind === 'tadabbur' ? 'من تدبّر كاتبها'
  : [src.book, src.author, src.vol && `ج${ar(src.vol)}`, src.page && `ص${ar(src.page)}`].filter(Boolean).join('، ');
/** نص الفائدة: فقرات، والآيات بين ﴿ ﴾ بخط المصحف. */
export const bodyHtml = (t: string) => esc(t).split(/\n{2,}/).map((p) =>
  `<p>${p.replace(/\n/g, '<br>').replace(/﴿([^﴾]*)﴾/g, '<span class="q">﴿$1﴾</span>')}</p>`).join('');
export function errText(e: any) {
  const c = e?.code || '';
  if (c.includes('popup-closed')) return 'أُغلقت نافذة الدخول.';
  if (c.includes('invalid-email')) return 'البريد غير صحيح.';
  if (c.includes('permission-denied')) return 'لا تملك صلاحية هذا الإجراء.';
  if (c.includes('network')) return 'تعذّر الاتصال، تحقّق من الشبكة.';
  return e?.message || String(e);
}
export function alertMsg(m: string) {
  const t = document.createElement('div'); t.className = 'toast'; t.textContent = m;
  document.body.append(t); setTimeout(() => t.remove(), 5000);
}
