import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:intl/date_symbol_data_local.dart' as intl_date_data;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:petdiary/app/app_restart.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/app_database_path.dart';
import 'package:petdiary/core/di/register_core_services.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/backup/data/local_database_backup_service.dart';
import 'package:petdiary/core/features/backup/data/platform_backup_file_gateway.dart';
import 'package:petdiary/core/features/backup/domain/backup_service.dart';
import 'package:petdiary/core/features/backup/logic/backup_view_model.dart';
import 'package:petdiary/core/features/notifications/domain/notification.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/settings/data/github_update_service.dart';
import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';
import 'package:petdiary/core/features/settings/domain/update_service.dart';
import 'package:petdiary/core/features/settings/logic/update_check_view_model.dart';
import 'package:petdiary/core/features/settings/ui/notification_settings_view_model.dart';
import 'package:petdiary/core/features/settings/ui/settings_view_model.dart';
import 'package:petdiary/core/notifications/notification_log.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await intl_date_data.initializeDateFormatting('ru');
  runApp(AppRestartHost(build: buildAppLocator));
}

Future<ServiceLocator> buildAppLocator() async {
  final locator = ServiceLocator();
  await registerCoreServices(locator);

  locator
    ..registerFactory<SettingsViewModel>(
      () =>
          SettingsViewModel(display: locator.get<DisplaySettingsRepository>()),
    )
    ..registerFactory<NotificationSettingsViewModel>(
      () => NotificationSettingsViewModel(
        service: locator.get<SystemNotificationService>(),
      ),
    )
    ..registerFactory<UpdateCheckViewModel>(
      () => UpdateCheckViewModel(
        service: GithubUpdateService(),
        installedVersionProvider: () async =>
            (await PackageInfo.fromPlatform()).version,
        opener: (url) =>
            launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
        onUpdateAvailable: (release) =>
            unawaited(_onUpdateAvailable(locator, release)),
      ),
    );

  locator.register<BackupServiceFactory>(
    () => LocalDatabaseBackupService(
      databaseProvider: () => locator.get<AppDatabase>(),
      databasePath: appDatabaseFilePath,
      closeDatabase: () => locator.get<AppDatabase>().close(),
      installedSchemaVersion: locator.get<AppDatabase>().schemaVersion,
    ),
  );
  locator.register<BackupViewModel>(
    BackupViewModel(
      locator.get<BackupServiceFactory>(),
      const PlatformBackupFileGateway(),
      onStatusChanged: (status) => unawaited(_onBackupStatus(locator, status)),
    ),
    dispose: (value) => value.dispose(),
  );
  return locator;
}

Future<void> _onBackupStatus(
  ServiceLocator locator,
  BackupStatusKind status,
) async {
  final l10n = lookupAppLocalizations(const Locale('ru'));
  final repository = locator.get<NotificationRepository>();
  final system = locator.get<SystemNotificationService>();
  final today = LocalDate.fromDateTime(DateTime.now());
  try {
    if (status == BackupStatusKind.exportSaved) {
      await repository.addIfAbsent(
        type: AppNotificationType.backupSaved,
        occurredOn: today,
        dedupeKey: 'backup_saved_${DateTime.now().millisecondsSinceEpoch}',
        payload: const {},
      );
      await system.showActionNotification(
        title: l10n.actionBackupSavedTitle,
        body: l10n.actionBackupSavedBody,
        payload: 'action:backup',
      );
    } else if (status == BackupStatusKind.importDone) {
      await repository.addIfAbsent(
        type: AppNotificationType.backupImported,
        occurredOn: today,
        dedupeKey: 'backup_imported_${DateTime.now().millisecondsSinceEpoch}',
        payload: const {},
      );
      await system.showActionNotification(
        title: l10n.actionBackupImportedTitle,
        body: l10n.actionBackupImportedBody,
        payload: 'action:backup',
      );
    }
  } catch (e, st) {
    logNotificationIssue(
      'Не удалось записать событие резервной копии',
      error: e,
      stackTrace: st,
      name: 'main',
    );
  }
}

Future<void> _onUpdateAvailable(
  ServiceLocator locator,
  ReleaseInfo release,
) async {
  final l10n = lookupAppLocalizations(const Locale('ru'));
  try {
    await locator.get<NotificationRepository>().addIfAbsent(
      type: AppNotificationType.updateAvailable,
      occurredOn: LocalDate.fromDateTime(DateTime.now()),
      dedupeKey: 'update_${release.tagName}',
      payload: {'tag': release.tagName},
    );
    await locator.get<SystemNotificationService>().showActionNotification(
      title: l10n.actionUpdateTitle,
      body: l10n.actionUpdateBody(release.tagName),
      payload: 'action:update',
    );
  } catch (e, st) {
    logNotificationIssue(
      'Не удалось записать событие обновления',
      error: e,
      stackTrace: st,
      name: 'main',
    );
  }
}

/// Экспорт для тестов/интеграции: путь к стартовому экрану.
const initialRoute = AppRoutes.home;
