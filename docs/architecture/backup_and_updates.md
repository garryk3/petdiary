# Резервное копирование, восстановление и обновления

Поведение перенесено из FinanseApp с адаптацией под PetDiary. UI — в `/more/settings` (`BackupSection`, `UpdateSection`).

## 1. Скоуп и ограничения

- Полный локальный SQLite snapshot всех таблиц и настроек.
- Три действия: «Поделиться», «Сохранить файл», «Импортировать». Облака и фонового backup нет.
- Backup не шифруется: UI предупреждает, что файл содержит данные питомцев.
- Android 12+ — основной сценарий: SAF не требует `MANAGE_EXTERNAL_STORAGE`/`READ/WRITE_EXTERNAL_STORAGE`/`REQUEST_INSTALL_PACKAGES`.
- Обновление только по кнопке: GitHub latest release → сравнение версий → внешний браузер (APK/страница релиза); установку и подтверждение неизвестных источников выполняет Android.

## 2. Файлы и границы

```text
lib/core/features/backup/domain/backup_service.dart
lib/core/features/backup/domain/backup_exception.dart
lib/core/features/backup/data/local_database_backup_service.dart
lib/core/features/backup/data/platform_backup_file_gateway.dart
lib/core/features/backup/logic/backup_view_model.dart
lib/core/features/settings/domain/update_service.dart
lib/core/features/settings/domain/app_version.dart
lib/core/features/settings/data/github_update_service.dart
lib/core/features/settings/logic/update_check_view_model.dart
lib/core/features/settings/ui/widgets/backup_section.dart
lib/core/features/settings/ui/widgets/update_section.dart
lib/app/app_restart.dart
lib/core/database/app_database_path.dart
android/app/src/main/kotlin/com/example/petdiary/MainActivity.kt
```

View не импортирует `dart:io`/FilePicker/SharePlus/SQLite/MethodChannel. Domain не импортирует Flutter/Drift.

## 3. Публичные контракты

- `BackupFile { path, fileName }`
- `BackupService { exportDatabase(); importDatabase(sourcePath); }`
- `BackupValidationError { notADatabase, corrupted, schemaNewer, notPetDiary, invalidReferences }`
- `BackupStorageOperation { export, stage, replace, rollback, reopen }`
- `BackupShareOutcome { shared, cancelled, unavailable }`
- `BackupFileGateway { pickDatabase(); share(file); save(file, dialogTitle) }`
- `ReleaseInfo { tagName, htmlUrl, apkUrl }`, `UpdateService.fetchLatestRelease()`
- `AppVersion.parse` — `1.2.3`, `v1.2.3`, суффикс `-beta`, `+build`; более 3 компонентов/пустые/отрицательные → `FormatException`.
- `UpdateCheckViewModel` statuses: `idle, checking, upToDate, updateAvailable, error, openFailed`; `errorKind: noReleases, network, invalid`.

## 4. Экспорт

1. `BackupViewModel` атомарно проверяет/устанавливает `isBusy` (и `requiresRestart`/`blocking`).
2. Production БД — `<applicationDocuments>/petdiary.sqlite`.
3. Export-файл — во временном каталоге с уникальным именем `petdiary_backup_<UTC yyyyMMdd_HHmmss>_<nonce>.sqlite`; существующий не перезаписывается.
4. На активном Drift connection — `VACUUM INTO` с safely quoted path (consistent snapshot, WAL учтён); рабочая БД остаётся открытой.
5. `share` → `SharePlus.instance.share(ShareParams(files: [XFile(path)]))`; `success→shared`, `dismissed→cancelled`, `unavailable→unavailable`. Неизвестный результат не считается успехом.
6. `save` на Android → `MethodChannel('com.example.petdiary/file_saver')`, метод `saveFile(sourcePath, fileName)`; `MainActivity` открывает `ACTION_CREATE_DOCUMENT` (`application/octet-stream`), копирует поток в content URI и возвращает bool. Один pending save: повторный вызов → ошибка `already_pending`.
7. Desktop save — `FilePicker.saveFile` + `File.copy`; отмена → false.
8. Временные export-файлы не удаляются немедленно после share (consumer может читать асинхронно).

## 5. Импорт и безопасная замена

### До закрытия рабочей БД

1. Пользователь подтверждает замену (`AppConfirmDialog` destructive) и выбирает файл.
2. Source копируется в уникальный staging во временном каталоге рядом с БД; source не изменяется. Пустой файл/неверные 16 байт `SQLite format 3\0` → `notADatabase`.
3. Read-only sqlite probe: `PRAGMA integrity_check` = `ok`, `PRAGMA application_id` = `0x50445259`, `PRAGMA user_version` (≥1, ≤installed), `PRAGMA foreign_key_check` пуст.
4. Не тот `application_id`/`user_version < 1` → `notPetDiary`; `> installed` → `schemaNewer` (обе версии). Более старая поддерживаемая схема допускается к миграции.
5. `corrupted` / `notADatabase` / `invalidReferences` по результатам probe.

