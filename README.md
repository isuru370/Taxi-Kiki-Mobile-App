# Taxi Kiki

Flutter app for a Kuwait taxi service: call, WhatsApp quote request, and a map to send your pickup point.

## First-time setup (secrets are NOT in git)

1. Create a **new** Google Maps key (the old one was public on GitHub - delete it in Google Cloud).
   Restrict it: Android apps (`com.fernando.taxikiki` + SHA-1 of your upload key **and** the Play App Signing key) and iOS bundle id. Enable "Maps SDK for Android" / "Maps SDK for iOS".
2. Android: add to `android/local.properties`
   `MAPS_API_KEY=your_new_key`
3. iOS: copy `ios/Flutter/Secrets.xcconfig.example` to `ios/Flutter/Secrets.xcconfig` and put the key in it.
4. Release signing: create `android/key.properties` (storeFile, storePassword, keyAlias, keyPassword). Never commit it.

## Build for Play Store

```
flutter pub get
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`
(targetSdk 36, versionCode 5 / 1.1.0. Increase `versionCode` in `android/app/build.gradle` for every upload.)

## Change business details

Phone, website and e-mail are in `lib/config/app_config.dart`.
