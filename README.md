# Ritme

A focus and Pomodoro timer app that works entirely on-device. No account, no ads, no tracking.

Developed by Rizal Suryawan.

## Features

- Focus, Short Break, and Long Break timers with configurable durations.
- Local notifications with Pause, Resume, and Skip actions from the lock screen.
- Running sessions are restored after the app is force-closed, and notifications remain scheduled after the device reboots.
- Session history and statistics for the last 7 days.
- Task list with estimates and Pomodoro progress.
- All data is stored locally (SQLite/Drift + SharedPreferences) and can be deleted from Settings.

## Structure

```
lib/
  core/          app constants and theme
  data/          Drift schema and database access
  models/        session, task, and settings models
  repositories/  local storage abstractions
  services/      timer, audio, local notifications
  viewmodels/    app state (MVVM + Provider)
  views/         Focus, History, Tasks, Settings screens
  widgets/       UI components
```

## Running

Use Flutter stable with the Dart version specified in `pubspec.yaml` (Dart 3.12+).

```sh
flutter pub get
flutter run
flutter test
flutter analyze
```

After changing the Drift tables in `lib/data/app_database.dart`, regenerate the code:

```sh
dart run build_runner build
```

## Release Signing

Release builds **must** use your own keystore; Gradle will fail if `android/key.properties` does not exist.

1. Create a keystore and store it outside the repository, e.g. `~/keystore/ritme-upload.jks`.
2. Create `android/key.properties` (already gitignored):

   ```properties
   storeFile=/home/NAME/keystore/ritme-upload.jks
   storePassword=...
   keyAlias=ritme
   keyPassword=...
   ```

3. Back up the keystore and passwords in a secure place. Losing the keystore means you cannot update the app on the Play Store (unless you reset the key via Play App Signing).
4. Build:

   ```sh
   flutter build appbundle --release
   ```

The resulting AAB is located at `build/app/outputs/bundle/release/app-release.aab`.

## Play Store

- `applicationId`: `com.rizalsuryawan.ritme` — do not change after the first release.
- Permissions: notifications, exact alarm, boot completed, vibrate, wake lock. No internet or location access in the release build.
- Data Safety: no data is collected or shared; all data is stored on-device and is removed when the app is uninstalled.
- Privacy policy: upload `docs/privacy-policy.md` to a public URL (e.g. GitHub Pages), then include its link in Play Console.
- Before releasing: upload the AAB to Internal Testing and test the timer, notifications, session recovery, reboot, and data deletion on a real device.
