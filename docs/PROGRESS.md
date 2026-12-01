# Sprouty – Progress Log

Newest entries on top. Updated after every work step.

## Next step

1. Owner connects the Android test phone via USB with USB debugging enabled; check with `adb devices`.
2. Design the data model (Drift schema) based on `docs/FEATURES.md`: draft with ER diagram for review first, then implementation.
3. Design step (navigation, screens, mockups) — navigation explicitly to be discussed in detail.

## Open questions

- Trademark check for the name "Sprouty" (DPMA/EUIPO) and domain `sprouty.de`; Play Store search for "sprouty" showed no app with that name (2026-12-01, superficial check only)
- Design direction (Material 3 default vs. custom design)
- Mapping city/postcode → coordinates for Bright Sky without GPS and without a paid geocoding service (e.g. bundled postcode list)
- Monetization model (later)

## Log

### 2026-12-01 – Feature specification
- Collected further feature ideas and classified them (V1 / model-only / later).
- New for V1: season planning/to-dos, wish list + calendar of own plans, companion planting, simple propagation (parent plant), pests & diseases, scan quick actions, batch actions, photo time-lapse, overwintering.
- Later: home-screen widget, vacation plan sharing, cost analysis (price fields already in model), reports/export.
- Specified all V1 features in detail → `docs/FEATURES.md` (F1–F16).

### 2026-12-01 – GitHub & CI
- Initial commit `52ec171` pushed to private repo https://github.com/imaging-mango-tilt/sprouty (branch `main`).
- This repo authenticates as GitHub user `imaging-mango-tilt` via repo-local `credential.https://github.com.username`; other repos on this machine keep the global account.
- First CI run (#1) passed in 2m 6s: code generation, format check, analyze, tests.

### 2026-12-01 – Project scaffold
- Flutter project created (Android only for now; iOS can be added with `flutter create --platforms ios .`).
- Package / applicationId `de.sprouty.app`; app label "Sprouty". Play Store: no published app under this ID (HTTP 404, 2026-12-01).
- Strict linting (strict casts/inference/raw types + extra rules).
- Localization DE/EN via ARB files + `flutter gen-l10n`; widget tests verify both languages.
- Drift base: empty `AppDatabase` (schema v1) with in-memory test.
- GitHub Actions CI: generate code → format check → analyze → test.
- Git repo initialized on `main` (no commit yet); generated code gitignored; LF line endings enforced.
- Verified locally: `flutter analyze` clean, 3/3 tests pass, `flutter build apk --debug` succeeds (package `de.sprouty.app`, label "Sprouty").
- Installed NDK 28.2.13676358 (CMake 3.22.1 auto-installed by Gradle). Known issue: `sdkmanager.bat` (cmdline-tools 23) splits package names at `;`, so automatic installs of `ndk;…`/`platforms;…` fail — install via `sdkmanager --package_file=<file>` instead.

### 2026-12-01 – Development environment
- Flutter 3.50.1 (stable, Dart 3.14.0) cloned to `C:\Users\timod\dev\flutter`; analytics disabled.
- Existing Android Studio + SDK reused; added cmdline-tools (latest), platform android-36, build-tools 36.0.0.
- Flutter uses Android Studio's bundled JDK (`flutter config --jdk-dir`), because the system Java 27 is too new for Gradle.
- User env: `PATH` += Flutter `bin` + `platform-tools`; `ANDROID_HOME` set.
- Desktop targets (Windows/Linux/macOS) disabled in Flutter config; Android and web remain.
- VS Code extensions Dart + Flutter installed.
- `flutter doctor`: no issues. Emulator `Medium_Phone` (API 36) available; physical phone not yet connected.

### 2026-12-01 – Project framework and requirements
- Interviewed owner on project framework and app concept.
- Decided: Flutter + Drift, local-first with sync-ready schema and backup export, name "Sprouty", DE+EN UI, tests/CI/linting, GDPR-minimal design.
- Researched external data sources: own curated plant database chosen (Perenual et al. rejected for license/cost/language reasons); Bright Sky (DWD) chosen for weather.
- Wrote `docs/REQUIREMENTS.md`, `CLAUDE.md`, this file.
