import 'package:petdiary/core/notifications/battery_optimization.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';
import 'package:signals/signals.dart';

/// Вид ошибки секции «Уведомления» (без текста; локализуется на экране).
enum NotificationErrorKind { checkFailed, requestFailed, batteryRequestFailed }

/// Контроллер секции «Уведомления» в настройках.
///
/// Проверяет и запрашивает разрешения на уведомления, точные будильники и
/// исключение из оптимизации батареи (адаптировано из FitnessAppAI).
class NotificationSettingsViewModel {
  NotificationSettingsViewModel({
    required this.service,
    BatteryOptimizationGateway? batteryOptimization,
  }) : _batteryOptimization =
           batteryOptimization ?? const MethodChannelBatteryOptimization();

  final SystemNotificationService service;
  final BatteryOptimizationGateway _batteryOptimization;

  final Signal<bool> isLoading = signal(false);
  final Signal<NotificationPermissionStatus?> status =
      signal<NotificationPermissionStatus?>(null);
  final Signal<NotificationErrorKind?> error = signal<NotificationErrorKind?>(
    null,
  );

  /// Исключено ли приложение из оптимизации батареи: `null` — статус
  /// недоступен (не Android, канал не отвечает), плитка не показывается.
  final Signal<bool?> batteryOptimizationExempt = signal<bool?>(null);

  bool _disposed = false;

  Future<void> load({bool silent = false}) async {
    if (!(silent && status.value != null)) {
      isLoading.value = true;
    }
    error.value = null;
    try {
      final result = await service.checkPermissions();
      if (_disposed) return;
      status.value = result;
    } catch (_) {
      if (_disposed) return;
      error.value = NotificationErrorKind.checkFailed;
    }
    try {
      final battery = await _batteryOptimization.isIgnoring();
      if (_disposed) return;
      batteryOptimizationExempt.value = battery;
    } catch (_) {
      if (_disposed) return;
      batteryOptimizationExempt.value = null;
    } finally {
      if (!_disposed) isLoading.value = false;
    }
  }

  Future<void> requestNotifications() async {
    await _request(service.requestNotificationsPermission);
  }

  Future<void> requestExactAlarms() async {
    await _request(service.requestExactAlarmsPermission);
  }

  Future<void> requestBatteryOptimization() async {
    isLoading.value = true;
    error.value = null;
    try {
      final result = await _batteryOptimization.request();
      if (_disposed) return;
      batteryOptimizationExempt.value = result;
    } catch (_) {
      if (_disposed) return;
      error.value = NotificationErrorKind.batteryRequestFailed;
    } finally {
      if (!_disposed) isLoading.value = false;
    }
  }

  Future<void> _request(
    Future<NotificationPermissionStatus> Function() action,
  ) async {
    isLoading.value = true;
    error.value = null;
    try {
      final result = await action();
      if (_disposed) return;
      status.value = result;
    } catch (_) {
      if (_disposed) return;
      error.value = NotificationErrorKind.requestFailed;
    } finally {
      if (!_disposed) isLoading.value = false;
    }
  }

  void dispose() {
    _disposed = true;
  }
}
