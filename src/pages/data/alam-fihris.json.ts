// فهرس أعلام للبحث في /أعلام/: [الاسم، الرابط، السطر، أسماؤه الأخرى، له ترجمة موسعة].
import { fihris } from '../../../packages/mushaf/lib/fihris';
export const GET = () => new Response(JSON.stringify(fihris.map((x) => [x.name, x.u, x.line, x.alt.join(' | '), x.t ? 1 : 0])), { headers: { 'content-type': 'application/json' } });
