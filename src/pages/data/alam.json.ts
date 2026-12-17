// أسماء الأعلام وروابطها في /أعلام/، يقرؤها public/alam.js ليربط كل اسم يظهر في مثابة وأقسامها بصفحته.
import { nameIndex } from '../../../packages/mushaf/lib/alam';
export const GET = () => new Response(JSON.stringify(nameIndex()), { headers: { 'content-type': 'application/json' } });
