# Night Shift

Daily word puzzle with a radio-drama story. Flutter, Android.

## What is in this folder
- pubspec.yaml, lib/, assets/, test/  -- the app
- setup.py                            -- generates and patches android/ (not included, Flutter creates it)
- .github/workflows/release.yml       -- cloud build for a signed APK and AAB
- config/                             -- reference snippets (what setup.py patches)

## Local run (needs Flutter >= 3.38.1, Android SDK, a device or emulator)
    python setup.py --org com.yourname
    flutter test
    flutter run

setup.py runs `flutter create --platforms=android`, adds the AdMob TEST app ID and the app label,
sets minSdk 24 (needed by in_app_purchase) and wires release signing from android/key.properties.
If key.properties is missing, release builds fall back to the debug key so local runs still work.

## Cloud build (no Android Studio)
1. Push this folder to a private GitHub repo. Do NOT commit android/key.properties or any .jks file.
2. Set APP_ORG in .github/workflows/release.yml.
3. Add secrets KEYSTORE_BASE64, KEYSTORE_PASSWORD, KEY_PASSWORD, KEY_ALIAS.
4. Actions tab > Release build > Run workflow. Download the night-shift-release artifact.

## Before publishing
Replace the AdMob test app ID (AndroidManifest.xml) and test interstitial ID (lib/monetization/ad_service.dart),
create Play products premium_monthly and hint_pack_5, host a privacy policy.
