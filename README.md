# Edge of Mind Flutter Firebase Starter

A complete pure-Flutter starter app that connects to an existing Firebase project and demonstrates:

- Firebase initialization (iOS + Android)
- Email/password auth (register + login + logout)
- Optional Google Sign-In
- Firestore CRUD for user-specific notes

## 1) Prerequisites

- Flutter SDK installed
- Existing Firebase project with iOS + Android apps already created
- Firebase config files downloaded:
  - `GoogleService-Info.plist` (iOS)
  - `google-services.json` (Android)

## 2) Add Firebase config files

- Place Android config file at: `android/app/google-services.json`
- Place iOS config file at: `ios/Runner/GoogleService-Info.plist`

> The app uses `Firebase.initializeApp()` with platform config files, so no generated `firebase_options.dart` is required.

## 3) Platform setup notes

### Android

This repo already includes `com.google.gms.google-services` plugin entries in Gradle files:
- `android/build.gradle`
- `android/app/build.gradle`

### iOS

If using `flutterfire_cli`, it usually updates iOS settings automatically. For manual setup, ensure:
- `GoogleService-Info.plist` is added to the `Runner` target in Xcode.
- iOS deployment target is compatible with Firebase plugins (12.0+ recommended).

## 4) Run

```bash
flutter pub get
flutter run
```

## 5) Features in UI

- Register with email/password
- Login with email/password
- Google Sign-In button (if configured)
- Logout
- Create, edit, delete Firestore notes scoped to the logged-in user

Firestore data path used:
`users/{uid}/notes/{noteId}`
