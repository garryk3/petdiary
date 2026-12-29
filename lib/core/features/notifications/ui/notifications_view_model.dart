import 'dart:async';

import 'package:petdiary/core/features/notifications/domain/notification.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel ленты уведомлений.
class NotificationsViewModel {
  NotificationsViewModel({required this.repository});

  final NotificationRepository repository;

  final Signal<List<AppNotification>> items = signal(const []);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<AppNotification>>? _subscription;
  bool _disposed = false;

  void init() {
    _subscription?.cancel();
    loading.value = true;
    failed.value = false;
    _subscription = repository.watchAll().listen(
      (list) {
        if (_disposed) return;
        items.value = list;
        loading.value = false;
        failed.value = false;
      },
      onError: (Object _) {
        if (_disposed) return;
        loading.value = false;
        failed.value = true;
      },
    );
  }

  Future<void> markRead(int id) => repository.markRead(id);

  Future<void> markAllRead() => repository.markAllRead();

  Future<void> clearAll() => repository.clearAll();

  void dispose() {
    _disposed = true;
    unawaited(_subscription?.cancel());
    _subscription = null;
  }
}
