import 'package:ritme/services/notification_service.dart';

/// Pengganti NotificationService untuk test tanpa plugin platform.
class FakeNotificationService extends NotificationService {
  @override
  Future<void> init({
    void Function(String? payload)? onTap,
    String? localeCode,
  }) async {}

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<void> scheduleSessionFinished({
    required DateTime finishAt,
    required String title,
    required String body,
    bool exact = true,
  }) async {}

  @override
  Future<void> cancelSessionNotification() async {}

  @override
  Future<void> showTimerCountdown({
    required String modeLabel,
    required DateTime finishAt,
    required String body,
  }) async {}

  @override
  Future<void> showTimerPaused({
    required String modeLabel,
    required Duration remaining,
  }) async {}

  @override
  Future<void> cancelTimerNotification() async {}
}
