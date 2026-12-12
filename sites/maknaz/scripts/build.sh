#!/usr/bin/env bash
# يبني قاعدة مكنز: نسخة مرقوم (مخطط quran) ثم مخطط مكنز (maknaz) فوقها.
#   scripts/build.sh [اسم القاعدة] [ملف نسخة مرقوم]
# إن لم يُعطَ ملف النسخة نُزّل من مستودع مرقوم على الالتزام المثبّت في MARQUM_REF.
set -euo pipefail
cd "$(dirname "$0")/.."

DB="${1:-maknaz}"
DUMP="${2:-}"
MARQUM_REF="$(cat MARQUM_REF)"

if [ -z "$DUMP" ]; then
  DUMP="$(mktemp -d)/marqum.dump"
  echo "تنزيل نسخة مرقوم ($MARQUM_REF)..."
  curl -fsSL -o "$DUMP" "https://raw.githubusercontent.com/aymanalsoed-beep/marqum/$MARQUM_REF/data/marqum.dump"
fi

dropdb --if-exists "$DB"
createdb "$DB"
echo "استعادة مرقوم..."
pg_restore --no-owner -d "$DB" "$DUMP"

echo "مخطط مكنز..."
for f in db/[0-9]*.sql; do psql -v ON_ERROR_STOP=1 -q -d "$DB" -f "$f"; done
psql -v ON_ERROR_STOP=1 -q -d "$DB" -c "SELECT maknaz.refresh_word_keys() AS word_keys"
for f in db/seed/*.sql; do psql -v ON_ERROR_STOP=1 -q -o /dev/null -d "$DB" -f "$f"; done

echo "الفحوص..."
psql -v ON_ERROR_STOP=1 -q -d "$DB" -f tests/checks.sql
echo "تم: القاعدة $DB جاهزة."
