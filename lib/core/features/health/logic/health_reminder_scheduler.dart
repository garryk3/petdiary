import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';

/// Планирует системные уведомления о процедурах ветпаспорта.
class HealthReminderScheduler {
  const HealthReminderScheduler(this._notifications);

  final SystemNotificationService _notifications;

  Future<void> syncHealthRecord(
    HealthRecord record, {
    required String body,
  }) async {
    final next = record.nextDate;
    final id = SystemNotificationService.healthRecordNotificationId(record.id);
    if (next == null) {
      await _notifications.cancel(id);
      return;
    }
    final remindOn = next.addDays(-record.reminderDaysBefore);
    await _notifications.scheduleOneShot(
      id: id,
      title: record.title,
      body: body,
      date: DateTime(remindOn.year, remindOn.month, remindOn.day),
      hour: 9,
      minute: 0,
      payload: 'health:${record.id}',
    );
  }

  Future<void> cancelHealthRecord(int recordId) => _notifications.cancel(
    SystemNotificationService.healthRecordNotificationId(recordId),
  );

  Future<void> syncAll(
    List<HealthRecord> records, {
    required String body,
  }) async {
    for (final record in records) {
      await syncHealthRecord(record, body: body);
    }
  }
}
