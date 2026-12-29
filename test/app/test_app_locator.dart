import 'package:drift/native.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/di/register_core_services.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/features/backup/domain/backup_service.dart';
import 'package:petdiary/core/features/backup/logic/backup_view_model.dart';
import 'package:petdiary/core/features/settings/domain/update_service.dart';
import 'package:petdiary/core/features/settings/logic/update_check_view_model.dart';
import 'package:petdiary/core/features/settings/ui/settings_view_model.dart';
import 'package:petdiary/core/features/settings/ui/notification_settings_view_model.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';
import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';

final class FakeSystemNotificationService extends SystemNotificationService {
  NotificationPermissionStatus _status = const NotificationPermissionStatus(
    notificationsEnabled: true,
    exactAlarmsEnabled: true,
  );
  int scheduled = 0;
  int cancelled = 0;
  int shown = 0;

  @override
  Future<void> initialize() async {}

  @override
  Future<NotificationPermissionStatus> checkPermissions() async => _status;

  @override
  Future<NotificationPermissionStatus> requestNotificationsPermission() async {
    _status = const NotificationPermissionStatus(
      notificationsEnabled: true,
      exactAlarmsEnabled: true,
    );
    return _status;
  }

  @override
  Future<NotificationPermissionStatus> requestExactAlarmsPermission() async {
    _status = const NotificationPermissionStatus(
      notificationsEnabled: true,
      exactAlarmsEnabled: true,
    );
    return _status;
  }

  @override
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required String payload,
  }) async {
    scheduled++;
  }

  @override
  Future<void> scheduleWeekly({
    required int id,
    required String title,
    required String body,
    required int weekday,
    required int hour,
    required int minute,
    required String payload,
  }) async {
    scheduled++;
  }

  @override
  Future<void> scheduleOneShot({
    required int id,
    required String title,
    required String body,
    required DateTime date,
    required int hour,
    required int minute,
    required String payload,
  }) async {
    scheduled++;
  }

  @override
  Future<void> cancel(int id) async {
    cancelled++;
  }

  @override
  Future<void> showActionNotification({
    required String title,
    required String body,
    String payload = '',
  }) async {
    shown++;
  }
}

final class _FakeBackupService implements BackupService {
  @override
  Future<BackupFile> exportDatabase() async =>
      const BackupFile(path: '/tmp/petdiary_test.sqlite', fileName: 'x.sqlite');

  @override
  Future<void> importDatabase(String sourcePath) async {}
}

final class _FakeBackupGateway implements BackupFileGateway {
  @override
  Future<String?> pickDatabase() async => null;

  @override
  Future<BackupShareOutcome> share(BackupFile file) async =>
      BackupShareOutcome.cancelled;

  @override
  Future<bool> save(BackupFile file, {required String dialogTitle}) async =>
      false;
}

final class _FakeUpdateService implements UpdateService {
  @override
  Future<ReleaseInfo?> fetchLatestRelease() async => null;
}

Future<ServiceLocator> buildTestLocator({
  AppDatabase? database,
  SystemNotificationService? notificationService,
}) async {
  final locator = ServiceLocator();
  await registerCoreServices(
    locator,
    database: database ?? AppDatabase(executor: NativeDatabase.memory()),
    notificationService: notificationService ?? FakeSystemNotificationService(),
  );
  locator.registerFactory<SettingsViewModel>(
    () => SettingsViewModel(display: locator.get<DisplaySettingsRepository>()),
  );
  locator.registerFactory<NotificationSettingsViewModel>(
    () => NotificationSettingsViewModel(
      service: locator.get<SystemNotificationService>(),
    ),
  );
  locator.registerFactory<UpdateCheckViewModel>(
    () => UpdateCheckViewModel(
      service: _FakeUpdateService(),
      installedVersionProvider: () async => '0.1.0',
    ),
  );
  final backupViewModel = BackupViewModel(
    _FakeBackupService.new,
    _FakeBackupGateway(),
  );
  locator.register<BackupViewModel>(
    backupViewModel,
    dispose: (value) => value.dispose(),
  );
  return locator;
}
