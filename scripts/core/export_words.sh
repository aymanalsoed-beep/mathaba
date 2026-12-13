#!/bin/sh
# يصدّر قائمة الكلمات المرجعية من قاعدة فيها مرقوم ونواة مثابة إلى data/core/words.tsv.
# الاستعمال: scripts/core/export_words.sh <قاعدة>   (بعد pg_restore لمرقوم و db/core/001_core.sql)
# يُعاد تشغيله كلما حُدّثت نسخة مرقوم.
set -e
DB="${1:?اسم القاعدة}"
OUT="$(dirname "$0")/../../data/core/words.tsv"
psql -d "$DB" -qAtc "SELECT core.refresh_word_keys()" >/dev/null
{
  printf 'key\tslot\tmarqum_id\ttext\n'
  psql -d "$DB" -qAt -F "$(printf '\t')" -c \
    "SELECT key, slot, marqum_id, text FROM core.hafs_words ORDER BY surah_no, ayah_no, word_no"
} > "$OUT"
echo "$(($(wc -l < "$OUT") - 1)) كلمة في $OUT"
