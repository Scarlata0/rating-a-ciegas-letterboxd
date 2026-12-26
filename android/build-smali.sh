#!/usr/bin/env bash
# Regenerates smali/com/scarlata/blind/FilmAffinity*.smali from src/. Only needed after editing the Java.
# r8.jar: https://maven.google.com, com.android.tools:r8 8.7 or later.
# Usage: ANDROID_JAR=<sdk>/platforms/android-34/android.jar R8_JAR=r8.jar APKTOOL=apktool.jar ./build-smali.sh
set -euo pipefail
cd "$(dirname "$0")"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
mkdir "$TMP/classes"
javac -nowarn --release 8 -cp "$ANDROID_JAR" -d "$TMP/classes" src/com/scarlata/blind/*.java
java -cp "$R8_JAR" com.android.tools.r8.D8 --release --min-api 31 --lib "$ANDROID_JAR" --output "$TMP" "$TMP"/classes/com/scarlata/blind/*.class
(cd "$TMP" && zip -q code.apk classes.dex)
java -jar "$APKTOOL" d -r -f -q -o "$TMP/out" "$TMP/code.apk" || true
rm -f smali/com/scarlata/blind/FilmAffinity*.smali
cp "$TMP"/out/smali/com/scarlata/blind/FilmAffinity*.smali smali/com/scarlata/blind/
ls smali/com/scarlata/blind
