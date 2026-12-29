# AGENTS.md

Instructions for AI coding agents working in this repository. Follow these rules for every change.

## Project Overview

**Ritme** is a fully on-device (local-first) focus and Pomodoro timer app for Android, built with Flutter. No account, no ads, no tracking, no internet access in the release build. All data lives on the device.

| Item | Value |
| --- | --- |
| Framework | Flutter (stable), Dart `^3.12.2` (see `pubspec.yaml`) |
| State management | MVVM with Provider |
| Local storage | Drift/SQLite + SharedPreferences |
| Notifications / audio | `flutter_local_notifications`, `audioplayers` |
| `applicationId` | `com.rizalsuryawan.ritme` — **never change after the first release** |
| Remote | `origin` → `https://github.com/zalwan/ritme.git`, branch `main` |

## Architecture

```
lib/
  core/          app constants and theme
  data/          Drift schema and database access (app_database.dart)
  models/        session, task, timer mode, and settings models
  repositories/  local storage abstractions and implementations
  services/      timer, audio, and local notifications
  viewmodels/    app state (Timer, Task, History, Settings)
  views/         Home (timer), History, Tasks, Settings screens
  widgets/       reusable UI components
test/            unit and widget tests
docs/            privacy-policy.md
```

Layering flows one way: **views → viewmodels → repositories/services → data**. Put new feature code in the matching layer instead of bypassing it, and reuse the existing patterns in each layer.

## Commands

```sh
flutter pub get
flutter run                 # add -d <deviceId> to pick a device, e.g. -d emulator-5554
flutter test
flutter analyze
dart run build_runner build # regenerate Drift code after schema changes
dart run flutter_launcher_icons  # regenerate app icons after icon changes
```

Notes:

- After changing Drift tables in `lib/data/app_database.dart`, always regenerate and commit the generated `app_database.g.dart`. **Never edit generated files manually.**
- If `flutter devices` / `flutter run` hangs with no CPU usage, a stale network ADB device (e.g. an unresponsive Waydroid at `192.168.x.x:5555`) is likely blocking `adb shell getprop`. Run `adb devices -l`, then `adb disconnect <address>` for the stale device and try again.

## Language Rules

- **Commit messages must be in English**, using Conventional Commits style (see Git Rules below).
- **Documentation must be in English**: `README.md`, this file, and anything under `docs/`.
- Code identifiers stay in English, following existing naming. Keep user-facing UI strings in the app's current language unless the task explicitly asks to change localization.

## Git Rules

- Write every commit message in **English**, Conventional Commits style, imperative mood:

  ```
  feat(timer): add long break session recovery after reboot
  fix: restore running session after force-close
  docs: translate README to English
  refactor: extract notification scheduling into NotificationService
  test: add timer service pause/resume cases
  chore: bump version to 1.0.1
  ```

  Short subject line; add an English body only when the *why* is not obvious. Do not write commit messages in Indonesian (older history contains Indonesian messages — leave history as-is unless explicitly asked to rewrite it).
- Check `git status` before committing and stage only the files intended for that commit.
- Run `flutter analyze` and `flutter test` before committing code changes.
- Never commit secrets or local files: `android/key.properties`, `*.jks`, `*.keystore`, `.env*`, `android/local.properties` (already gitignored — keep it that way).
- Never force-push or rewrite shared history unless explicitly asked.

## Hard Constraints

- **Local-first privacy:** no network calls, analytics, ads, or accounts. Do not add permissions without clear justification. All data must remain on-device and deletable from Settings.
- **Timer reliability:** running sessions must survive force-close and device reboot, and local notifications must stay scheduled. Test timer, notifications, session recovery, and reboot behavior before release.
- **Release signing:** release builds require the developer's own keystore stored *outside* the repo, referenced from a local `android/key.properties`. Gradle failing without it is expected — never commit a keystore or passwords to work around it.
- **Play Store identity:** keep `applicationId` (`com.rizalsuryawan.ritme`) unchanged.

## Workflow

1. Inspect the relevant code before editing; assume unfamiliar code may be intentional user work.
2. Make the smallest change that satisfies the request, consistent with the layering above.
3. Verify with `flutter analyze` and `flutter test` (plus `flutter run` on a device/emulator when UI or timer behavior changes).
4. Summarize the change briefly, then commit with an English Conventional Commit message if asked to commit.
