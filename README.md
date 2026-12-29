# Android Developer Verifier Stub

A tiny (~8 KB) placeholder app using the package name `com.google.android.verifier`
(Android Developer Verifier).

- Self-signed (not Google's key)
- No launcher icon (declares no activities)
- Never runs in the background (no services, receivers, providers, or even code: `hasCode="false"`)

> It is signed with a different key than the real Google app, so it **cannot update or replace**
> an installed copy of the real one. It can only be installed where that package is absent
> (or after the real one is uninstalled for the user).

## Install the prebuilt APK

1. Download `android-developer-verifier-stub.apk` from this repo.
2. With USB debugging enabled:
   ```
   adb install android-developer-verifier-stub.apk
   ```
   Or copy the APK to the device and open it, allowing "install unknown apps" for your file manager.
3. Verify: `adb shell pm list packages com.google.android.verifier`
4. Uninstall: `adb uninstall com.google.android.verifier`

Since there is no launcher icon, manage it via Settings → Apps.

## Build from source

Requirements: JDK 17+ and the Android SDK (build-tools and one platform, e.g. `android-34`).

```
export ANDROID_HOME=/path/to/android-sdk   # defaults to /opt/android-sdk
./build.sh
```

This links `app/AndroidManifest.xml` with `aapt2`, aligns it, and signs it with `apksigner` using a
self-signed key. The key (`release.keystore`, password `android`) is generated on first build and is
git-ignored. Output: `android-developer-verifier-stub.apk`.
Note: rebuilding with a new key means you must uninstall the old version before installing.
