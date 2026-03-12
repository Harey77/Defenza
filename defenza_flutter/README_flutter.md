# DEFENZA Flutter App - Setup Instructions

## 1. Project Ready
All code created in `defenza_flutter/`

## 2. Flutter Setup (if not done)
```
flutter doctor
```

## 3. Dependencies
```
cd defenza_flutter
flutter pub get
```

## 4. Firebase
```
flutterfire configure
```
- Add Android app
- Download `google-services.json` to `android/app/`

## 5. Google Maps
```
# android/app/build.gradle
android {
  ...
}
dependencies {
  implementation 'com.google.android.gms:play-services-maps:18.2.0'
}
```

API Key in `android/app/src/main/AndroidManifest.xml`

## 6. Permissions OK (AndroidManifest.xml ready)

## 7. Run
```
flutter run
```

## 8. iOS (Mac)
```
open ios/Runner.xcworkspace
# Add google-services.plist to Runner/
# Maps API key in AppDelegate.swift
```

**Complete!** All features coded: BLE, Firebase, SOS flow, maps, voice, contacts.

Test on device (BLE needs physical Android).

