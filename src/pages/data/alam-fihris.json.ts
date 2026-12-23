// فهرس أعلام لصفحة /أعلام/ على ترتيب الوفاة: [الاسم، الرابط، السطر، أسماؤه الأخرى، له ترجمة موسعة، باب القائمة، حروف فئاته] (packages/mushaf/lib/fihris.ts).
import { fihris } from '../../../packages/mushaf/lib/fihris';
export const GET = () => new Response(JSON.stringify(fihris.map((x) => [x.name, x.u, x.line, x.alt.join(' | '), x.t ? 1 : 0, x.q, x.f])), { headers: { 'content-type': 'application/json' } });
