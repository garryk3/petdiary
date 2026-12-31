# Уведомления

В PetDiary два слоя: **системные локальные уведомления** (`flutter_local_notifications`, перенос функционала FitnessAppAI) и **in-app лента событий** (перенос из FinanseApp).

## 1. Системные уведомления (`SystemNotificationService`)

Файлы: `lib/core/notifications/system_notification_service.dart`, `battery_optimization.dart`, `notification_log.dart`; `lib/core/features/settings/ui/notification_settings_view_model.dart`, `widgets/notification_settings_section.dart`; `lib/core/features/reminders/logic/reminder_scheduler.dart`.

### Разрешения и настройки (из FitnessAppAI)

- `checkPermissions()` → `NotificationPermissionStatus { notificationsEnabled, exactAlarmsEnabled }`; на не-Android оба `false`.
- `requestNotificationsPermission()`: `android.requestNotificationsPermission()`; если после запроса всё ещё выключено — открывает системные настройки приложения (`openAppNotificationSettings`). При старте разрешения НЕ запрашиваются — только явно из Settings.
- `requestExactAlarmsPermission()`: если `canScheduleExactNotifications == false` → открывает системный экран `requestExactAlarmsPermission()`.
- `BatteryOptimizationGateway`: `MethodChannel('com.example.petdiary/battery')`; `isIgnoring()`, `request()` (системный диалог, результат в `onActivityResult`). На не-Android/при ошибке → `null`, плитка скрывается; ошибка запроса → `NotificationErrorKind.batteryRequestFailed`.
- `NotificationSettingsViewModel`: `isLoading`, `status`, `error`, `batteryOptimizationExempt`; `load(silent: true)` при возврате в приложение (не схлопывает секцию); `requestNotifications`, `requestExactAlarms`, `requestBatteryOptimization`. Ошибки — типизированные enum, тексты локализуются в UI.
- В `SettingsScreen` секция показывает статусы, кнопки запроса и пояснения; после возврата из системных настроек статус перечитывается (`didChangeAppLifecycleState`).

### Инициализация

- `initialize()` идемпотентна (конкурентные вызовы ждут одну инициализацию); на не-Android — no-op и `_initialized = true`.
- Android: `tz_data.initializeTimeZones()` + `FlutterTimezone.getLocalTimezone()` → `tz.setLocalLocation` (ошибка только логируется; fallback UTC). `FlutterLocalNotificationsPlugin.initialize` с `AndroidInitializationSettings('ic_stat_launcher')` и `onDidReceiveNotificationResponse: handleNotificationResponse`.
- Каналы: `pet_reminders` («Напоминания о питомце») со звуком `RawResourceAndroidNotificationSound('notification')` и `pet_reminders_silent` («Напоминания без звука», `playSound: false`, без `sound`) для режима «Беззвучные напоминания»; importance high, vibration.
- Настройка `silentReminders` в `app_settings` (`DisplaySettingsRepository`, `SettingsViewModel`, тумблер в секции «Уведомления»): сервис выбирает silent-канал и `playSound: false` для всех напоминаний и мгновенных action-уведомлений; при переключении настройки `PetDiaryApp` перепланирует процедуры и ветзаписи.
- Launch details читаются **не более одного раза за процесс** (`_launchDetailsRead`; сброс `resetLaunchDetailsForTests()`); на не-Android `getNotificationAppLaunchDetails` не вызывается. Payload до прихода обработчика запоминается.
- `onNotificationTapped` — setter; если обработчик уже установлен, pending payload доставляется сразу. В `PetDiaryApp` обработчик: `reminder:*` → `/reminders`, `action:*` → `/more/settings`.
- Диагностика — `logNotificationIssue` (`developer.log` + `debugPrint`).

### Планирование процедур

- `ProcedureScheduler` (`lib/core/features/procedures/logic/procedure_scheduler.dart`): `daily` — повторяющиеся ежедневные уведомления `scheduleDaily` (`DateTimeComponents.time`) на каждое явное время; `weekly` — `scheduleWeekly` на выбранные дни недели и времена; `interval` — одноразовые `scheduleOneShot` на запланированные вхождения (не более 30 ближайших на процедуру), при разрешении вхождения интервала создаётся следующий цикл (по календарю или от даты выполнения).
- Id: `procedureId * 100 + slot * 8 + day` для ежедневных/еженедельных (day=0 для daily, 1..7 для weekly), `1_000_000 + occurrenceId` для одноразовых. При редактировании/деактивации/удалении старые id отменяются. Payload `procedure:<id>` ведёт в `/procedures`.
- Вхождения: `procedure_occurrences` с уникальностью `(procedure_id, scheduled_at)`; горизонт 60 дней + одна ближайшая дата для интервалов; история done/skipped сохраняется.

### Планирование ветпаспорта

