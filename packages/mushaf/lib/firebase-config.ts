// إعدادات مشروع Firebase لمثابة (الحسابات و«لقط»).
// هذه الإعدادات عامة بطبيعتها وتُنشر مع الموقع؛ الحماية في قواعد Firestore (firestore.rules).
// لو جُعلت null عادت الحسابات و«لقط» معطّلة، ويبقى الموقع يعمل كما هو.
export const firebaseConfig: Record<string, string> | null = {
  apiKey: 'AIzaSyCMXx0WszpoS-ir7EFtz-oKr6sPmp9jR2c',
  authDomain: 'mathaba-78f48.firebaseapp.com',
  projectId: 'mathaba-78f48',
  storageBucket: 'mathaba-78f48.firebasestorage.app',
  messagingSenderId: '506685480255',
  appId: '1:506685480255:web:f13cb839859cfeadecc78a',
};
