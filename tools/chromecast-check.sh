#!/usr/bin/env bash
# Checks a Google TV / Android TV device over Wi-Fi and gathers what the Catalan build needs:
# model, the real package names of 3Cat, Movistar Plus+ and DAZN, real screenshots and a short screen recording.
# Usage: tools/chromecast-check.sh <TV IP> [--install]   (needs adb; ffmpeg is optional, for the GIF)
set -euo pipefail
IP="${1:?Usage: $0 <TV IP> [--install]}"
cd "$(dirname "$0")/.."
OUT=docs/screenshots/chromecast
mkdir -p "$OUT"

adb connect "$IP:5555" >/dev/null
echo "On the TV: accept \"Allow USB debugging?\" (tick \"Always allow\") if it asks."
adb -s "$IP:5555" wait-for-device
A="adb -s $IP:5555"

echo "== Device"
for p in ro.product.brand ro.product.model ro.build.version.release; do echo "$p = $($A shell getprop $p | tr -d '\r')"; done

echo "== Streaming apps installed (copy the exact package names into HomeApps.SHELF and Recs.SERVICES)"
$A shell pm list packages -3 | tr -d '\r' | grep -i -E "ccma|3cat|tv3|yomvi|movistar|dazn|netflix|youtube|amazon|disney|wbd|apple" || echo "(none of the usual ones found)"

echo "== Launcher activities of those apps"
for p in $($A shell pm list packages -3 | tr -d '\r' | sed 's/package://' | grep -i -E "ccma|tv3|yomvi|movistar|dazn"); do
  echo "$p -> $($A shell cmd package resolve-activity --brief -c android.intent.category.LEANBACK_LAUNCHER "$p" | tail -1 | tr -d '\r')"
done

if [ "${2:-}" = "--install" ]; then
  [ -f FreeMyTV.apk ] || ./build.sh
  $A install -r FreeMyTV.apk
  echo "On the TV: Free My TV -> Home Screen -> Free My TV."
fi

echo "== Screenshot"
$A exec-out screencap -p > "$OUT/home.png" && echo "$OUT/home.png"

echo "== Recording (15 s): move around with the remote now"
$A shell screenrecord --time-limit 15 --size 1280x720 /sdcard/fmtv.mp4
$A pull /sdcard/fmtv.mp4 "$OUT/home.mp4" >/dev/null && $A shell rm /sdcard/fmtv.mp4
if command -v ffmpeg >/dev/null; then
  ffmpeg -loglevel error -y -i "$OUT/home.mp4" -vf "fps=12,scale=960:-1:flags=lanczos,split[a][b];[a]palettegen[p];[b][p]paletteuse" "$OUT/home.gif"
  echo "$OUT/home.gif"
else
  echo "Install ffmpeg to make the GIF; the video is $OUT/home.mp4"
fi
