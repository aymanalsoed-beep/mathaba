#!/usr/bin/env bash
# يجلب آخر ما في مستودع قسم (fasr أو afnan …) إلى sites/<القسم> بتاريخه.
# الاستعمال: scripts/sections/sync.sh fasr [main]
# يعيد كتابة تاريخ المستودع تحت sites/<القسم> بـ git filter-repo (حتمي: الالتزامات المنقولة سابقًا
# تبقى بمعرّفاتها)، ثم يدمجه في الفرع الحالي. يبقى صاحب القسم يعدّل في مستودعه حتى يُنقل نهائيًّا.
set -euo pipefail
name="$1"; ref="${2:-main}"
tmp="$(mktemp -d)"
git clone -q --branch "$ref" "https://github.com/aymanalsoed-beep/$name.git" "$tmp/$name"
# ملفات المصحف الخام في مرقوم تبقى في مستودعه وتُجلب عند البناء (تُحذف قبل النقل إلى المجلد الفرعي)
[ "$name" = marqum ] && git -C "$tmp/$name" filter-repo --path data/mushaf-data --invert-paths --force --quiet
git -C "$tmp/$name" filter-repo --to-subdirectory-filter "sites/$name" --force --quiet
git fetch -q "$tmp/$name" "$ref:refs/sync/$name"
git merge --no-edit -m "مزامنة sites/$name من مستودعه ($ref)" "refs/sync/$name"
echo "sites/$name ← $(git -C "$tmp/$name" log -1 --format='%h %s')"