- `ReminderScheduler.sync(reminder, body:)`: для каждого дня 1…7 (пн…вс):
  - если `!enabled` или день не выбран → `cancel(id)`;
  - иначе `scheduleWeekly(id: reminderId * 10 + weekday, title: reminder.title, body: body, weekday, hour, minute, payload: 'reminder:<id>')`.
- `SystemNotificationService.scheduleWeekly`: проверяет `areNotificationsEnabled()`; если выключено — логирует и пропускает. Вычисляет следующее вхождение (`nextInstance`: ближайший день недели/время, если прошло — +7 дней). Режим: `exactAllowWhileIdle` при `canScheduleExactNotifications`, иначе `inexactAllowWhileIdle`; `matchDateTimeComponents: dayOfWeekAndTime`. При `PlatformException(code: 'exact_alarms_not_permitted')` в точном режиме — повтор с `inexactAllowWhileIdle`.
- `cancel(id)` идемпотентна; на не-Android no-op.
- `scheduleOneShot(id, title, body, date, hour, minute, payload)` — одноразовое уведомление на локальную дату/время (`matchDateTimeComponents: null`), с тем же exact→inexact fallback; прошедший момент снимает уведомление. Используется для процедур ветпаспорта: `ReminderScheduler.syncHealthRecord` планирует на `nextDate − reminderDaysBefore` в 09:00, id = `500000 + recordId`, payload `health:<id>`; без `nextDate` — `cancel`. При старте/возврате `syncAllHealthRecords`. Тап `health:*` ведёт в `/health`.
- `PetDiaryApp` при старте и при `AppLifecycleState.resumed` перепланирует все напоминания из БД (`ReminderScheduler.syncAll`), чтобы учесть смену разрешений/часового пояса.
- После create/update/toggle/delete напоминания `RemindersViewModel`/`ReminderFormViewModel` вызывают `sync`/`cancel`.

### Мгновенные системные уведомления о действиях

`showActionNotification(title, body, payload)` — только Android и при включённых уведомлениях; id = 900000 + счётчик; канал/звук те же.
Вызывается из `main.dart` (backup/update); in-app `healthAdded` добавляется при создании процедуры ветпаспорта:
- backup сохранён (`exportSaved`) → «Резервная копия» / «Файл резервной копии сохранён.»;
- импорт завершён (`importDone`) → «Импорт завершён» / «Данные восстановлены из резервной копии.»;
- найдено обновление (`updateAvailable`) → «Обновление Дневника питомца» / «Доступна версия {tag}.».

## 2. In-app лента уведомлений

Файлы: `lib/core/features/notifications/domain/notification*.dart`, `data/notification_repository_impl.dart`, `ui/notifications_view_model.dart`, `ui/notification_bell.dart`, `ui/notifications_screen.dart`.

- Типы событий: `petAdded`, `entryAdded`, `reminderCreated`, `healthAdded`, `backupSaved`, `backupImported`, `updateAvailable`; payload содержит только данные (`name`, `title`, `tag`), текст формируется в UI из `app_ru.arb`.
- `addIfAbsent` идемпотентен по `dedupeKey` (`pet_added_<id>`, `entry_added_<id>`, `reminder_created_<id>`, `backup_saved_<ts>`, `backup_imported_<ts>`, `update_<tag>`).
- `markRead`, `markAllRead`, мягкая `clearAll` (`clearedAt`); dedupe-ключи сохраняются, чтобы повторный sync не воскрешал очищенное.
- Колокольчик на Главной: `StreamBuilder<int>` unread count; бейдж `9+`; tooltip с числом непрочитанных; push `/notifications`.
- `NotificationsScreen`: skeleton → error+retry → empty → список `AppListTile` (unread `selected`, icon by type); «Прочитать все»; при уходе `clearAll()`.
- Тесты: `test/core/features/notifications/notifications_test.dart` (репозиторий/дедупликация/очистка, контроллер настроек), `test/core/notifications/system_notification_service_test.dart` (nextInstance, id, разрешения, scheduling exact/inexact/fallback, action notification, tap payload).

## 3. Android-конфигурация

- Manifest permissions: `POST_NOTIFICATIONS`, `USE_EXACT_ALARM`, `SCHEDULE_EXACT_ALARM`, `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS`, `RECEIVE_BOOT_COMPLETED`, `VIBRATE`, `WAKE_LOCK`.
- Receivers: `ScheduledNotificationReceiver`, `ScheduledNotificationBootReceiver` (BOOT_COMPLETED/MY_PACKAGE_REPLACED/QUICKBOOT_POWERON).
- `res/drawable/ic_stat_launcher.xml`, `res/raw/notification.mp3` (файл `glass_canopy.mp3`, ресурс по-прежнему называется `notification`), `res/raw/keep.xml`; `manifestPlaceholders["default_notification_icon"]`.
- `coreLibraryDesugaringEnabled = true`, `desugar_jdk_libs:2.1.4` (требование плагина).
