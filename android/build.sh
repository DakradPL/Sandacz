#!/usr/bin/env bash
# Buduje podpisane pliki: AAB do Google Play i APK do instalacji bez sklepu.
# Użycie: KEYSTORE=/ścieżka/klucz.jks KEYSTORE_PASS_FILE=/ścieżka/haslo.txt TOOLS=/ścieżka/narzędzia ./build.sh katalog-wynikowy
# APP_ID=pl.sandacz.malawies zmienia identyfikator, żeby APK zaktualizował aplikację zainstalowaną z wcześniejszych plików.
# Klucza ani hasła nie dodawaj do repozytorium.
#
# Potrzebne: JDK 17 lub nowszy, zip, a w katalogu TOOLS pliki:
#   android-36.jar  Android SDK, platforma 36 (platforms/android-36/android.jar)
#   aapt2, r8.jar   Android SDK build-tools (r8.jar to także lib/d8.jar)
#   bundletool.jar  https://github.com/google/bundletool/releases
set -euo pipefail
out=$(realpath -m "${1:?podaj katalog wynikowy}"); mkdir -p "$out"
cd "$(dirname "$0")"
lib=$TOOLS/android-36.jar
ver=$(sed -n 's/.*versionName="\([^"]*\)".*/\1/p' AndroidManifest.xml)
b=$(mktemp -d); trap 'rm -rf "$b"' EXIT
mkdir -p "$b/assets/www" "$b/gen" "$b/classes" "$b/dex" "$b/base"
cp -r ../index.html ../logo.webp ../logo ../zdjecia ../ryby ../czcionki "$b/assets/www/"

"$TOOLS/aapt2" compile --dir res -o "$b/res.zip"
"$TOOLS/aapt2" link --proto-format --auto-add-overlay -o "$b/proto.apk" -I "$lib" --manifest AndroidManifest.xml --java "$b/gen" -A "$b/assets" \
  --min-sdk-version 26 --target-sdk-version 36 ${APP_ID:+--rename-manifest-package "$APP_ID"} "$b/res.zip"
javac -nowarn --release 8 -cp "$lib" -d "$b/classes" $(find src "$b/gen" -name '*.java')
java -cp "$TOOLS/r8.jar" com.android.tools.r8.D8 --release --min-api 26 --lib "$lib" --lib "$(dirname "$(dirname "$(readlink -f "$(command -v javac)")")")" --output "$b/dex" $(find "$b/classes" -name '*.class')

# moduł bazowy pakietu AAB
(cd "$b/base" && unzip -q ../proto.apk && mkdir -p manifest dex && mv AndroidManifest.xml manifest/ && cp ../dex/classes.dex dex/ && zip -qr ../base.zip .)
aab=$out/Sandacz-$ver.aab apk=$out/Sandacz-$ver.apk
rm -f "$aab" "$apk"
java -jar "$TOOLS/bundletool.jar" build-bundle --modules="$b/base.zip" --output="$aab"
alias=$(keytool -list -keystore "$KEYSTORE" -storepass:file "$KEYSTORE_PASS_FILE" | sed -n 's/,.*PrivateKeyEntry.*//p' | head -1)
jarsigner -sigalg SHA256withRSA -digestalg SHA-256 -keystore "$KEYSTORE" -storepass:file "$KEYSTORE_PASS_FILE" "$aab" "$alias" >/dev/null
java -jar "$TOOLS/bundletool.jar" validate --bundle="$aab" >/dev/null

# jeden APK dla wszystkich telefonów, z tego samego pakietu
java -jar "$TOOLS/bundletool.jar" build-apks --bundle="$aab" --output="$b/all.apks" --mode=universal --aapt2="$TOOLS/aapt2" \
  --ks="$KEYSTORE" --ks-pass="file:$KEYSTORE_PASS_FILE" --ks-key-alias="$alias" --key-pass="file:$KEYSTORE_PASS_FILE"
unzip -p "$b/all.apks" universal.apk > "$apk"
echo "$aab"; echo "$apk"
