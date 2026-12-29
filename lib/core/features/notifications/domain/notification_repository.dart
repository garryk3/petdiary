import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/notifications/domain/notification.dart';

/// Repository ленты уведомлений приложения.
abstract interface class NotificationRepository {
  Stream<List<AppNotification>> watchAll();

  Stream<int> watchUnreadCount();

  /// Идемпотентно добавляет событие по [dedupeKey].
  Future<void> addIfAbsent({
    required AppNotificationType type,
    required LocalDate occurredOn,
    required String dedupeKey,
    required Map<String, Object?> payload,
  });

  Future<void> markRead(int id);

  Future<void> markAllRead();

  /// Мягкая очистка ленты после просмотра пользователем.
  Future<void> clearAll();
}
