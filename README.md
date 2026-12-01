# Sprouty

Garden and plant tracking app (Flutter, Android first). Keeps the complete history of every plant — sowing, repotting, substrate, fertilizer, location, harvest — and reminds you when to water, fertilize and repot.

- Requirements: [docs/REQUIREMENTS.md](docs/REQUIREMENTS.md)
- Progress & next steps: [docs/PROGRESS.md](docs/PROGRESS.md)

## Getting started

Generated code (Drift, localizations) is not committed. After cloning:

```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
flutter test
flutter run
```
