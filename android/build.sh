#!/usr/bin/env bash
# Buduje podpisany plik APK. Ubuntu: apt install aapt apksigner zipalign dalvik-exchange libandroid-23-java
# Użycie: KEYSTORE=/ścieżka/klucz.jks KEYSTORE_PASS_FILE=/ścieżka/haslo.txt ./build.sh wynik.apk
# Klucza ani hasła nie dodawaj do repozytorium.
set -euo pipefail
out=$(realpath -m "${1:?podaj plik wynikowy}")
cd "$(dirname "$0")"
sdk=${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}
b=$(mktemp -d); trap 'rm -rf "$b"' EXIT
mkdir -p "$b/assets/www" "$b/gen" "$b/classes"
cp -r ../index.html ../logo.webp ../zdjecia ../czcionki "$b/assets/www/"
aapt package -f -m -J "$b/gen" -M AndroidManifest.xml -S res -A "$b/assets" -I "$sdk" -F "$b/app.apk"
javac -nowarn --release 8 -cp "$sdk" -d "$b/classes" $(find src "$b/gen" -name '*.java')
dalvik-exchange --dex --min-sdk-version=26 --output="$b/classes.dex" "$b/classes"
(cd "$b" && aapt add app.apk classes.dex >/dev/null)
zipalign -f 4 "$b/app.apk" "$b/aligned.apk"
mkdir -p "$(dirname "$out")"
apksigner sign --ks "$KEYSTORE" --ks-pass "file:$KEYSTORE_PASS_FILE" --min-sdk-version 26 --out "$out" "$b/aligned.apk"
rm -f "$out.idsig"
