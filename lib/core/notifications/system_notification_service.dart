import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:petdiary/core/notifications/notification_log.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Статус разрешений на уведомления.
class NotificationPermissionStatus {
  const NotificationPermissionStatus({
    required this.notificationsEnabled,
    required this.exactAlarmsEnabled,
  });

  final bool notificationsEnabled;
  final bool exactAlarmsEnabled;
}

/// Флаг процесса: launch details холодного старта уже прочитаны.
///
/// На Android плагин возвращает Intent главной активности, который не
/// меняется, пока жива активность. Читаем ровно один раз, иначе пересоздание
/// сервиса (например, после импорта БД) повторно доставит payload.
bool _launchDetailsRead = false;

/// Сбрасывает [_launchDetailsRead] для тестов.
@visibleForTesting
void resetLaunchDetailsForTests() => _launchDetailsRead = false;

/// Системные локальные уведомления PetDiary: разрешения, канал, ежедневные
/// и еженедельные напоминания, мгновенные уведомления о действиях и тапы.
///
/// Адаптировано из FitnessAppAI `ReminderService`: сохраняются явный запрос
/// разрешений из настроек, точные будильники с fallback на inexact, защита
/// от повторного чтения launch payload, канал с raw-звуком.
class SystemNotificationService {
  SystemNotificationService({
    FlutterLocalNotificationsPlugin? plugin,
    Future<String> Function()? localTimezoneName,
    tz.TZDateTime Function()? now,
    Future<bool> Function()? silentReminders,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin(),
       // ignore: prefer_initializing_formals
       _localTimezoneName = localTimezoneName,
       // ignore: prefer_initializing_formals
       _now = now,
       // ignore: prefer_initializing_formals
       _silentReminders = silentReminders;

  final FlutterLocalNotificationsPlugin _plugin;
  final Future<String> Function()? _localTimezoneName;
  final tz.TZDateTime Function()? _now;
  final Future<bool> Function()? _silentReminders;

  static const String _channelId = 'pet_reminders';
  static const String _silentChannelId = 'pet_reminders_silent';
  static const String _silentChannelName = 'Напоминания без звука';
  static const String _channelName = 'Напоминания о питомце';
  static const String _channelDescription =
      'Прогулки, кормление, лекарства и визиты к врачу';
  static const String _iconName = 'ic_stat_launcher';
  static const String _soundName = 'notification';
  static const String _exactAlarmsNotPermitted = 'exact_alarms_not_permitted';

  bool _initialized = false;
  Future<void>? _initializing;
  int _actionId = 900000;

  void Function(String? payload)? _onNotificationTapped;
  String? _pendingPayload;

  /// Обработчик тапа по уведомлению; получает payload (`reminder:<id>` или
  /// `action:<type>`). Задаётся слоем приложения, у которого есть роутер.
  void Function(String? payload)? get onNotificationTapped =>
      _onNotificationTapped;

  set onNotificationTapped(void Function(String? payload)? handler) {
    _onNotificationTapped = handler;
    final pending = _pendingPayload;
    if (handler != null && pending != null) {
      _pendingPayload = null;
      handler(pending);
    }
  }

  /// Идентификатор уведомления напоминания на конкретный день недели.
  static int reminderNotificationId(int reminderId, int weekday) =>
      reminderId * 10 + weekday;

  /// Идентификатор уведомления процедуры ветпаспорта.
  static int healthRecordNotificationId(int recordId) => 500000 + recordId;

  /// Следующее ежедневное вхождение времени (сегодня или завтра).
  @visibleForTesting
  static tz.TZDateTime nextDailyInstance(
    tz.TZDateTime now, {
    required int hour,
    required int minute,
  }) {
    var scheduled = tz.TZDateTime(
      now.location,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  /// Инициализирует плагин, часовой пояс, канал и читает launch payload.
  ///
  /// Разрешения при старте не запрашивает — только явно из настроек.
  Future<void> initialize() {
    final inFlight = _initializing;
    if (inFlight != null) return inFlight;
    if (_initialized) return Future.value();
    return _initializing = _initialize().whenComplete(() {
      _initializing = null;
    });
  }

  Future<void> _initialize() async {
    if (!Platform.isAndroid) {
      _initialized = true;
      return;
    }
    await _initTimeZone();
    const settings = InitializationSettings(
      android: AndroidInitializationSettings(_iconName),
    );
    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: handleNotificationResponse,
    );
    final android = _androidPlugin;
    if (android != null) {
      await android.createNotificationChannel(_buildChannel(silent: false));
      await android.createNotificationChannel(_buildChannel(silent: true));
      await _logPermissionState(android);
    }
    _initialized = true;
    if (android == null || _launchDetailsRead) return;
    _launchDetailsRead = true;
    try {
      final launchDetails = await _plugin.getNotificationAppLaunchDetails();
      final launchResponse = launchDetails?.notificationResponse;
      if ((launchDetails?.didNotificationLaunchApp ?? false) &&
          launchResponse != null) {
        await handleNotificationResponse(launchResponse);
      }
    } on PlatformException catch (e, st) {
      logNotificationIssue(
        'Не удалось прочитать launch details уведомления',
        error: e,
        stackTrace: st,
      );
    }
  }

  AndroidFlutterLocalNotificationsPlugin? get _androidPlugin => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  /// Текущий статус разрешений на уведомления и точные будильники.
  Future<NotificationPermissionStatus> checkPermissions() async {
    final android = _androidPlugin;
    if (android == null) {
      return const NotificationPermissionStatus(
        notificationsEnabled: false,
        exactAlarmsEnabled: false,
      );
    }
    final notificationsEnabled =
        await android.areNotificationsEnabled() ?? false;
    final exactAlarmsEnabled =
        await android.canScheduleExactNotifications() ?? false;
    return NotificationPermissionStatus(
      notificationsEnabled: notificationsEnabled,
      exactAlarmsEnabled: exactAlarmsEnabled,
    );
  }

  /// Запрашивает разрешение на уведомления; если система больше не показывает
  /// диалог, открывает системные настройки уведомлений приложения.
  Future<NotificationPermissionStatus> requestNotificationsPermission() async {
    final android = _androidPlugin;
    if (android != null) {
      await android.requestNotificationsPermission();
      final enabled = await android.areNotificationsEnabled() ?? false;
      if (!enabled) {
        await android.openAppNotificationSettings();
      }
    }
    return checkPermissions();
  }

  /// Запрашивает разрешение на точные будильники (Android 12+).
  Future<NotificationPermissionStatus> requestExactAlarmsPermission() async {
    final android = _androidPlugin;
    if (android != null) {
      final canExact = await android.canScheduleExactNotifications() ?? false;
      if (!canExact) {
        await android.requestExactAlarmsPermission();
      }
    }
    return checkPermissions();
  }

  /// Планирует еженедельное уведомление на день недели (1 = пн … 7 = вс).
  Future<void> scheduleWeekly({
    required int id,
    required String title,
    required String body,
    required int weekday,
    required int hour,
    required int minute,
    required String payload,
  }) async {
    final android = _androidPlugin;
    if (android == null) return;
    final enabled = await android.areNotificationsEnabled() ?? false;
    if (!enabled) {
      logNotificationIssue('Уведомления отключены, пропуск планирования $id');
      return;
    }
    final details = _notificationDetails(silent: await _isSilent());
    final now = _now?.call() ?? tz.TZDateTime.now(tz.local);
    final scheduled = nextInstance(
      now,
      dayOfWeek: weekday,
      hour: hour,
      minute: minute,
    );
    final canExact = await android.canScheduleExactNotifications() ?? false;
    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: canExact
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        payload: payload,
      );
    } on PlatformException catch (e) {
      if (!canExact || e.code != _exactAlarmsNotPermitted) {
        rethrow;
      }
      logNotificationIssue(
        'Точный режим недоступен для $id, планирую inexactAllowWhileIdle',
        error: e,
      );
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        payload: payload,
      );
    }
  }