### Candidate, backup и rollback

1. Валидный source копируется в candidate в каталоге рабочей БД (та же ФС); candidate открывается отдельным `AppDatabase`, выполняет миграции/проверки и закрывается.
2. До закрытия текущей БД создаётся rollback snapshot `VACUUM INTO` в том же каталоге. Не создан → рабочая БД открыта, импорт прекращается.
3. Текущая БД закрывается через lifecycle owner; streams/ViewModel больше не используются.
4. Current file → `.pre-import`; candidate → `petdiary.sqlite`. Ни один шаг сначала не удаляет единственную рабочую копию.
5. `onImported` пересоздаёт DI/БД/ViewModels/router factories; пользовательские данные не затираются.
6. Ошибка replace/reopen: новый файл закрывается, `.pre-import`/rollback snapshot возвращается на production path; при успешном rollback — `importFailed` (прежние данные восстановлены), при сбое rollback/reopen — `restoreFailed` (blocking, rollback-файл сохранён, backup actions заблокированы; UI не утверждает, что прежняя БД активна).
7. После успешного rebuild staging/`.pre-import`/rollback удаляются; сбой cleanup не превращает успех в ошибку.
8. Успех → blocking restart dialog; кнопка OK вызывает `restartApp()` (`appRestartTick`, `AppRestartHost` пересоздаёт `PetDiaryApp` с `ValueKey(generation)` и новым локатором).

`BackupViewModel`:
- `state: Signal<BackupState>` (`isBusy`, `status`, `validationError`, `storageError`, `busyAction`, `blocking`, `requiresRestart`).
- Методы `exportShared`, `exportSaved`, `importSelected` при busy немедленно возвращают false; отмена picker/share/save нейтральна; `restoreFailed` не очищается следующим tap; `isBusy` сбрасывается в finally.
- `onStatusChanged` используется DI для записи in-app события и системного action-уведомления (только для `exportSaved` и `importDone`).

## 6. GitHub Updates

```text
API: https://api.github.com/repos/garryk3/petdiary/releases/latest
APK: asset app-release.apk в release
```

- Заголовки `Accept: application/vnd.github+json`, `User-Agent: PetDiary-Update-Check`; timeout 12 с; тело UTF-8 JSON.
- 404 → `null` (`noReleases`); не-200 → `network`; пустой/отсутствующий `tag_name` → `invalid`; `html_url`/`browser_download_url` принимаются только `https`, иначе null.
- APK URL фиксируется по имени ассета `app-release.apk`; произвольные URL не исполняются.
- `UpdateCheckViewModel.loadVersion/init` — PackageInfo; `check()` не допускает parallel calls; `openUpdate()` пробует APK, затем html; оба не открылись → `openFailed`; `noReleases` — информационное состояние, не error-цвет.
- При успешном `updateAvailable` вызывается `onUpdateAvailable` → in-app событие `updateAvailable` (dedupe `update_<tag>`) и системное action-уведомление.

## 7. Android

- Manifest: `INTERNET`, `POST_NOTIFICATIONS`, `USE_EXACT_ALARM`, `SCHEDULE_EXACT_ALARM`, `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS`, `RECEIVE_BOOT_COMPLETED`, `VIBRATE`, `WAKE_LOCK`; `<queries>` VIEW https.
- `MainActivity` (FlutterFragmentActivity) содержит каналы `com.example.petdiary/file_saver` (`saveFile`) и `com.example.petdiary/battery` (`isIgnoringBatteryOptimizations`, `requestIgnoreBatteryOptimizations`). Смена applicationId требует синхронного изменения namespace каналов и тестов.
- `res/raw/keep.xml` сохраняет `@drawable/ic_stat_launcher` и `@raw/notification` при R8.

## 8. Обязательные тесты

- `test/core/features/backup/data/local_database_backup_service_test.dart`: export/import, wrong magic, чужой application_id/новая схема, сбои replace/reopen/rollback, восстановление прежних данных.
- `test/core/features/backup/logic/backup_view_model_test.dart`: share outcomes, cancel pick, validation/blocking states, onStatusChanged.
- `test/core/features/settings/logic/update_check_view_model_test.dart`, `.../github_update_service_test.dart`: версии, ошибки сети/414/404/500-эквиваленты, fallback URL, non-HTTPS.
- `test/app/settings_screen_test.dart`: секции настроек и доступность.
