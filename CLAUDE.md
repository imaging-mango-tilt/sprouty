# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

Sprouty is a commercial garden/plant-tracking app (Flutter, Android first; iOS possibly later). Full requirements and architecture: [docs/REQUIREMENTS.md](docs/REQUIREMENTS.md). Detailed V1 feature spec (F1–F16, what is V1 / model-only / later): [docs/FEATURES.md](docs/FEATURES.md). Current state and next steps: [docs/PROGRESS.md](docs/PROGRESS.md) — read it at the start of every session.

Android package / applicationId: `de.sprouty.app` (permanent once published). Flutter SDK lives at `C:\Users\timod\dev\flutter` (stable, pinned to the same version in CI).

## Working agreement (from the project owner)

- **After every step:** update `docs/PROGRESS.md`, explain to the owner what was implemented and which features it enables, and recommend the next step.
- **Always ask** when anything is unclear or an instruction is imprecise — do not guess or silently pick a direction.
- Talk to the owner in **German**. Code, comments, identifiers, commit messages and docs are in **English**.
- Decisions recorded in REQUIREMENTS.md are settled; changing them needs the owner's agreement.
- **Always apply current best practice** to code, folder structure and every other technical aspect (architecture, testing, security, performance, accessibility, build/CI, dependencies). Reference points: [Effective Dart](https://dart.dev/effective-dart), Flutter's [app architecture guide](https://docs.flutter.dev/app-architecture), official Android/Play guidelines. Do not take shortcuts for speed; if a deviation is unavoidable, explain why and get the owner's OK. Where several best practices compete (e.g. state management approach), present the options with a recommendation and let the owner decide.

## Commands

Generated code (`*.g.dart`, `lib/l10n/app_localizations*.dart`) is gitignored — run build_runner and gen-l10n after cloning and after changing Drift tables or ARB files. CI (`.github/workflows/ci.yml`) runs generate → format check → analyze → test; keep all four green locally before committing.

```powershell
flutter pub get                                   # install dependencies
flutter analyze                                   # lint / static analysis (must be clean)
dart format lib test                              # format (CI fails on unformatted code)
flutter test                                      # all unit + widget tests
flutter test test/path/to/file_test.dart          # single test file
flutter test --plain-name "name of test"          # single test by name
dart run build_runner build --delete-conflicting-outputs   # regenerate Drift (and other) generated code
flutter gen-l10n                                  # regenerate localizations from ARB files
flutter run                                       # run on connected device/emulator
flutter build apk --debug                         # verify the Android build
```

## Code layout

- `lib/main.dart` → `lib/app.dart` (`SproutyApp`: theme, localization, home)
- `lib/data/database/` — Drift `AppDatabase`; takes an optional `QueryExecutor` so tests use `NativeDatabase.memory()`
- `lib/l10n/app_en.arb` (template) + `app_de.arb` — every key must exist in both
- `test/` mirrors `lib/`

Flutter 3.50 note: Material widgets come from the `material_ui` package (`import 'package:material_ui/material_ui.dart'`), not `package:flutter/material.dart`. `GlobalMaterialLocalizations` is exported by `material_ui`; use `...GlobalMaterialLocalizations.delegates` (plural) so Cupertino/widgets localizations for `de` are included.

## Architecture rules

- **Local-first:** the Drift (SQLite) database on the device is the single source of truth; the app must work fully offline.
- **Sync-ready schema** (cloud sync comes later): UUID primary keys, `createdAt`/`updatedAt`/`deletedAt` on every table, soft delete only, photos stored as files and referenced by ID. Every schema change needs a Drift migration plus a migration test.
- **Repository layer:** UI/state code never accesses Drift directly; repositories are the only data access point (so a sync backend can be added behind them).
- **Swappable external services:** weather access goes through an interface. Current implementation: Bright Sky (DWD data, Germany only, attribution "Deutscher Wetterdienst" must be shown in the app). Location is a manually entered city/postcode — never request GPS permission.
- **Plant knowledge** comes from a curated DE/EN species database bundled with the app, plus user-created species. Do not integrate external plant APIs (license/cost reasons, see REQUIREMENTS §6).
- **History is the core feature:** state changes on a plant (move, repot, substrate change, fertilizing, harvest…) are recorded as events, not overwritten in place.
- **i18n:** no hard-coded user-facing strings; every string goes into both German and English ARB files.
- **Premium-ready:** monetization is undecided — keep features modular so they can be gated later; do not hard-wire payment logic.
- **GDPR:** collect no personal data beyond what a feature strictly needs; no analytics/tracking SDKs without the owner's approval.
