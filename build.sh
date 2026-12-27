#!/usr/bin/env bash
set -euo pipefail
OUT="out/target/product/n8000"
mkdir -p "$OUT/META-INF/com/google/android" "$OUT/system"
cp device/samsung/n8000/system.prop "$OUT/system/build.prop"
cat <<'UPD' > "$OUT/META-INF/com/google/android/updater-script"
assert(getprop("ro.product.device") == "n8000" || getprop("ro.build.product") == "n8000" || getprop("ro.product.model") == "GT-N8000");
ui_print("DyanogenMod 3.0 Beta 1 - GT-N8000 (Test Package)");
UPD
(cd "$OUT" && zip -r DyanogenMod-3.0-Beta1-n8000.zip META-INF system)
echo "Packaged: $OUT/DyanogenMod-3.0-Beta1-n8000.zip"
