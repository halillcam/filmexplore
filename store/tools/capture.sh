#!/usr/bin/env bash
# Kullanım: capture.sh <dil>   (tr | en)
set -u
S="$(cd "$(dirname "$0")" && pwd)"
PY="$S/venv/Scripts/python.exe"
LANG_CODE="$1"
BASE="http://127.0.0.1:8766"

load() {
  for attempt in 1 2 3 4 5 6; do
    out=$("$PY" "$S/cdp.py" goto "$BASE/?r=$RANDOM" wait 9 eval "!!document.querySelector('flutter-view')")
    if echo "$out" | grep -q "eval: True"; then "$PY" "$S/cdp.py" wait 4; return 0; fi
    echo "yükleme denemesi $attempt başarısız"
  done
  return 1
}

"$PY" "$S/cdp.py" goto "$BASE/" wait 2 seed "$S/seed_$LANG_CODE.json"
load || exit 1
"$PY" "$S/cdp.py" shot "${LANG_CODE}_1_home"
"$PY" "$S/cdp.py" click 120 840 wait 1 click 200 45 wait 1 type "dune" wait 4 shot "${LANG_CODE}_3_search"
"$PY" "$S/cdp.py" click 200 278 wait 5 shot "${LANG_CODE}_2_detail"
"$PY" "$S/cdp.py" wheel 200 500 560 wait 2 click 57 735 wait 5 shot "${LANG_CODE}_4_actor"
load || exit 1
"$PY" "$S/cdp.py" click 200 840 wait 3 shot "${LANG_CODE}_5_watchlist"
"$PY" "$S/cdp.py" click 280 840 wait 3 shot "${LANG_CODE}_6_calendar"
