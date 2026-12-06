#!/bin/bash
# 전하가 만든 애드온을 zip 으로 묶는다. 애드온을 추가하면 Addons/ 에 폴더를 넣고 다시 실행한다.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="${ADDON_SRC:-$HERE/../WoW-Addons/Addons}"
OUT="$HERE/downloads"
rm -f "$OUT"/*.zip
cd "$SRC"
for d in */; do
  d="${d%/}"
  zip -r -X -q "$OUT/$d.zip" "$d" -x '*/._*' -x '*/.DS_Store'
done
zip -r -X -q "$OUT/all-my-addons.zip" . -x '*/._*' -x '*/.DS_Store' -x '._*'
ls -la "$OUT"
