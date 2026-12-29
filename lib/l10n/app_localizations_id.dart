// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Ritme: Fokus & Pomodoro Timer';

  @override
  String get appTagline => 'Fokus dan jeda di ritme yang tepat.';

  @override
  String get navFocus => 'Fokus';

  @override
  String get navHistory => 'Riwayat';

  @override
  String get navTasks => 'Tugas';

  @override
  String get navSettings => 'Setelan';

  @override
  String get cancel => 'Batal';

  @override
  String get close => 'Tutup';

  @override
  String get save => 'Simpan';

  @override
  String get delete => 'Hapus';

  @override
  String get undo => 'Urungkan';

  @override
  String get modeFocus => 'Fokus';

  @override
  String get modeShortBreak => 'Istirahat Pendek';

  @override
  String get modeLongBreak => 'Istirahat Panjang';

  @override
  String get segmentShortBreak => 'Istirahat';

  @override
  String get segmentLongBreak => 'Panjang';

  @override
  String get timerStatusIdle => 'Tekan mulai untuk fokus';

  @override
  String get timerStatusRunning => 'Sedang berjalan…';

  @override
  String get timerStatusPaused => 'Jeda — tekan lanjutkan';

  @override
  String get timerStatusFinished => 'Sesi selesai. Kerja bagus!';

  @override
  String finishAtTime(String time) {
    return 'Selesai pukul $time';
  }

  @override
  String get taskSelectorLabel => 'Tugas aktif';

  @override
  String get noTask => 'Tanpa tugas';

  @override
  String taskProgress(int completed, int estimated) {
    return '$completed/$estimated sesi';
  }

  @override
  String get createTaskHint =>
      'Buat tugas di tab Tugas untuk menghubungkan sesi fokusmu.';

  @override
  String sessionCompletedNotice(String mode) {
    return 'Sesi $mode selesai. Kerja bagus!';
  }

  @override
  String sessionCompletedTaskReachedNotice(String mode, String task) {
    return 'Sesi $mode selesai. \"$task\" mencapai estimasi!';
  }

  @override
  String sessionSkippedNotice(String mode) {
    return 'Sesi $mode dilewati.';
  }

  @override
  String notificationSessionFinishedTitle(String mode) {
    return 'Sesi $mode selesai';
  }

  @override
  String notificationSessionFinishedBody(String mode) {
    return 'Waktu $mode sudah habis. Buka Ritme untuk melanjutkan.';
  }

  @override
  String notificationTimeRemaining(String remaining, String time) {
    return 'Sisa waktu $remaining • selesai pukul $time';
  }

  @override
  String notificationRemainingTime(String remaining) {
    return 'Sisa waktu $remaining';
  }

  @override
  String get notifChannelSessionName => 'Sesi Pomodoro';

  @override
  String get notifChannelSessionDesc => 'Pengingat sesi Pomodoro selesai';

  @override
  String get notifChannelTimerName => 'Timer Berjalan';

  @override
  String get notifChannelTimerDesc =>
      'Status hitung mundur sesi yang sedang berjalan';

  @override
  String get notifActionPause => 'Jeda';

  @override
  String get notifActionResume => 'Lanjutkan';

  @override
  String get notifActionSkip => 'Lewati';

  @override
  String notifSessionRunningTitle(String mode) {
    return 'Sesi $mode berjalan';
  }

  @override
  String notifSessionPausedTitle(String mode) {
    return 'Sesi $mode dijeda';
  }

  @override
  String get tasksEmptyTitle => 'Belum ada tugas';

  @override
  String get tasksEmptyBody =>
      'Tekan tombol Tugas baru untuk mencatat pekerjaan yang ingin kamu selesaikan.';

  @override
  String get newTask => 'Tugas baru';

  @override
  String get editTask => 'Ubah tugas';

  @override
  String get taskNameLabel => 'Nama tugas';

  @override
  String get taskNameHint => 'cth. Menulis laporan mingguan';

  @override
  String get taskNotesLabel => 'Catatan (opsional)';

  @override
  String get estimatedPomodorosLabel => 'Estimasi Pomodoro';

  @override
  String taskDeleted(String name) {
    return 'Tugas \"$name\" dihapus.';
  }

  @override
  String get deleteTaskTitle => 'Hapus tugas?';

  @override
  String deleteTaskBody(String name) {
    return 'Tugas \"$name\" akan dihapus permanen.';
  }

  @override
  String get estimateReachedNote =>
      'Estimasi tercapai — tandai selesai bila sudah beres.';

  @override
  String get historyTitle => 'Riwayat sesi';

  @override
  String get historyEmptyCount => 'Belum ada sesi yang tercatat.';

  @override
  String historyCount(int count) {
    return '$count sesi tercatat di perangkat ini.';
  }

  @override
  String get historyEmptyTitle => 'Belum ada riwayat';

  @override
  String get historyEmptyBody =>
      'Selesaikan sesi fokus pertamamu dari menu Fokus, lalu riwayatnya akan muncul di sini.';

  @override
  String get deleteSessionTitle => 'Hapus sesi?';

  @override
  String deleteSessionBody(String mode, String time) {
    return 'Sesi $mode pukul $time akan dihapus dari riwayat.';
  }

  @override
  String get sessionDeleted => 'Sesi dihapus dari riwayat.';

  @override
  String sessionDetailPlanned(int minutes) {
    return 'Durasi terencana: $minutes menit';
  }

  @override
  String sessionDetailActual(String duration) {
    return 'Durasi aktual: $duration';
  }

  @override
  String get sessionDetailStatusCompleted => 'Status: Selesai penuh';

  @override
  String get sessionDetailStatusSkipped => 'Status: Dilewati / sebagian';

  @override
  String sessionTaskLabel(String task) {
    return 'Tugas: $task';
  }

  @override
  String get statTodayFocus => 'Fokus hari ini';

  @override
  String get statTotalFocusSessions => 'Total sesi fokus';

  @override
  String get statTotalFocusTime => 'Total waktu fokus';

  @override
  String get last7DaysTitle => '7 hari terakhir';

  @override
  String get last7DaysSubtitle => 'Menit fokus per hari (hari ini di kanan).';

  @override
  String get statTipEmpty =>
      'Mulai sesi fokus pertamamu untuk melihat statistik mingguan di sini.';

  @override
  String get statTipConsistent =>
      'Konsistensi kecil setiap hari mengalahkan sesi panjang yang jarang. Pertahankan ritmenya!';

  @override
  String get settingsDurationTitle => 'Durasi (menit)';

  @override
  String get settingsShortBreak => 'Istirahat pendek';

  @override
  String get settingsLongBreak => 'Istirahat panjang';

  @override
  String get longBreakIntervalLabel =>
      'Interval istirahat panjang (setiap … sesi)';

  @override
  String minutesShort(int minutes) {
    return '$minutes mnt';
  }

  @override
  String get settingsAutomationTitle => 'Otomatisasi';

  @override
  String get autoStartBreaksTitle => 'Mulai istirahat otomatis';

  @override
  String get autoStartBreaksSubtitle =>
      'Langsung masuk mode istirahat setelah fokus selesai';

  @override
  String get autoStartFocusTitle => 'Mulai fokus otomatis';

  @override
  String get autoStartFocusSubtitle =>
      'Langsung fokus lagi setelah istirahat selesai';

  @override
  String get settingsSessionEndTitle => 'Sesi selesai';

  @override
  String get soundOnFinishTitle => 'Bunyi selesai';

  @override
  String get soundOnFinishSubtitle => 'Putar bunyi singkat saat sesi berakhir';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageIndonesian => 'Bahasa Indonesia';

  @override
  String get settingsDataTitle => 'Data & tentang';

  @override
  String get aboutRitme => 'Tentang Ritme';

  @override
  String get aboutSubtitle => 'Versi aplikasi dan kredit';

  @override
  String get versionUnavailable => 'Versi tidak tersedia';

  @override
  String versionLabel(String version, String build) {
    return 'Versi $version ($build)';
  }

  @override
  String get developedBy => 'Dikembangkan oleh';

  @override
  String get deleteAllData => 'Hapus semua data';

  @override
  String get deleteAllDataSubtitle =>
      'Menghapus riwayat sesi, tugas, dan pengaturan dari perangkat ini.';

  @override
  String get deleteAllConfirmTitle => 'Hapus semua data?';

  @override
  String get deleteAllConfirmBody =>
      'Semua riwayat sesi, tugas, dan pengaturan akan dihapus permanen dari perangkat ini. Tindakan ini tidak bisa dibatalkan.';

  @override
  String get dataDeleted => 'Semua data sudah dihapus.';

  @override
  String get settingsNote =>
      'Semua data tersimpan di perangkat ini. Perubahan durasi diterapkan saat timer dalam keadaan idle.';

  @override
  String get welcomeTitle => 'Selamat datang di Ritme';

  @override
  String get welcomeBody =>
      'Fokus, jeda, dan selesaikan tugasmu dengan ritme yang tepat.\n\nMulai sesi fokus, atur durasi sesuai kebutuhan, lalu pantau progres belajarmu di menu Riwayat.';

  @override
  String get welcomeStart => 'Mulai';

  @override
  String get tooltipReset => 'Reset';

  @override
  String get tooltipSkipSession => 'Lewati sesi';
}
