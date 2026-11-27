# Codex

Codex is a Flutter reading, writing, and community platform. The app includes story publishing and reading, author tools, social discovery, chat and channels, audio features, and Firebase-backed profiles and content.

## Project layout

- `lib/screens`, `lib/widgets`: mobile and web user interfaces
- `lib/services`, `lib/providers`: application services and Riverpod state
- `lib/database`: local SQLite and Hive persistence
- `lib/l10n`: source translations; generated localization files are in `lib/gen_l10n`
- `functions`: Firebase Cloud Functions
- `firestore.rules`, `storage.rules`: Firebase access policies
- `android`, `ios`, `macos`, `windows`, `linux`, `web`: Flutter platform projects

## Requirements

- Flutter SDK compatible with Dart `>=3.2.0 <4.0.0`
- Node.js 24 for Firebase Functions
- A Firebase project configured for the app's supported platforms

## Local setup

1. Install Flutter dependencies with `flutter pub get`.
2. Configure Firebase app identifiers and platform files for your own Firebase project. The checked-in `firebase_options.dart` and `google-services.json` currently point to the Codex Firebase project and should be treated as environment-specific configuration.
3. Install Functions dependencies from `functions/` with `npm ci`.
4. Run the app with `flutter run -d <device>`.

Generated localization code is configured by `l10n.yaml` and `pubspec.yaml` (`flutter: generate: true`).

## Firebase deployment

Review the Firestore and Storage rules for your target environment before deployment. Cloud Functions use the `us-central1` region. App Store / Play Store receipt verification and rewarded-ad server verification are not configured in this checkout; purchase buttons and the corresponding server grants are intentionally disabled until those integrations are implemented.

After deploying the Functions and Firestore rules, an administrator should page through the `migratePrivateProfileData` callable to move legacy email and exact birth dates from public user documents into owner-only `users/{uid}/private/account` documents. New sign-ins migrate that user's own record automatically. Gender and age remain in the public profile for discovery and matching features.

## Version

The Flutter package version is maintained in `pubspec.yaml`. The folder name may refer to an older distribution snapshot; use the package version as the source of truth when producing a build.