  /// Планирует ежедневное уведомление в [hour]:[minute].
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required String payload,
  }) async {
    final android = _androidPlugin;
    if (android == null) return;
    final enabled = await android.areNotificationsEnabled() ?? false;
    if (!enabled) {
      logNotificationIssue('Уведомления отключены, пропуск планирования $id');
      return;
    }
    final details = _notificationDetails(silent: await _isSilent());
    final now = _now?.call() ?? tz.TZDateTime.now(tz.local);
    final scheduled = nextDailyInstance(now, hour: hour, minute: minute);
    final canExact = await android.canScheduleExactNotifications() ?? false;
    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: canExact
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
        payload: payload,
      );
    } on PlatformException catch (e) {
      if (!canExact || e.code != _exactAlarmsNotPermitted) rethrow;
      logNotificationIssue(
        'Точный режим недоступен для $id, планирую inexactAllowWhileIdle',
        error: e,
      );
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
        payload: payload,
      );
    }
  }

  /// Планирует одноразовое уведомление на конкретную локальную дату и время.
  ///
  /// Если момент уже прошёл — снимает возможное старое уведомление с тем же id.
  Future<void> scheduleOneShot({
    required int id,
    required String title,
    required String body,
    required DateTime date,
    required int hour,
    required int minute,
    required String payload,
  }) async {
    final android = _androidPlugin;
    if (android == null) return;
    final enabled = await android.areNotificationsEnabled() ?? false;
    if (!enabled) {
      logNotificationIssue('Уведомления отключены, пропуск планирования $id');
      return;
    }
    final details = _notificationDetails(silent: await _isSilent());
    final now = _now?.call() ?? tz.TZDateTime.now(tz.local);
    final scheduled = tz.TZDateTime(
      tz.local,
      date.year,
      date.month,
      date.day,
      hour,
      minute,
    );
    if (!scheduled.isAfter(now)) {
      await cancel(id);
      return;
    }
    final canExact = await android.canScheduleExactNotifications() ?? false;
    try {
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: canExact
            ? AndroidScheduleMode.exactAllowWhileIdle
            : AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: null,
        payload: payload,
      );
    } on PlatformException catch (e) {
      if (!canExact || e.code != _exactAlarmsNotPermitted) {
        rethrow;
      }
      logNotificationIssue(
        'Точный режим недоступен для $id, планирую inexactAllowWhileIdle',
        error: e,
      );
      await _plugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduled,
        notificationDetails: details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: null,
        payload: payload,
      );
    }
  }

  /// Отменяет уведомление по id (идемпотентно).
  Future<void> cancel(int id) async {
    if (_androidPlugin == null) return;
    await _plugin.cancel(id: id);
  }

  /// Мгновенное системное уведомление о действии в приложении.
  Future<void> showActionNotification({
    required String title,
    required String body,
    String payload = '',
  }) async {
    final android = _androidPlugin;
    if (android == null) return;
    final enabled = await android.areNotificationsEnabled() ?? false;
    if (!enabled) return;
    final details = _notificationDetails(silent: await _isSilent());
    final id = _actionId++;
    try {
      await _plugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: details,
        payload: payload,
      );
    } on PlatformException catch (e, st) {
      logNotificationIssue(
        'Не удалось показать системное уведомление',
        error: e,
        stackTrace: st,
      );
    }
  }

  /// Разбирает нажатие на уведомление и передаёт payload обработчику.
  @visibleForTesting
  Future<void> handleNotificationResponse(NotificationResponse response) async {
    final payload = response.payload;
    final handler = _onNotificationTapped;
    if (handler == null) {
      _pendingPayload = payload;
      return;
    }
    handler(payload);
  }

  /// Следующее вхождение дня недели и времени (1 = пн … 7 = вс).
  @visibleForTesting
  static tz.TZDateTime nextInstance(
    tz.TZDateTime now, {
    required int dayOfWeek,
    required int hour,
    required int minute,
  }) {
    final daysUntil = (dayOfWeek - now.weekday) % 7;
    var scheduled = tz.TZDateTime(
      now.location,
      now.year,
      now.month,
      now.day + daysUntil,
      hour,
      minute,
    );
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 7));
    }
    return scheduled;
  }

  Future<bool> _isSilent() async {
    try {
      return await _silentReminders?.call() ?? false;
    } catch (_) {
      return false;
    }
  }

  NotificationDetails _notificationDetails({required bool silent}) =>
      NotificationDetails(
        android: AndroidNotificationDetails(
          silent ? _silentChannelId : _channelId,
          silent ? _silentChannelName : _channelName,
          channelDescription: _channelDescription,
          importance: Importance.high,
          priority: Priority.high,
          playSound: !silent,
          sound: silent
              ? null
              : const RawResourceAndroidNotificationSound(_soundName),
          enableVibration: true,
        ),
      );

  AndroidNotificationChannel _buildChannel({required bool silent}) =>
      AndroidNotificationChannel(
        silent ? _silentChannelId : _channelId,
        silent ? _silentChannelName : _channelName,
        description: _channelDescription,
        importance: Importance.high,
        playSound: !silent,
        sound: silent
            ? null
            : const RawResourceAndroidNotificationSound(_soundName),
        enableVibration: true,
      );

  Future<void> _initTimeZone() async {
    tz_data.initializeTimeZones();
    try {
      final name =
          await (_localTimezoneName?.call() ??
              FlutterTimezone.getLocalTimezone().then(
                (info) => info.identifier,
              ));
      tz.setLocalLocation(tz.getLocation(name));
    } on Exception catch (e) {
      logNotificationIssue(
        'Не удалось определить локальный часовой пояс, напоминания '
        'планируются в UTC',
        error: e,
      );
    }
  }

  Future<void> _logPermissionState(
    AndroidFlutterLocalNotificationsPlugin android,
  ) async {
    try {
      final notificationsEnabled =
          await android.areNotificationsEnabled() ?? false;
      final exactAlarmsEnabled =
          await android.canScheduleExactNotifications() ?? false;
      logNotificationIssue(
        'Разрешения на старте: уведомления=$notificationsEnabled, '
        'точные будильники=$exactAlarmsEnabled',
      );
    } catch (e, st) {
      logNotificationIssue(
        'Не удалось прочитать разрешения на старте',
        error: e,
        stackTrace: st,
      );
    }
  }
}
