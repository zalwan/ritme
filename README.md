# Ritme

Aplikasi fokus dan Pomodoro timer yang bekerja sepenuhnya di perangkat. Tanpa akun, tanpa iklan, tanpa pelacakan.

Dikembangkan oleh Rizal Suryawan.

## Fitur

- Timer Fokus, Istirahat pendek, dan Istirahat panjang dengan durasi yang bisa diatur.
- Notifikasi lokal dengan aksi Jeda, Lanjutkan, dan Lewati dari layar kunci.
- Sesi berjalan dipulihkan setelah aplikasi ditutup paksa, dan notifikasi tetap terjadwal setelah perangkat menyala ulang.
- Riwayat sesi dan statistik 7 hari terakhir.
- Daftar tugas dengan estimasi dan progres Pomodoro.
- Semua data tersimpan lokal (SQLite/Drift + SharedPreferences) dan bisa dihapus dari Setelan.

## Struktur

```
lib/
  core/          konstanta aplikasi dan tema
  data/          skema dan akses database Drift
  models/        model sesi, tugas, dan pengaturan
  repositories/  abstraksi penyimpanan lokal
  services/      timer, audio, notifikasi lokal
  viewmodels/    state aplikasi (MVVM + Provider)
  views/         layar Fokus, Riwayat, Tugas, Pengaturan
  widgets/       komponen UI
```

## Menjalankan

Gunakan Flutter stable dengan Dart sesuai `pubspec.yaml` (Dart 3.12+).

```sh
flutter pub get
flutter run
flutter test
flutter analyze
```

Setelah mengubah tabel Drift di `lib/data/app_database.dart`, regenerasi kode:

```sh
dart run build_runner build
```

## Tanda tangan rilis

Build rilis **wajib** memakai keystore sendiri; Gradle akan gagal jika `android/key.properties` tidak ada.

1. Buat keystore dan simpan di luar repositori, misalnya `~/keystore/ritme-upload.jks`.
2. Buat `android/key.properties` (sudah di-ignore oleh git):

   ```properties
   storeFile=/home/NAMA/keystore/ritme-upload.jks
   storePassword=...
   keyAlias=ritme
   keyPassword=...
   ```

3. Cadangkan keystore dan password di tempat aman. Kehilangan keystore berarti tidak bisa memperbarui aplikasi di Play Store (kecuali reset kunci lewat Play App Signing).
4. Build:

   ```sh
   flutter build appbundle --release
   ```

Hasil AAB ada di `build/app/outputs/bundle/release/app-release.aab`.

## Play Store

- `applicationId`: `com.rizalsuryawan.ritme` — jangan diubah setelah rilis pertama.
- Izin: notifikasi, alarm presisi, boot selesai, getar, wake lock. Tidak ada akses internet maupun lokasi di build rilis.
- Data Safety: tidak ada data yang dikumpulkan atau dibagikan; semua data tersimpan di perangkat dan hilang saat aplikasi dihapus.
- Kebijakan privasi: unggah `docs/privacy-policy.md` ke URL publik (misalnya GitHub Pages) lalu cantumkan tautannya di Play Console.
- Sebelum rilis: unggah AAB ke Internal Testing, uji timer, notifikasi, pemulihan sesi, reboot, dan hapus data di perangkat nyata.
