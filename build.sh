#!/usr/bin/env bash
# Builds the store packages into dist/: one for Chrome (without Firefox-only keys) and one for Firefox.
set -euo pipefail
cd "$(dirname "$0")"
VERSION=$(python3 -c "import json;print(json.load(open('extension/manifest.json'))['version'])")
TMP=$(mktemp -d)
mkdir -p dist "$TMP/chrome" "$TMP/firefox"
cp -r extension/. "$TMP/chrome/"
cp -r extension/. "$TMP/firefox/"
rm "$TMP/chrome/nuvio.js" "$TMP/chrome/nuvio.css"
python3 - "$TMP/chrome/manifest.json" <<'PY'
import json, sys
p = sys.argv[1]; m = json.load(open(p)); m.pop("browser_specific_settings", None)
for c in m["content_scripts"]:  # The Nuvio button is only for Firefox.
    c["css"].remove("nuvio.css"); c["js"].remove("nuvio.js")
json.dump(m, open(p, "w"), ensure_ascii=False, indent=2)
PY
rm -f "dist/rating-a-ciegas-chrome-$VERSION.zip" "dist/rating-a-ciegas-firefox-$VERSION.zip"
(cd "$TMP/chrome" && zip -qr -X "$OLDPWD/dist/rating-a-ciegas-chrome-$VERSION.zip" . -x '.*')
(cd "$TMP/firefox" && zip -qr -X "$OLDPWD/dist/rating-a-ciegas-firefox-$VERSION.zip" . -x '.*')
rm -rf "$TMP"
ls -l dist
