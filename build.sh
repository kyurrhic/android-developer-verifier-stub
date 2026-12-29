#!/usr/bin/env bash
# Builds a self-signed stub APK using only the Android SDK build-tools (no Gradle).
set -euo pipefail
cd "$(dirname "$0")"
SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-/opt/android-sdk}}"
BT="${BUILD_TOOLS:-$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)}"
PLATFORM="${PLATFORM:-$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)}"
KS=release.keystore
mkdir -p build
if [ ! -f "$KS" ]; then
  keytool -genkeypair -keystore "$KS" -alias stub -keyalg RSA -keysize 2048 \
    -validity 36500 -storepass android -keypass android -dname "CN=Verifier Stub"
fi
"$BT/aapt2" link -o build/unsigned.apk -I "$PLATFORM/android.jar" \
  --manifest app/AndroidManifest.xml
"$BT/zipalign" -f 4 build/unsigned.apk build/aligned.apk
"$BT/apksigner" sign --ks "$KS" --ks-key-alias stub --ks-pass pass:android \
  --key-pass pass:android --out android-developer-verifier-stub.apk build/aligned.apk
"$BT/apksigner" verify android-developer-verifier-stub.apk
echo "Built android-developer-verifier-stub.apk"
