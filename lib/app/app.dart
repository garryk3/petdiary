import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:petdiary/app/router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/app/splash/splash_video_overlay.dart';
import 'package:petdiary/app/theme/app_theme_mode.dart';
import 'package:petdiary/app/theme/brand_theme.dart';
import 'package:petdiary/app/uikit_strings.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/features/health/logic/health_reminder_scheduler.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';
import 'package:petdiary/core/notifications/notification_log.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Корневой виджет приложения: темы (весёлая палитра glfuikit), локализация
/// ru, маршрутизация и подключение системных уведомлений.
class PetDiaryApp extends StatefulWidget {
  const PetDiaryApp({super.key, required this.locator});

  final ServiceLocator locator;

  @override
  State<PetDiaryApp> createState() => _PetDiaryAppState();
}

class _PetDiaryAppState extends State<PetDiaryApp> with WidgetsBindingObserver {
  late final router = buildRouter(locator: widget.locator);
  final Signal<AppThemePreference> _themePreference = signal(
    AppThemePreference.system,
  );
  final Signal<bool?> _skipSplashPreference = signal(null);
  StreamSubscription<AppThemePreference>? _themeSubscription;
  StreamSubscription<bool>? _splashSubscription;
  StreamSubscription<bool>? _silentRemindersSubscription;
  bool _silentRemindersLoaded = false;
  late final SystemNotificationService _notifications = widget.locator
      .get<SystemNotificationService>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final display = widget.locator.get<DisplaySettingsRepository>();
    _themeSubscription = display.watchThemePreference().listen(
      (preference) => _themePreference.value = preference,
      onError: (Object _) {},
    );
    _splashSubscription = display.watchSkipSplashVideo().listen(
      (skip) => _skipSplashPreference.value = skip,
      onError: (Object _) => _skipSplashPreference.value = false,
    );
    _silentRemindersSubscription = display.watchSilentReminders().listen((_) {
      if (!_silentRemindersLoaded) {
        _silentRemindersLoaded = true;
        return;
      }
      unawaited(_rescheduleReminders());
    }, onError: (Object _) {});
    unawaited(_initNotifications());
  }

  Future<void> _initNotifications() async {
    try {
      await _notifications.initialize();
      _notifications.onNotificationTapped = _handleNotificationTap;
      final l10n = lookupAppLocalizations(const Locale('ru'));
      final healthRecords = await widget.locator
          .get<HealthRecordRepository>()
          .getAll();
      await widget.locator.get<HealthReminderScheduler>().syncAll(
        healthRecords,
        body: l10n.healthRecordNotificationBody,
      );
      final procedures = await widget.locator
          .get<ProcedureRepository>()
          .getAll();
      await widget.locator.get<ProcedureScheduler>().syncAll(
        procedures,
        notificationBody: l10n.procedureNotificationBody,
      );
    } catch (e, st) {
      logNotificationIssue(
        'Ошибка инициализации системных уведомлений',
        error: e,
        stackTrace: st,
        name: 'app',
      );
    }
  }

  void _handleNotificationTap(String? payload) {
    if (payload == null || payload.isEmpty) return;
    if (payload.startsWith('health:')) {
      router.go(AppRoutes.pets);
    } else if (payload.startsWith('procedure:')) {
      router.go(AppRoutes.procedures);
    } else if (payload.startsWith('action:')) {
      router.go(AppRoutes.settings);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    unawaited(_rescheduleReminders());
  }

  Future<void> _rescheduleReminders() async {
    try {
      final l10n = lookupAppLocalizations(const Locale('ru'));
      final healthRecords = await widget.locator
          .get<HealthRecordRepository>()
          .getAll();
      await widget.locator.get<HealthReminderScheduler>().syncAll(
        healthRecords,
        body: l10n.healthRecordNotificationBody,
      );
      final procedures = await widget.locator
          .get<ProcedureRepository>()
          .getAll();
      await widget.locator.get<ProcedureScheduler>().syncAll(
        procedures,
        notificationBody: l10n.procedureNotificationBody,
      );
    } catch (e, st) {
      logNotificationIssue(
        'Напоминания не перепланированы при возврате в приложение',
        error: e,
        stackTrace: st,
        name: 'app',
      );
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_themeSubscription?.cancel());
    unawaited(_splashSubscription?.cancel());
    unawaited(_silentRemindersSubscription?.cancel());
    _notifications.onNotificationTapped = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => AppThemePaletteScope(
        palette: AppBrandTheme.palette,
        child: shadcn.ShadcnApp.router(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          theme: AppShadcnTheme.light(palette: AppBrandTheme.palette),
          darkTheme: AppShadcnTheme.dark(palette: AppBrandTheme.palette),
          themeMode: appThemeModeOf(_themePreference.value),
          routeInformationProvider: router.routeInformationProvider,
          routeInformationParser: router.routeInformationParser,
          routerDelegate: router.routerDelegate,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            AppUIKitStringsDelegate(),
          ],
          locale: const Locale('ru'),
          supportedLocales: const [Locale('ru')],
          builder: (context, child) => SignalBuilder(
            builder: (context) => SplashVideoOverlay(
              skip: _skipSplashPreference.value,
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}
