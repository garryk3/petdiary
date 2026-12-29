import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/notifications/data/notification_repository_impl.dart';
import 'package:petdiary/core/features/notifications/domain/notification.dart';
import 'package:petdiary/core/notifications/battery_optimization.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';
import 'package:petdiary/core/features/settings/ui/notification_settings_view_model.dart';

final class _FakeSystemNotifications extends SystemNotificationService {
  NotificationPermissionStatus status = const NotificationPermissionStatus(
    notificationsEnabled: false,
    exactAlarmsEnabled: false,
  );
  int checkCalls = 0;
  int requestNotificationCalls = 0;
  int requestExactCalls = 0;
  bool throwOnCheck = false;
  bool throwOnRequest = false;

  @override
  Future<NotificationPermissionStatus> checkPermissions() async {
    checkCalls++;
    if (throwOnCheck) throw Exception('check failed');
    return status;
  }

  @override
  Future<NotificationPermissionStatus> requestNotificationsPermission() async {
    requestNotificationCalls++;
    if (throwOnRequest) throw Exception('request failed');
    status = const NotificationPermissionStatus(
      notificationsEnabled: true,
      exactAlarmsEnabled: false,
    );
    return status;
  }

  @override
  Future<NotificationPermissionStatus> requestExactAlarmsPermission() async {
    requestExactCalls++;
    if (throwOnRequest) throw Exception('exact failed');
    status = const NotificationPermissionStatus(
      notificationsEnabled: true,
      exactAlarmsEnabled: true,
    );
    return status;
  }
}

final class _FakeBattery implements BatteryOptimizationGateway {
  bool? ignoring = false;
  bool? requestResult = true;
  bool throwOnRequest = false;

  @override
  Future<bool?> isIgnoring() async => ignoring;

  @override
  Future<bool?> request() async {
    if (throwOnRequest) throw Exception('battery failed');
    return requestResult;
  }
}

void main() {
  group('NotificationRepository + БД', () {
    late AppDatabase db;
    late NotificationRepositoryImpl repo;

    setUp(() {
      db = AppDatabase(executor: NativeDatabase.memory());
      repo = NotificationRepositoryImpl(db.notificationsDao);
    });

    tearDown(() => db.close());

    test('addIfAbsent дедуплицирует по dedupeKey', () async {
      final today = LocalDate(2026, 12, 29);
      await repo.addIfAbsent(
        type: AppNotificationType.entryAdded,
        occurredOn: today,
        dedupeKey: 'entry_added_1',
        payload: {'title': 'Прогулка'},
      );
      await repo.addIfAbsent(
        type: AppNotificationType.entryAdded,
        occurredOn: today,
        dedupeKey: 'entry_added_1',
        payload: {'title': 'Прогулка'},
      );
      final items = await repo.watchAll().first;
      expect(items, hasLength(1));
      expect(items.single.type, AppNotificationType.entryAdded);
      expect(items.single.stringPayload('title'), 'Прогулка');
      expect(items.single.isUnread, isTrue);
    });

    test('unread count, markRead, markAllRead, clearAll', () async {
      final today = LocalDate(2026, 12, 29);
      await repo.addIfAbsent(
        type: AppNotificationType.petAdded,
        occurredOn: today,
        dedupeKey: 'pet_1',
        payload: {'name': 'Рекс'},
      );
      await repo.addIfAbsent(
        type: AppNotificationType.reminderCreated,
        occurredOn: today,
        dedupeKey: 'reminder_1',
        payload: {'title': 'Прогулка'},
      );
      expect(await repo.watchUnreadCount().first, 2);
      final items = await repo.watchAll().first;
      await repo.markRead(items.first.id);
      expect(await repo.watchUnreadCount().first, 1);
      await repo.markAllRead();
      expect(await repo.watchUnreadCount().first, 0);
      await repo.clearAll();
      expect(await repo.watchAll().first, isEmpty);
      // dedupe-ключи сохраняются: повторное добавление не воскрешает ленту.
      await repo.addIfAbsent(
        type: AppNotificationType.petAdded,
        occurredOn: today,
        dedupeKey: 'pet_1',
        payload: {'name': 'Рекс'},
      );
      expect(await repo.watchAll().first, isEmpty);
    });
  });

  group('NotificationSettingsViewModel', () {
    test('load читает разрешения и батарею', () async {
      final service = _FakeSystemNotifications();
      final battery = _FakeBattery();
      final vm = NotificationSettingsViewModel(
        service: service,
        batteryOptimization: battery,
      );
      await vm.load();
      expect(vm.status.value?.notificationsEnabled, isFalse);
      expect(vm.batteryOptimizationExempt.value, isFalse);
      expect(vm.isLoading.value, isFalse);
    });

    test('requestNotifications/requestExactAlarms обновляют статус', () async {
      final service = _FakeSystemNotifications();
      final vm = NotificationSettingsViewModel(
        service: service,
        batteryOptimization: _FakeBattery(),
      );
      await vm.requestNotifications();
      expect(service.requestNotificationCalls, 1);
      expect(vm.status.value?.notificationsEnabled, isTrue);
      await vm.requestExactAlarms();
      expect(service.requestExactCalls, 1);
      expect(vm.status.value?.exactAlarmsEnabled, isTrue);
    });

    test('ошибки маппятся в NotificationErrorKind', () async {
      final service = _FakeSystemNotifications()..throwOnCheck = true;
      final vm = NotificationSettingsViewModel(
        service: service,
        batteryOptimization: _FakeBattery(),
      );
      await vm.load();
      expect(vm.error.value, NotificationErrorKind.checkFailed);

      service
        ..throwOnCheck = false
        ..throwOnRequest = true;
      await vm.requestNotifications();
      expect(vm.error.value, NotificationErrorKind.requestFailed);

      final battery = _FakeBattery()..throwOnRequest = true;
      final vm2 = NotificationSettingsViewModel(
        service: _FakeSystemNotifications(),
        batteryOptimization: battery,
      );
      await vm2.requestBatteryOptimization();
      expect(vm2.error.value, NotificationErrorKind.batteryRequestFailed);
    });
  });
}
