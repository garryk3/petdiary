// ignore_for_file: type=lint
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {}

class _MockAndroid extends Mock
    implements AndroidFlutterLocalNotificationsPlugin {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tz_data.initializeTimeZones();

  late _MockPlugin plugin;
  late _MockAndroid android;
  late SystemNotificationService service;
  final now = tz.TZDateTime(tz.UTC, 2025, 1, 3, 10); // пятница? 2025-01-03 = пт

  setUpAll(() {
    registerFallbackValue(tz.TZDateTime(tz.UTC, 2025, 1, 1));
    registerFallbackValue(const NotificationDetails());
    registerFallbackValue(AndroidScheduleMode.exact);
    registerFallbackValue(DateTime(2025));
  });

  setUp(() {
    resetLaunchDetailsForTests();
    plugin = _MockPlugin();
    android = _MockAndroid();
    service = SystemNotificationService(
      plugin: plugin,
      localTimezoneName: () async => 'UTC',
      now: () => now,
    );
    when(
      () => plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >(),
    ).thenReturn(android);
    when(() => android.areNotificationsEnabled()).thenAnswer((_) async => true);
    when(() => android.canScheduleExactNotifications())
        .thenAnswer((_) async => false);
    when(
      () => plugin.zonedSchedule(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        scheduledDate: any(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        androidScheduleMode: any(named: 'androidScheduleMode'),
        matchDateTimeComponents: any(named: 'matchDateTimeComponents'),
        payload: any(named: 'payload'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => plugin.show(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        notificationDetails: any(named: 'notificationDetails'),
        payload: any(named: 'payload'),
      ),
    ).thenAnswer((_) async {});
    when(() => plugin.cancel(id: any(named: 'id'))).thenAnswer((_) async {});
  });

  group('nextInstance', () {
    test('сегодняшнее будущее время — сегодня', () {
      // 2025-01-03 — пятница (5).
      final result = SystemNotificationService.nextInstance(
        now,
        dayOfWeek: 5,
        hour: 11,
        minute: 0,
      );
      expect(result, tz.TZDateTime(tz.UTC, 2025, 1, 3, 11, 0));
    });

    test('сегодняшнее прошедшее время — через неделю', () {
      final result = SystemNotificationService.nextInstance(
        now,
        dayOfWeek: 5,
        hour: 9,
        minute: 0,
      );
      expect(result, tz.TZDateTime(tz.UTC, 2025, 1, 10, 9, 0));
    });

    test('другой день недели — ближайшее вхождение', () {
      final result = SystemNotificationService.nextInstance(
        now,
        dayOfWeek: 1,
        hour: 8,
        minute: 30,
      );
      expect(result, tz.TZDateTime(tz.UTC, 2025, 1, 6, 8, 30));
    });
  });

  test('reminderNotificationId уникален по дню недели', () {
    expect(SystemNotificationService.reminderNotificationId(3, 1), 31);
    expect(SystemNotificationService.reminderNotificationId(3, 7), 37);
  });

  test('checkPermissions читает оба разрешения', () async {
    when(() => android.areNotificationsEnabled()).thenAnswer((_) async => true);
    when(() => android.canScheduleExactNotifications())
        .thenAnswer((_) async => true);
    final status = await service.checkPermissions();
    expect(status.notificationsEnabled, isTrue);
    expect(status.exactAlarmsEnabled, isTrue);
  });

  test('requestNotifications открывает настройки, если выключены', () async {
    when(() => android.requestNotificationsPermission())
        .thenAnswer((_) async => false);
    when(() => android.areNotificationsEnabled())
        .thenAnswer((_) async => false);
    when(() => android.openAppNotificationSettings())
        .thenAnswer((_) async => true);

    await service.requestNotificationsPermission();
    verify(() => android.requestNotificationsPermission()).called(1);
    verify(() => android.openAppNotificationSettings()).called(1);
  });

  test('scheduleWeekly: inexact без точного разрешения', () async {
    await service.scheduleWeekly(
      id: 11,
      title: 'Прогулка',
      body: 'Пора гулять',
      weekday: 1,
      hour: 9,
      minute: 0,
      payload: 'reminder:1',
    );
    final captured = verify(
      () => plugin.zonedSchedule(
        id: 11,
        title: 'Прогулка',
        body: 'Пора гулять',
        scheduledDate: captureAny(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        payload: 'reminder:1',
      ),
    ).captured.single;
    expect(captured, tz.TZDateTime(tz.UTC, 2025, 1, 6, 9, 0));
  });

  test('scheduleWeekly: exact при наличии разрешения', () async {
    when(() => android.canScheduleExactNotifications())
        .thenAnswer((_) async => true);
    await service.scheduleWeekly(
      id: 12,
      title: 'Кормление',
      body: 'Пора кормить',
      weekday: 5,
      hour: 11,
      minute: 0,
      payload: 'reminder:2',
    );
    verify(
      () => plugin.zonedSchedule(
        id: 12,
        title: 'Кормление',
        body: 'Пора кормить',
        scheduledDate: any(named: 'scheduledDate'),
        notificationDetails: any(named: 'notificationDetails'),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        payload: 'reminder:2',
      ),
    ).called(1);
  });

  test(
    'scheduleWeekly: exact_alarms_not_permitted → fallback inexact',
    () async {
      when(() => android.canScheduleExactNotifications())
          .thenAnswer((_) async => true);
      var calls = 0;
      when(
        () => plugin.zonedSchedule(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledDate: any(named: 'scheduledDate'),
          notificationDetails: any(named: 'notificationDetails'),
          androidScheduleMode: any(named: 'androidScheduleMode'),
          matchDateTimeComponents: any(named: 'matchDateTimeComponents'),
          payload: any(named: 'payload'),
        ),
      ).thenAnswer((invocation) async {
        calls++;
        final mode = invocation.namedArguments[#androidScheduleMode];
        if (calls == 1 && mode == AndroidScheduleMode.exactAllowWhileIdle) {
          throw PlatformException(code: 'exact_alarms_not_permitted');
        }
      });
      await service.scheduleWeekly(
        id: 13,
        title: 'Лекарство',
        body: 'Пора дать таблетку',
        weekday: 1,
        hour: 8,
        minute: 0,
        payload: 'reminder:3',
      );
      expect(calls, 2);
    },
  );

  test('showActionNotification показывает мгновенное уведомление', () async {
    await service.showActionNotification(
      title: 'Резервная копия',
      body: 'Файл сохранён',
    );
    verify(
      () => plugin.show(
        id: any(named: 'id'),
        title: 'Резервная копия',
        body: 'Файл сохранён',
        notificationDetails: any(named: 'notificationDetails'),
        payload: '',
      ),
    ).called(1);
  });

  test(
    'tap по уведомлению передаёт payload обработчику или запоминает',
    () async {
      const response = NotificationResponse(
        notificationResponseType: NotificationResponseType.selectedNotification,
        payload: 'reminder:7',
      );
      await service.handleNotificationResponse(response);
      final received = <String?>[];
      service.onNotificationTapped = received.add;
      expect(received, ['reminder:7']);
      await service.handleNotificationResponse(response);
      expect(received, ['reminder:7', 'reminder:7']);
    },
  );

  test(
    'беззвучный режим: silent channel, playSound false, без sound',
    () async {
      final silentService = SystemNotificationService(
        plugin: plugin,
        localTimezoneName: () async => 'UTC',
        now: () => now,
        silentReminders: () async => true,
      );
      await silentService.scheduleDaily(
        id: 21,
        title: 'Кормление',
        body: 'Пора кормить',
        hour: 9,
        minute: 0,
        payload: 'procedure:1',
      );
      final captured =
          verify(
                () => plugin.zonedSchedule(
                  id: 21,
                  title: 'Кормление',
                  body: 'Пора кормить',
                  scheduledDate: any(named: 'scheduledDate'),
                  notificationDetails: captureAny(named: 'notificationDetails'),
                  androidScheduleMode: any(named: 'androidScheduleMode'),
                  matchDateTimeComponents: any(
                    named: 'matchDateTimeComponents',
                  ),
                  payload: 'procedure:1',
                ),
              ).captured.single
              as NotificationDetails;
      expect(captured.android?.channelId, 'pet_reminders_silent');
      expect(captured.android?.playSound, isFalse);
      expect(captured.android?.sound, isNull);
    },
  );

  test('обычный режим использует звук notification', () async {
    await service.showActionNotification(title: 'Готово', body: 'Сохранено');
    final captured =
        verify(
              () => plugin.show(
                id: any(named: 'id'),
                title: 'Готово',
                body: 'Сохранено',
                notificationDetails: captureAny(named: 'notificationDetails'),
                payload: '',
              ),
            ).captured.single
            as NotificationDetails;
    expect(captured.android?.channelId, 'pet_reminders');
    expect(captured.android?.playSound, isTrue);
    expect(captured.android?.sound?.sound, 'notification');
  });
}
