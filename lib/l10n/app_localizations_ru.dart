// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Дневник питомца';

  @override
  String get navHome => 'Главная';

  @override
  String get navDiary => 'Дневник';

  @override
  String get navPets => 'Питомцы';

  @override
  String get navReminders => 'Напоминания';

  @override
  String get navAnalytics => 'Аналитика';

  @override
  String get navMore => 'Ещё';

  @override
  String get commonBack => 'Назад';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonDone => 'Готово';

  @override
  String get commonDismiss => 'Скрыть';

  @override
  String get colorDefault => 'По умолчанию';

  @override
  String get periodDialogTitle => 'Период';

  @override
  String get periodMonth => 'Месяц';

  @override
  String get periodYear => 'Год';

  @override
  String get periodAll => 'Всё время';

  @override
  String get commonLoading => 'Загрузка…';

  @override
  String get errorStateTitle => 'Не удалось загрузить';

  @override
  String get errorStateMessage =>
      'Не удалось загрузить данные. Попробуйте позже.';

  @override
  String get retry => 'Повторить';

  @override
  String get errorLabel => 'Ошибка';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get edit => 'Изменить';

  @override
  String get add => 'Добавить';

  @override
  String get close => 'Закрыть';

  @override
  String homeGreeting(String name) {
    return 'Привет, $name!';
  }

  @override
  String get homeGreetingNoPet => 'Привет!';

  @override
  String get homeSubtitle => 'Как прошёл день питомца?';

  @override
  String get homeTodaySummary => 'Сегодня';

  @override
  String get homeEntriesToday => 'Записей за сегодня';

  @override
  String get homeWalksToday => 'Прогулок сегодня';

  @override
  String get homeRemindersActive => 'Активных напоминаний';

  @override
  String get homePetsCount => 'Питомцев';

  @override
  String get homeQuickAdd => 'Добавить запись';

  @override
  String get homeAddPet => 'Добавить питомца';

  @override
  String get homeRecentEntries => 'Последние записи';

  @override
  String get homeUpcomingReminders => 'Напоминания';

  @override
  String get homeEmptyTitle => 'Дневник пока пуст';

  @override
  String get homeEmptyMessage => 'Добавьте питомца и первую запись об уходе.';

  @override
  String get homeEmptyAction => 'Добавить питомца';

  @override
  String get homeNoEntries => 'Записей пока нет';

  @override
  String get homeNoReminders => 'Напоминаний пока нет';

  @override
  String get homeSeeAll => 'Все';

  @override
  String get diaryTitle => 'Дневник';

  @override
  String get diaryEmptyTitle => 'Пока нет записей';

  @override
  String get diaryEmptyMessage =>
      'Запишите прогулку, кормление или визит к врачу.';

  @override
  String get diaryAdd => 'Новая запись';

  @override
  String get diaryNewTitle => 'Новая запись';

  @override
  String get diaryEditTitle => 'Редактировать запись';

  @override
  String get diaryFilterAll => 'Все питомцы';

  @override
  String get diaryFilterPet => 'Питомец';

  @override
  String get diarySearchLabel => 'Поиск';

  @override
  String get diarySearchHint => 'Заголовок или заметка';

  @override
  String get diarySearchClear => 'Очистить поиск';

  @override
  String get diaryKindFilterLabel => 'Вид записи';

  @override
  String get diaryKindFilterAll => 'Все виды';

  @override
  String get periodDateFrom => 'С';

  @override
  String get periodDateTo => 'По';

  @override
  String get diaryFiltersReset => 'Сбросить';

  @override
  String get diaryNothingFoundTitle => 'Ничего не найдено';

  @override
  String get diaryNothingFoundMessage => 'Измените фильтры или сбросьте их.';

  @override
  String get diaryFiltersResetAction => 'Сбросить фильтры';

  @override
  String get diaryKindLabel => 'Тип записи';

  @override
  String get diaryTitleLabel => 'Заголовок';

  @override
  String get diaryTitleHint => 'Например, утренняя прогулка';

  @override
  String get diaryNotesLabel => 'Заметки';

  @override
  String get diaryNotesHint => 'Что важно запомнить?';

  @override
  String get diaryDurationLabel => 'Длительность, мин';

  @override
  String get diaryDurationHint => 'Необязательно';

  @override
  String get diaryDateTimeLabel => 'Когда';

  @override
  String get diaryPetLabel => 'Питомец';

  @override
  String get diaryMedicineLabel => 'Лекарство';

  @override
  String get diaryMedicineNone => 'Без лекарства';

  @override
  String get diaryMedicineEmptyHint => 'Справочник лекарств пуст.';

  @override
  String get diaryMedicineAdd => 'Добавить лекарство';

  @override
  String get medicinesTitle => 'Лекарства';

  @override
  String get medicinesAdd => 'Новое лекарство';

  @override
  String get medicinesEmptyTitle => 'Лекарств нет';

  @override
  String get medicinesEmptyMessage =>
      'Добавьте лекарства, чтобы выбирать их в записях дневника.';

  @override
  String get medicinesSettingsSubtitle => 'Название и описание';

  @override
  String get medicineFormNewTitle => 'Новое лекарство';

  @override
  String get medicineFormEditTitle => 'Лекарство';

  @override
  String get medicineNameLabel => 'Название';

  @override
  String get medicineNameHint => 'Например, Антигельминтик';

  @override
  String get medicineNameRequired => 'Укажите название';

  @override
  String get medicineDescriptionLabel => 'Описание';

  @override
  String get medicineDescriptionHint => 'Дозировка, как принимать, заметки';

  @override
  String get medicineSaved => 'Лекарство сохранено';

  @override
  String get medicineDeleted => 'Лекарство удалено';

  @override
  String get medicineSaveFailed => 'Не удалось сохранить лекарство';

  @override
  String get medicineDeleteConfirmTitle => 'Удалить лекарство?';

  @override
  String medicineDeleteConfirmMessage(String name) {
    return 'Удалить «$name» из справочника?';
  }

  @override
  String get medicineDeleteConfirm => 'Удалить';

  @override
  String get medicineInUseTitle => 'Нельзя удалить';

  @override
  String medicineInUse(int count) {
    return 'Лекарство используется в записях дневника ($count) и не может быть удалено.';
  }

  @override
  String get diarySaveFailed => 'Не удалось сохранить запись';

  @override
  String get diaryDeleteConfirmTitle => 'Удалить запись?';

  @override
  String diaryDeleteConfirmMessage(String title) {
    return 'Запись «$title» будет удалена без возможности восстановления.';
  }

  @override
  String get diaryDeleteConfirm => 'Удалить';

  @override
  String get diaryDeleted => 'Запись удалена';

  @override
  String get diarySaved => 'Запись сохранена';

  @override
  String diaryDuration(int minutes) {
    return '$minutes мин';
  }

  @override
  String get diaryDurationInvalid => 'Введите целое число минут (до 1440)';

  @override
  String get diaryNeedPet => 'Сначала добавьте питомца';

  @override
  String get diaryPetMissing => 'Питомец не найден';

  @override
  String get entryKindWalk => 'Прогулка';

  @override
  String get entryKindFeeding => 'Кормление';

  @override
  String get entryKindMedication => 'Лекарство';

  @override
  String get entryKindVet => 'Ветклиника';

  @override
  String get entryKindGrooming => 'Груминг';

  @override
  String get entryKindPlay => 'Игра';

  @override
  String get entryKindTraining => 'Дрессировка';

  @override
  String get entryKindNote => 'Заметка';

  @override
  String get petsTitle => 'Питомцы';

  @override
  String get petsEmptyTitle => 'Нет питомцев';

  @override
  String get petsEmptyMessage =>
      'Добавьте профиль собаки, чтобы вести дневник ухода.';

  @override
  String get petsAdd => 'Добавить питомца';

  @override
  String get petNewTitle => 'Новый питомец';

  @override
  String get petEditTitle => 'Профиль питомца';

  @override
  String get petNameLabel => 'Имя';

  @override
  String get petNameHint => 'Например, Рекс';

  @override
  String get petBreedLabel => 'Порода';

  @override
  String get petBreedHint => 'Необязательно';

  @override
  String get petBirthDateLabel => 'Дата рождения';

  @override
  String get petBirthDateNotSet => 'Не указана';

  @override
  String get petWeightLabel => 'Вес, кг';

  @override
  String get petWeightHint => 'Необязательно';

  @override
  String get petNotesLabel => 'Заметки';

  @override
  String get petNotesHint => 'Характер, особенности, аллергии';

  @override
  String get petEmojiLabel => 'Эмодзи';

  @override
  String get petEmojiHint => '🐶';

  @override
  String get petNameRequired => 'Укажите имя питомца';

  @override
  String get petWeightInvalid => 'Введите вес числом';

  @override
  String get petSaved => 'Профиль сохранён';

  @override
  String get petSaveFailed => 'Не удалось сохранить профиль';

  @override
  String get petDeleteConfirmTitle => 'Удалить питомца?';

  @override
  String petDeleteConfirmMessage(String name) {
    return 'Все записи и напоминания питомца «$name» будут удалены.';
  }

  @override
  String get petDeleteConfirm => 'Удалить';

  @override
  String get petDeleted => 'Питомец удалён';

  @override
  String petAgeYears(int years) {
    return '$years г.';
  }

  @override
  String petAgeMonths(int months) {
    return '$months мес.';
  }

  @override
  String get petAgeUnknown => 'Возраст не указан';

  @override
  String petWeightValue(String weight) {
    return '$weight кг';
  }

  @override
  String get petBirthdayToday => 'Сегодня день рождения!';

  @override
  String get remindersTitle => 'Напоминания';

  @override
  String get remindersEmptyTitle => 'Нет напоминаний';

  @override
  String get remindersEmptyMessage =>
      'Создайте напоминание о прогулке, кормлении или лекарстве.';

  @override
  String get remindersAdd => 'Новое напоминание';

  @override
  String get reminderNewTitle => 'Новое напоминание';

  @override
  String get reminderEditTitle => 'Редактировать напоминание';

  @override
  String get reminderTitleLabel => 'Название';

  @override
  String get reminderTitleHint => 'Например, вечерняя прогулка';

  @override
  String get reminderTitleRequired => 'Укажите название';

  @override
  String get reminderKindLabel => 'Тип';

  @override
  String get reminderPetLabel => 'Питомец';

  @override
  String get reminderNoPet => 'Без питомца';

  @override
  String get reminderTimeLabel => 'Время';

  @override
  String get reminderTimeHint => 'ЧЧ:ММ';

  @override
  String get reminderTimeInvalid => 'Введите время в формате ЧЧ:ММ';

  @override
  String get reminderDaysLabel => 'Дни недели';

  @override
  String get reminderDaysRequired => 'Выберите хотя бы один день';

  @override
  String get reminderSaveFailed => 'Не удалось сохранить напоминание';

  @override
  String get reminderSaved => 'Напоминание сохранено';

  @override
  String get reminderDeleted => 'Напоминание удалено';

  @override
  String get reminderDeleteConfirmTitle => 'Удалить напоминание?';

  @override
  String reminderDeleteConfirmMessage(String title) {
    return 'Напоминание «$title» будет удалено.';
  }

  @override
  String get reminderDeleteConfirm => 'Удалить';

  @override
  String get reminderNotificationBody => 'Пора позаботиться о питомце';

  @override
  String get reminderEnabled => 'Включено';

  @override
  String get reminderEveryDay => 'Каждый день';

  @override
  String get reminderWeekdays => 'По будням';

  @override
  String get reminderWeekends => 'По выходным';

  @override
  String get reminderToggleFailed => 'Не удалось изменить напоминание';

  @override
  String get reminderKindOther => 'Другое';

  @override
  String get weekdayMonShort => 'Пн';

  @override
  String get weekdayTueShort => 'Вт';

  @override
  String get weekdayWedShort => 'Ср';

  @override
  String get weekdayThuShort => 'Чт';

  @override
  String get weekdayFriShort => 'Пт';

  @override
  String get weekdaySatShort => 'Сб';

  @override
  String get weekdaySunShort => 'Вс';

  @override
  String get analyticsTitle => 'Аналитика';

  @override
  String get analyticsPeriodWeek => '7 дней';

  @override
  String get analyticsPeriodMonth => '30 дней';

  @override
  String get analyticsPeriodAll => 'Всё время';

  @override
  String get analyticsTotalEntries => 'Всего записей';

  @override
  String get analyticsWalks => 'Прогулок';

  @override
  String get analyticsFeedings => 'Кормлений';

  @override
  String get analyticsMedications => 'Лекарств';

  @override
  String get analyticsByKind => 'По типам';

  @override
  String get analyticsByPet => 'По питомцам';

  @override
  String get analyticsEmptyTitle => 'Нет данных';

  @override
  String get analyticsEmptyMessage =>
      'Добавьте записи в дневник, чтобы увидеть статистику.';

  @override
  String analyticsCount(int count) {
    return '$count';
  }

  @override
  String get notificationsTitle => 'Уведомления';

  @override
  String get notificationsTooltip => 'Уведомления';

  @override
  String notificationsTooltipUnread(int count) {
    return 'Уведомления: $count непрочитанных';
  }

  @override
  String get notificationsEmptyTitle => 'Нет уведомлений';

  @override
  String get notificationsEmptyMessage =>
      'Здесь появятся события дневника и обновлений.';

  @override
  String get notificationsMarkAllRead => 'Прочитать все';

  @override
  String notificationsPetAdded(String name) {
    return 'Добавлен питомец: $name';
  }

  @override
  String notificationsEntryAdded(String title) {
    return 'Новая запись: $title';
  }

  @override
  String notificationsReminderCreated(String title) {
    return 'Создано напоминание: $title';
  }

  @override
  String get notificationsBackupSaved => 'Резервная копия сохранена';

  @override
  String get notificationsBackupImported =>
      'Данные восстановлены из резервной копии';

  @override
  String notificationsUpdateAvailable(String tag) {
    return 'Доступно обновление $tag';
  }

  @override
  String get moreTitle => 'Ещё';

  @override
  String get moreAppSection => 'Приложение';

  @override
  String get moreSettings => 'Настройки';

  @override
  String get moreAbout => 'О приложении';

  @override
  String get aboutTitle => 'О приложении';

  @override
  String get aboutDescription =>
      'Дневник питомца помогает вести профиль собаки, ветпаспорт, вес и кормление, записывать прогулки и визиты к врачу, а также вовремя напоминать о важных делах.';

  @override
  String get aboutFeaturesTitle => 'Что внутри';

  @override
  String get aboutFeatures =>
      'Профили питомцев с ветданными и фото, дневник ухода, ветпаспорт с напоминаниями, график веса, план кормления, документы, статистика, здоровье и лекарства, резервные копии и проверка обновлений.';

  @override
  String get aboutDisclaimerTitle => 'Важно';

  @override
  String get aboutDisclaimer =>
      'Приложение не заменяет ветеринарного врача. Данные хранятся локально на устройстве; делайте резервные копии.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsDisplaySection => 'Отображение';

  @override
  String get settingsHealthSection => 'Здоровье';

  @override
  String get healthPageTitle => 'Здоровье';

  @override
  String get healthNoPetTitle => 'Нет активного питомца';

  @override
  String get healthNoPetMessage =>
      'Добавьте питомца, чтобы вести раздел здоровья.';

  @override
  String get healthUpcomingSection => 'Ближайшие процедуры здоровья';

  @override
  String get healthUpcomingEmpty => 'На ближайшее время процедур здоровья нет';

  @override
  String get healthMedicinesSection => 'Лекарства';

  @override
  String get healthAddMedicine => 'Добавить лекарство';

  @override
  String get healthMedicationsEmpty => 'Записей о приёме лекарств пока нет';

  @override
  String get healthMedicationHistoryOpen => 'Вся история';

  @override
  String get healthPassportSection => 'Прививки и ветпаспорт';

  @override
  String get healthPassportEmpty => 'Записей ветпаспорта пока нет';

  @override
  String get healthPassportAdd => 'Добавить запись';

  @override
  String get healthAllergiesSection => 'Аллергии и хронические болезни';

  @override
  String get healthAllergiesEmpty => 'Не указано';

  @override
  String get healthOpenPassport => 'Открыть паспорт питомца';

  @override
  String get healthSymptomsSection => 'Симптомы и визиты к врачу';

  @override
  String get healthSymptomsEmpty => 'Записей о симптомах и визитах нет';

  @override
  String get medicationHistoryTitle => 'История лекарств';

  @override
  String get medicationHistoryAll => 'Всё время';

  @override
  String get medicationHistoryPeriod => 'Период';

  @override
  String get medicationHistoryFrom => 'С';

  @override
  String get medicationHistoryTo => 'По';

  @override
  String get medicationHistoryDatePlaceholder => 'Выберите дату';

  @override
  String get medicationHistoryEmpty => 'Записей о приёме лекарств пока нет';

  @override
  String get medicationHistoryEmptyPeriod => 'За выбранный период записей нет';

  @override
  String get medicationHistoryEmptyMessage =>
      'Записи о приёме лекарств появляются из дневника (вид «Лекарство»).';

  @override
  String get medicationHistoryLoadMore => 'Показать ещё';

  @override
  String get settingsThemeLabel => 'Тема';

  @override
  String get settingsThemeSystem => 'Как в системе';

  @override
  String get settingsThemeLight => 'Светлая';

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsSkipSplashLabel => 'Пропускать видеозаставку';

  @override
  String get settingsNotificationsSection => 'Уведомления';

  @override
  String get settingsNotificationsEnabled => 'Уведомления включены';

  @override
  String get settingsNotificationsDisabled => 'Уведомления отключены';

  @override
  String get settingsNotificationsUnknown => 'Статус уведомлений неизвестен';

  @override
  String get settingsNotificationsExactEnabled => 'Точные будильники включены';

  @override
  String get settingsNotificationsExactDisabled =>
      'Точные будильники отключены';

  @override
  String get settingsNotificationsRequest => 'Разрешить уведомления';

  @override
  String get settingsNotificationsExactRequest => 'Настроить точные будильники';

  @override
  String get settingsNotificationsExactHint =>
      'Без точных будильников Android может откладывать напоминания. На Xiaomi, Huawei и Samsung дополнительно отключите оптимизацию батареи.';

  @override
  String get settingsNotificationsBatteryEnabled =>
      'Оптимизация батареи включена';

  @override
  String get settingsNotificationsBatteryExempt =>
      'Оптимизация батареи отключена для приложения';

  @override
  String get settingsNotificationsBatteryRequest => 'Отключить оптимизацию';

  @override
  String get settingsNotificationsBatteryHint =>
      'Нужно не всем: некоторые прошивки откладывают фоновые напоминания, пока включена оптимизация батареи.';

  @override
  String get settingsNotificationsErrorCheck =>
      'Не удалось проверить разрешения';

  @override
  String get settingsNotificationsErrorRequest =>
      'Не удалось запросить разрешение';

  @override
  String get settingsNotificationsErrorBatteryRequest =>
      'Не удалось запросить исключение из оптимизации батареи';

  @override
  String get settingsNotificationsHint =>
      'Приложение присылает напоминания о прогулках, кормлении и лекарствах, а также сообщения о важных действиях.';

  @override
  String get settingsBackupSection => 'Резервная копия';

  @override
  String get settingsBackupWarning =>
      'Файл резервной копии не зашифрован и содержит ваши данные о питомцах. Храните и передавайте его только доверенным способом.';

  @override
  String get backupShare => 'Поделиться';

  @override
  String get backupSave => 'Сохранить файл';

  @override
  String get backupImport => 'Импортировать';

  @override
  String get backupImportConfirmTitle => 'Заменить данные?';

  @override
  String get backupImportConfirmMessage =>
      'Текущие локальные данные будут заменены. Рекомендуется сначала сохранить резервную копию.';

  @override
  String get backupImportConfirm => 'Заменить';

  @override
  String get backupRestartTitle => 'Импорт завершён';

  @override
  String get backupRestartMessage =>
      'Данные загружены. Приложение будет перезапущено, чтобы открыть новую базу.';

  @override
  String get backupRestartOk => 'Перезапустить';

  @override
  String get backupExportShared => 'Файл передан системе.';

  @override
  String get backupExportSaved => 'Резервная копия сохранена.';

  @override
  String get backupShareCancelled => 'Отправка отменена.';

  @override
  String get backupShareUnknown =>
      'Файл подготовлен. Результат отправки неизвестен.';

  @override
  String get backupSaveCancelled => 'Сохранение отменено.';

  @override
  String get backupImportDone => 'Импорт выполнен.';

  @override
  String get backupExportFailed => 'Не удалось создать резервную копию.';

  @override
  String get backupImportFailed =>
      'Импорт не выполнен, прежние данные восстановлены.';

  @override
  String get backupRestoreFailed =>
      'Не удалось автоматически восстановить прежние данные. Не вводите новые данные и не повторяйте импорт. Rollback-файл сохранён на устройстве.';

  @override
  String get backupValidationNotDatabase =>
      'Выбранный файл не является базой данных.';

  @override
  String get backupValidationCorrupted => 'Файл резервной копии повреждён.';

  @override
  String backupValidationNewerSchema(int schema, int installed) {
    return 'Копия создана более новой версией приложения (схема $schema, поддерживается $installed).';
  }

  @override
  String get backupValidationOtherApp =>
      'Файл не является резервной копией Дневника питомца.';

  @override
  String get backupValidationReferences =>
      'В резервной копии нарушены ссылки между данными.';

  @override
  String get settingsAboutSection => 'О приложении и обновлениях';

  @override
  String settingsUpdateVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get updateVersionUnavailable => 'Версия недоступна';

  @override
  String get updateCheck => 'Проверить обновления';

  @override
  String get updateOpen => 'Открыть страницу обновления';

  @override
  String get updateChecking => 'Проверяем обновления…';

  @override
  String get updateUpToDate => 'У вас последняя версия.';

  @override
  String get updateAvailableSimple => 'Доступно обновление.';

  @override
  String updateAvailable(String tag) {
    return 'Доступно обновление $tag.';
  }

  @override
  String get updateNoReleases => 'Релизов пока нет.';

  @override
  String get updateNetworkError =>
      'Нет соединения с GitHub. Проверьте интернет и повторите.';

  @override
  String get updateInvalidResponse => 'GitHub вернул неожиданный ответ.';

  @override
  String get updateCheckError => 'Не удалось проверить обновления.';

  @override
  String get updateOpenFailed => 'Не удалось открыть браузер.';

  @override
  String get notFoundTitle => 'Страница не найдена';

  @override
  String get notFoundMessage => 'Такой страницы нет. Вернитесь на главную.';

  @override
  String get notFoundHome => 'На главную';

  @override
  String get actionBackupSavedTitle => 'Резервная копия';

  @override
  String get actionBackupSavedBody => 'Файл резервной копии сохранён.';

  @override
  String get actionBackupImportedTitle => 'Импорт завершён';

  @override
  String get actionBackupImportedBody =>
      'Данные восстановлены из резервной копии.';

  @override
  String get actionUpdateTitle => 'Обновление Дневника питомца';

  @override
  String actionUpdateBody(String tag) {
    return 'Доступна версия $tag.';
  }

  @override
  String get petSexLabel => 'Пол';

  @override
  String get petSexMale => 'Мальчик';

  @override
  String get petSexFemale => 'Девочка';

  @override
  String get petSexUnknown => 'Не указан';

  @override
  String get petPhotoLabel => 'Фото';

  @override
  String get petPhotoEmpty => 'Фото не выбрано';

  @override
  String get petPickPhoto => 'Выбрать фото';

  @override
  String get petReplacePhoto => 'Заменить фото';

  @override
  String get petRemovePhoto => 'Убрать фото';

  @override
  String get petColorLabel => 'Окрас';

  @override
  String get petColorHint => 'Например, рыжий с белым';

  @override
  String get petChipLabel => 'Чип / клеймо';

  @override
  String get petChipHint => 'Номер микрочипа или клейма';

  @override
  String get petVetPassportLabel => 'Номер ветпаспорта';

  @override
  String get petVetPassportHint => 'Номер документа';

  @override
  String get petSterilizedLabel => 'Стерилизован(а)';

  @override
  String get petBirthWeightLabel => 'Вес при рождении, кг';

  @override
  String get petTargetWeightLabel => 'Целевой вес, кг';

  @override
  String get petAllergiesLabel => 'Аллергии';

  @override
  String get petAllergiesHint => 'На что аллергия';

  @override
  String get petChronicLabel => 'Хронические болезни';

  @override
  String get petChronicHint => 'Диагнозы и особенности';

  @override
  String get petFeedingNotesLabel => 'Особенности питания';

  @override
  String get petFeedingNotesHint => 'Корм, ограничения, лакомства';

  @override
  String get petOwnerContactLabel => 'Контакт владельца';

  @override
  String get petOwnerContactHint => 'Телефон или мессенджер';

  @override
  String get petVetContactLabel => 'Контакт ветеринара';

  @override
  String get petVetContactHint => 'Клиника и телефон';

  @override
  String get petMainSection => 'Основное';

  @override
  String get petVetSection => 'Ветеринарные данные';

  @override
  String get petCareSection => 'Уход и контакты';

  @override
  String get attachmentEmpty => 'Файл не выбран';

  @override
  String get attachmentPick => 'Выбрать файл';

  @override
  String get attachmentReplace => 'Заменить файл';

  @override
  String get attachmentRemove => 'Убрать файл';

  @override
  String get attachmentImageLabel => 'Вложение';

  @override
  String get healthTitle => 'Ветпаспорт';

  @override
  String get healthAdd => 'Добавить процедуру';

  @override
  String get healthEmptyTitle => 'Ветпаспорт пуст';

  @override
  String get healthEmptyMessage =>
      'Добавьте прививку, дегельминтизацию или осмотр.';

  @override
  String get healthDisclaimer =>
      'Раздел помогает вести записи, но не заменяет ветеринарного врача. Схемы вакцинации и обработок согласуйте с врачом.';

  @override
  String get healthFormNewTitle => 'Новая процедура';

  @override
  String get healthFormEditTitle => 'Редактировать процедуру';

  @override
  String get healthKindLabel => 'Вид процедуры';

  @override
  String get healthKindVaccination => 'Прививка';

  @override
  String get healthKindDeworming => 'Дегельминтизация';

  @override
  String get healthKindParasite => 'Обработка от блох и клещей';

  @override
  String get healthKindCheckup => 'Осмотр';

  @override
  String get healthKindOther => 'Другое';

  @override
  String get healthTitleLabel => 'Название';

  @override
  String get healthTitleHint => 'Например, вакцинация от бешенства';

  @override
  String get healthTitleRequired => 'Укажите название';

  @override
  String get healthPetLabel => 'Питомец';

  @override
  String get healthPetRequired => 'Выберите питомца';

  @override
  String get healthPetMissing => 'Питомец не найден';

  @override
  String get healthPerformedLabel => 'Дата выполнения';

  @override
  String get healthNextEnabled => 'Есть следующая дата';

  @override
  String get healthNextLabel => 'Следующая дата';

  @override
  String get healthNextBeforePerformed =>
      'Следующая дата не может быть раньше даты выполнения';

  @override
  String get healthReminderDaysLabel => 'Напомнить за, дней';

  @override
  String get healthReminderDaysInvalid => 'Введите число от 0 до 365';

  @override
  String get healthReminderHint =>
      'Уведомление придёт в 09:00 за указанное число дней до следующей даты.';

  @override
  String get healthDoseLabel => 'Доза / серия';

  @override
  String get healthDoseHint => 'Например, 1 мл или серия 123';

  @override
  String get healthClinicLabel => 'Клиника';

  @override
  String get healthClinicHint => 'Название ветклиники';

  @override
  String get healthDoctorLabel => 'Врач';

  @override
  String get healthDoctorHint => 'Фамилия и имя врача';

  @override
  String get healthNotesLabel => 'Заметки';

  @override
  String get healthNotesHint => 'Реакции, рекомендации, номер документа';

  @override
  String get healthAttachmentLabel => 'Фото документа';

  @override
  String get healthSaved => 'Процедура сохранена';

  @override
  String get healthSaveFailed => 'Не удалось сохранить процедуру';

  @override
  String get healthDeleted => 'Процедура удалена';

  @override
  String get healthDeleteConfirmTitle => 'Удалить процедуру?';

  @override
  String healthDeleteConfirmMessage(String title) {
    return 'Запись «$title» будет удалена.';
  }

  @override
  String get healthDeleteConfirm => 'Удалить';

  @override
  String get healthStatusDone => 'Сделано';

  @override
  String get healthStatusUpcoming => 'Запланировано';

  @override
  String get healthStatusDueSoon => 'Скоро';

  @override
  String get healthStatusOverdue => 'Просрочено';

  @override
  String healthNextDateValue(String date) {
    return 'Следующая дата: $date';
  }

  @override
  String healthPerformedDateValue(String date) {
    return 'Выполнено: $date';
  }

  @override
  String get healthRecordNotificationBody =>
      'Пора выполнить процедуру из ветпаспорта';

  @override
  String notificationsHealthAdded(String title) {
    return 'Добавлена процедура: $title';
  }

  @override
  String get weightTitle => 'Вес и рост';

  @override
  String get weightAdd => 'Добавить взвешивание';

  @override
  String get weightEmptyTitle => 'Нет измерений';

  @override
  String get weightEmptyMessage =>
      'Добавьте первое взвешивание, чтобы видеть динамику.';

  @override
  String get weightChartTitle => 'Динамика веса';

  @override
  String weightChartSummaryGranularity(
    String granularity,
    int count,
    String last,
  ) {
    return 'График веса ($granularity): $count измерений, последнее $last';
  }

  @override
  String get weightChartGranularityDay => 'по дням';

  @override
  String get weightChartGranularityMonth => 'по месяцам';

  @override
  String get weightChartGranularityYear => 'по годам';

  @override
  String get weightChartFallbackAllHistory =>
      'За выбранный период мало взвешиваний — показана вся история';

  @override
  String get weightLatestLabel => 'Текущий вес';

  @override
  String get weightTargetLabel => 'Целевой вес';

  @override
  String get weightChangeLabel => 'Изменение';

  @override
  String get weightTargetNotSet => 'Не указан';

  @override
  String get weightFormNewTitle => 'Новое взвешивание';

  @override
  String get weightFormEditTitle => 'Редактировать взвешивание';

  @override
  String get weightDateLabel => 'Дата взвешивания';

  @override
  String get weightValueLabel => 'Вес, кг';

  @override
  String get weightValueHint => 'Например, 12.5';

  @override
  String get weightValueInvalid => 'Введите вес числом (0–500 кг)';

  @override
  String get weightNoteLabel => 'Заметка';

  @override
  String get weightNoteHint => 'Необязательно';

  @override
  String get weightSaved => 'Взвешивание сохранено';

  @override
  String get weightSaveFailed => 'Не удалось сохранить взвешивание';

  @override
  String get weightDeleted => 'Взвешивание удалено';

  @override
  String get weightDeleteConfirmTitle => 'Удалить взвешивание?';

  @override
  String weightDeleteConfirmMessage(String date) {
    return 'Измерение от $date будет удалено.';
  }

  @override
  String get weightDeleteConfirm => 'Удалить';

  @override
  String weightKgValue(String value) {
    return '$value кг';
  }

  @override
  String get feedingTitle => 'Кормление';

  @override
  String get feedingPlanSection => 'План кормления';

  @override
  String get feedingFoodKindLabel => 'Тип корма';

  @override
  String get feedingKindDry => 'Сухой';

  @override
  String get feedingKindWet => 'Влажный';

  @override
  String get feedingKindNatural => 'Натуральный';

  @override
  String get feedingKindMixed => 'Смешанный';

  @override
  String get feedingBrandLabel => 'Бренд / корм';

  @override
  String get feedingBrandHint => 'Название корма';

  @override
  String get feedingManualNormLabel => 'Ручная норма, г/день';

  @override
  String get feedingManualNormHint => 'Сколько корма давать в день';

  @override
  String get feedingManualNormInvalid => 'Введите число больше 0';

  @override
  String get feedingNotesLabel => 'Заметки о кормлении';

  @override
  String get feedingNotesHint => 'Режим, ограничения';

  @override
  String get feedingSave => 'Сохранить план';

  @override
  String get feedingSaved => 'План кормления сохранён';

  @override
  String get feedingSaveFailed => 'Не удалось сохранить план';

  @override
  String get feedingDeleted => 'План кормления удалён';

  @override
  String get feedingDelete => 'Удалить план';

  @override
  String feedingNormGrams(String value) {
    return '$value г/день';
  }

  @override
  String get feedingHistorySection => 'Последние кормления';

  @override
  String get feedingHistoryEmpty => 'Записей о кормлении пока нет';

  @override
  String get feedingCreateReminder => 'Создать напоминание';

  @override
  String get feedingNoPet => 'Сначала добавьте питомца';

  @override
  String get documentsTitle => 'Документы';

  @override
  String get documentsAdd => 'Добавить документ';

  @override
  String get documentsEmptyTitle => 'Документов нет';

  @override
  String get documentsEmptyMessage =>
      'Добавьте ветпаспорт, анализы или чеки с фото.';

  @override
  String get documentsDisclaimer =>
      'Документы хранятся локально на устройстве. Делайте резервные копии.';

  @override
  String get documentsFormNewTitle => 'Новый документ';

  @override
  String get documentsFormEditTitle => 'Редактировать документ';

  @override
  String get documentsKindLabel => 'Тип документа';

  @override
  String get documentsKindPassport => 'Ветпаспорт';

  @override
  String get documentsKindTests => 'Анализы';

  @override
  String get documentsKindReceipt => 'Чек';

  @override
  String get documentsKindOther => 'Другое';

  @override
  String get documentsTitleLabel => 'Название';

  @override
  String get documentsTitleHint => 'Например, биохимия крови';

  @override
  String get documentsTitleRequired => 'Укажите название';

  @override
  String get documentsPetLabel => 'Питомец';

  @override
  String get documentsPetMissing => 'Питомец не найден';

  @override
  String get documentsDateLabel => 'Дата документа';

  @override
  String get documentsExpiresEnabled => 'Есть срок действия';

  @override
  String get documentsExpiresLabel => 'Действует до';

  @override
  String get documentsExpiresInvalid =>
      'Срок не может быть раньше даты документа';

  @override
  String get documentsFileLabel => 'Файл / фото';

  @override
  String get documentsNotesLabel => 'Заметки';

  @override
  String get documentsNotesHint => 'Комментарий к документу';

  @override
  String get documentsSaved => 'Документ сохранён';

  @override
  String get documentsSaveFailed => 'Не удалось сохранить документ';

  @override
  String get documentsDeleted => 'Документ удалён';

  @override
  String get documentsDeleteConfirmTitle => 'Удалить документ?';

  @override
  String documentsDeleteConfirmMessage(String title) {
    return 'Документ «$title» будет удалён.';
  }

  @override
  String get documentsDeleteConfirm => 'Удалить';

  @override
  String documentsExpiresValue(String date) {
    return 'Действует до $date';
  }

  @override
  String get homeCareSection => 'Забота';

  @override
  String get homeHealthTile => 'Ветпаспорт';

  @override
  String get homeHealthSubtitle => 'Прививки, обработки и осмотры';

  @override
  String get homeWeightTile => 'Вес и рост';

  @override
  String get homeFeedingTile => 'Кормление';

  @override
  String get homeDocumentsTile => 'Документы';

  @override
  String get homeUpcomingProcedures => 'Ближайшие процедуры';

  @override
  String get homeNoProcedures => 'Процедур пока нет';

  @override
  String homeHealthStats(int overdue, int soon) {
    return 'Просрочено: $overdue · скоро: $soon';
  }

  @override
  String get moreCareSection => 'Забота о питомце';

  @override
  String get entryKindSymptom => 'Симптом';

  @override
  String get settingsPetsSection => 'Питомцы';

  @override
  String get settingsPetsSubtitle => 'Профили, ветданные и фото';

  @override
  String homeDocumentsCount(int count) {
    return 'Документов: $count';
  }

  @override
  String get timePickerPlaceholder => 'Выберите время';

  @override
  String get navProcedures => 'Процедуры';

  @override
  String get proceduresTitle => 'Процедуры';

  @override
  String get proceduresAdd => 'Новая процедура';

  @override
  String get proceduresEmptyTitle => 'Нет процедур';

  @override
  String get proceduresEmptyMessage =>
      'Создайте процедуру ухода: прогулку, кормление или мытьё.';

  @override
  String get proceduresNeedCategory => 'Сначала создайте категорию процедур.';

  @override
  String get proceduresCategoriesTooltip => 'Категории процедур';

  @override
  String get procedureFormNewTitle => 'Новая процедура';

  @override
  String get procedureFormEditTitle => 'Редактировать процедуру';

  @override
  String get procedureCategoryLabel => 'Категория';

  @override
  String get procedureCategoryRequired => 'Выберите категорию';

  @override
  String get procedureAddCategory => 'Добавить категорию';

  @override
  String get procedureTitleLabel => 'Название';

  @override
  String get procedureTitleHint => 'По умолчанию — название категории';

  @override
  String get procedureScheduleSection => 'Расписание';

  @override
  String get procedureScheduleTypeLabel => 'Тип расписания';

  @override
  String get procedureScheduleDaily => 'Несколько раз в день';

  @override
  String get procedureScheduleWeekly => 'По дням недели';

  @override
  String get procedureScheduleInterval => 'С интервалом';

  @override
  String get procedureTimesLabel => 'Время выполнения';

  @override
  String get procedureTimesAdd => 'Добавить время';

  @override
  String get procedureTimesRemoveTooltip => 'Удалить время';

  @override
  String get procedureTimesRequired => 'Добавьте хотя бы одно время';

  @override
  String get procedureTimesMax => 'Не более 8 времён в сутки';

  @override
  String get procedureIntervalValueLabel => 'Интервал';

  @override
  String get procedureIntervalHint => 'Например, 2';

  @override
  String get procedureIntervalInvalid => 'Введите целое число от 1 до 365';

  @override
  String get procedureIntervalUnitLabel => 'Единица';

  @override
  String get procedureIntervalUnitDays => 'Дни';

  @override
  String get procedureIntervalUnitWeeks => 'Недели';

  @override
  String get procedureIntervalUnitMonths => 'Месяцы';

  @override
  String get procedureIntervalAnchorLabel => 'Отсчёт';

  @override
  String get procedureIntervalAnchorFixed => 'По календарю (от даты старта)';

  @override
  String get procedureIntervalAnchorCompletion => 'От выполнения процедуры';

  @override
  String get procedureStartDateLabel => 'Дата начала';

  @override
  String get procedureEndDateEnabled => 'Есть дата окончания';

  @override
  String get procedureEndDateLabel => 'Дата окончания';

  @override
  String get procedureEndBeforeStart =>
      'Дата окончания не может быть раньше даты начала';

  @override
  String get procedureActiveLabel => 'Активна';

  @override
  String get procedureRequiresDataLabel =>
      'Требует ввода данных при выполнении';

  @override
  String get procedureSaved => 'Процедура сохранена';

  @override
  String get procedureSaveFailed => 'Не удалось сохранить процедуру';

  @override
  String get procedureDeleted => 'Процедура удалена';

  @override
  String get procedureDeleteConfirmTitle => 'Удалить процедуру?';

  @override
  String procedureDeleteConfirmMessage(String title) {
    return 'Процедура «$title» и её расписание будут удалены.';
  }

  @override
  String get procedureDeleteConfirm => 'Удалить';

  @override
  String get procedureStatusPlanned => 'Запланировано';

  @override
  String get procedureStatusDone => 'Выполнено';

  @override
  String get procedureStatusSkipped => 'Пропущено';

  @override
  String get procedureMarkDone => 'Отметить выполненной';

  @override
  String get procedureMarkSkipped => 'Пропустить';

  @override
  String get procedureDoneDialogTitle => 'Выполнение процедуры';

  @override
  String get procedureDoneNoteLabel => 'Заметка (необязательно)';

  @override
  String get procedureDoneConfirm => 'Выполнено';

  @override
  String get procedureNotificationBody => 'Пора выполнить процедуру';

  @override
  String get proceduresTodaySection => 'Процедуры на сегодня';

  @override
  String get proceduresTodayEmpty => 'На сегодня процедур нет';

  @override
  String get missedProceduresSection => 'Пропущенные процедуры';

  @override
  String get missedProceduresLoadMore => 'Показать ещё';

  @override
  String notificationsProcedureCreated(String title) {
    return 'Создана процедура: $title';
  }

  @override
  String get procedureCategoriesTitle => 'Категории процедур';

  @override
  String get procedureCategoriesAdd => 'Новая категория';

  @override
  String get procedureCategoriesEmptyTitle => 'Категорий нет';

  @override
  String get procedureCategoriesEmptyMessage =>
      'Создайте категорию: прогулка, кормление, мытьё.';

  @override
  String get procedureCategoryNameLabel => 'Название категории';

  @override
  String get procedureCategoryNameHint => 'Например, Прогулка';

  @override
  String get procedureCategoryNameRequired => 'Укажите название';

  @override
  String get procedureCategoryEmojiLabel => 'Эмодзи';

  @override
  String get procedureCategoryEmojiHint => '🐕';

  @override
  String get procedureCategorySaved => 'Категория сохранена';

  @override
  String get procedureCategorySaveFailed => 'Не удалось сохранить категорию';

  @override
  String get procedureCategoryDeleted => 'Категория удалена';

  @override
  String get procedureCategoryDeleteConfirmTitle => 'Удалить категорию?';

  @override
  String procedureCategoryDeleteConfirmMessage(String name) {
    return 'Категория «$name» будет удалена.';
  }

  @override
  String get procedureCategoryDeleteConfirm => 'Удалить';

  @override
  String procedureCategoryInUse(int count) {
    return 'Категория используется в процедурах: $count. Сначала перенесите или удалите их.';
  }

  @override
  String get procedureCategoryFormNewTitle => 'Новая категория';

  @override
  String get procedureCategoryFormEditTitle => 'Редактировать категорию';

  @override
  String procedureCategoryUsageCount(int count) {
    return 'Процедур: $count';
  }

  @override
  String scheduleDailySummary(String times) {
    return 'Ежедневно: $times';
  }

  @override
  String scheduleWeeklySummary(String days, String times) {
    return '$days: $times';
  }

  @override
  String scheduleIntervalDays(int count, String times) {
    return 'Каждые $count дн.: $times';
  }

  @override
  String scheduleIntervalWeeks(int count, String times) {
    return 'Каждые $count нед.: $times';
  }

  @override
  String scheduleIntervalMonths(int count, String times) {
    return 'Каждые $count мес.: $times';
  }

  @override
  String get scheduleFixedSuffix => ' · по календарю';

  @override
  String get scheduleCompletionSuffix => ' · от выполнения';

  @override
  String get feedingCreateProcedure => 'Создать процедуру';

  @override
  String procedureTimeSlotLabel(int index) {
    return 'Время $index';
  }

  @override
  String get petPassportTitle => 'Паспорт питомца';

  @override
  String get petDimensionsSection => 'Промеры и вес';

  @override
  String get petHeightLabel => 'Рост в холке, см';

  @override
  String get petChestLabel => 'Обхват груди, см';

  @override
  String get petNeckLabel => 'Обхват шеи, см';

  @override
  String get petBackLengthLabel => 'Длина спины, см';

  @override
  String get petMeasurementInvalid => 'Введите число от 1 до 300';

  @override
  String get petWeightHistorySection => 'История веса';

  @override
  String get petAddWeight => 'Добавить взвешивание';

  @override
  String get petWeightAdded => 'Взвешивание добавлено';

  @override
  String get petWeightAddFailed => 'Не удалось добавить взвешивание';

  @override
  String get petProceduresSection => 'Выполненные процедуры';

  @override
  String get petAddHealthRecord => 'Добавить процедуру';

  @override
  String get petNoHealthRecords => 'Процедур пока нет';

  @override
  String get petManagePetsTitle => 'Питомцы';

  @override
  String get petNoPetYet => 'Сначала добавьте питомца';

  @override
  String get procedureCategoryIconLabel => 'Иконка';

  @override
  String get procedureCategoryIconPaw => 'Лапа';

  @override
  String get procedureCategoryIconFootprints => 'Прогулка';

  @override
  String get procedureCategoryIconUtensils => 'Кормление';

  @override
  String get procedureCategoryIconScissors => 'Груминг';

  @override
  String get procedureCategoryIconPill => 'Лекарство';

  @override
  String get procedureCategoryIconSyringe => 'Прививка';

  @override
  String get procedureCategoryIconStethoscope => 'Ветеринар';

  @override
  String get procedureCategoryIconBath => 'Купание';

  @override
  String get procedureCategoryIconGamepad => 'Игра';

  @override
  String get procedureCategoryIconTraining => 'Дрессировка';

  @override
  String get procedureCategoryIconHeart => 'Здоровье';

  @override
  String get procedureCategoryIconBone => 'Лакомство';

  @override
  String get procedureCategoryIconDog => 'Собака';

  @override
  String get procedureCategoryIconShield => 'Защита';

  @override
  String get procedureCategoryIconClipboard => 'Осмотр';

  @override
  String get procedureCategoryIconDroplet => 'Мытьё';

  @override
  String get homePassportSubtitle => 'Профиль, промеры, вес и процедуры';

  @override
  String get splashSkip => 'Нажмите, чтобы пропустить';

  @override
  String get homeSwitchPetTooltip => 'Сменить питомца';

  @override
  String get homeSwitchPetTitle => 'Выберите питомца';

  @override
  String homePetMeta(Object age, Object weight) {
    return '$age · $weight';
  }

  @override
  String get petWeightUnknown => 'Вес не указан';

  @override
  String feedingGramsValue(Object grams) {
    return '$grams г';
  }

  @override
  String get feedingMealsPerDayLabel => 'Кормлений в день';

  @override
  String get feedingMealsPerDayInvalid => 'Введите целое число от 1 до 10';

  @override
  String feedingPortionLabel(Object index) {
    return 'Порция $index, г';
  }

  @override
  String get feedingPortionHint => 'Необязательно';

  @override
  String get feedingPortionInvalid => 'Введите число больше 0';

  @override
  String feedingTotalPortion(Object grams) {
    return 'Всего в день: $grams г';
  }

  @override
  String get feedingTotalPortionUnknown => 'Всего в день: —';

  @override
  String feedingGramsAllTime(Object grams) {
    return 'За всё время: $grams г';
  }

  @override
  String get feedingLoadMore => 'Показать ещё';

  @override
  String get feedingStatsAvgPerDay => 'В среднем в день';

  @override
  String get feedingStatsTrendLabel => 'Тенденция';

  @override
  String feedingStatsTrendUp(String percent) {
    return '↑ +$percent%';
  }

  @override
  String feedingStatsTrendDown(String percent) {
    return '↓ −$percent%';
  }

  @override
  String get feedingStatsTrendFlat => '→ 0%';

  @override
  String get feedingStatsNoData =>
      'За последние 3 месяца записей о кормлении нет';

  @override
  String get feedingHistoryOpen => 'Вся история';

  @override
  String get feedingHistoryTitle => 'История кормлений';

  @override
  String get feedingHistoryPeriodAll => 'Всё время';

  @override
  String get feedingHistoryPeriodWeek => '7 дней';

  @override
  String get feedingHistoryPeriodMonth => '30 дней';

  @override
  String get feedingHistoryPeriodQuarter => '3 месяца';

  @override
  String get feedingHistoryPeriodCustom => 'Период';

  @override
  String get feedingHistoryPeriodFrom => 'С';

  @override
  String get feedingHistoryPeriodTo => 'По';

  @override
  String get feedingHistoryDatePlaceholder => 'Выберите дату';

  @override
  String get feedingHistoryEmptyPeriod => 'За выбранный период кормлений нет';

  @override
  String get feedingHistoryEmptyMessage =>
      'Записи о кормлении появляются из дневника и завершённых процедур кормления.';

  @override
  String feedingGramsPeriod(String grams) {
    return 'За период: $grams г';
  }

  @override
  String get procedureShowOnHomeLabel => 'Показывать на главной';

  @override
  String get procedureDoneDurationLabel => 'Длительность прогулки, мин';

  @override
  String get procedureDoneDurationInvalid =>
      'Введите целое число минут (до 1440)';

  @override
  String get procedureDoneGramsLabel => 'Количество корма, г';

  @override
  String get procedureDoneGramsInvalid =>
      'Введите целое число грамм (до 10000)';

  @override
  String get procedureCategoryKindLabel => 'Тип категории';

  @override
  String get procedureCategoryKindWalk => 'Прогулка';

  @override
  String get procedureCategoryKindFeeding => 'Кормление';

  @override
  String get procedureCategoryKindOther => 'Другое';

  @override
  String get procedureCategorySystemProtected =>
      'Системную категорию нельзя удалить';

  @override
  String get analyticsAvgWalksPerDay => 'Прогулок в день';

  @override
  String get analyticsAvgWalkDuration => 'Средняя прогулка';

  @override
  String get analyticsAvgFoodPerDay => 'Корма в день';

  @override
  String get analyticsLatestWeight => 'Текущий вес';

  @override
  String get analyticsTargetWeight => 'Ожидаемый вес';

  @override
  String analyticsWeightStatusAbove(Object diff) {
    return 'Выше цели на $diff';
  }

  @override
  String analyticsWeightStatusBelow(Object diff) {
    return 'Ниже цели на $diff';
  }

  @override
  String get analyticsWeightStatusNormal => 'В пределах нормы';

  @override
  String get analyticsWeightStatusUnknown => 'Укажите целевой вес в профиле';

  @override
  String get analyticsWeightStatusAddWeight =>
      'Добавьте взвешивание или вес в профиле';

  @override
  String get analyticsWeightDynamics => 'Динамика веса';

  @override
  String get analyticsBestWeekday => 'Лучший день для прогулок';

  @override
  String get analyticsSkippedProcedures => 'Пропущено процедур';

  @override
  String get analyticsAvgFeedingsPerDay => 'Кормлений в день';

  @override
  String get analyticsNearestVaccination => 'Ближайшая прививка';

  @override
  String get analyticsNearestProcedure => 'Ближайшая процедура';

  @override
  String get analyticsDiaryRegularity => 'Регулярность дневника';

  @override
  String get analyticsNoDataValue => '—';

  @override
  String analyticsMinutesValue(Object minutes) {
    return '$minutes мин';
  }

  @override
  String analyticsPercentValue(Object value) {
    return '$value%';
  }

  @override
  String get analyticsWeightSection => 'Вес и цель';

  @override
  String get analyticsAdditionalSection => 'Полезные метрики';

  @override
  String get homeUpcomingProceduresEmpty => 'На ближайшие 3 дня процедур нет';

  @override
  String get diaryAmountLabel => 'Количество корма, г';

  @override
  String get diaryAmountHint => 'Необязательно';

  @override
  String get diaryAmountInvalid => 'Введите целое число грамм (до 10000)';

  @override
  String get feedingDeleteConfirmTitle => 'Удалить план кормления?';

  @override
  String get feedingDeleteConfirmMessage =>
      'Бренд, норма и порции плана будут удалены. Это действие нельзя отменить.';

  @override
  String get feedingDeleteConfirm => 'Удалить';

  @override
  String get analyticsNoPetTitle => 'Сначала добавьте питомца';

  @override
  String get analyticsNoPetMessage =>
      'Аналитика считается по активному питомцу. Добавьте питомца, чтобы увидеть статистику.';

  @override
  String get analyticsEmptyPeriodTitle => 'За этот период данных нет';

  @override
  String get analyticsEmptyPeriodMessage =>
      'Добавьте прогулку, кормление или взвешивание — метрики появятся сразу.';

  @override
  String get analyticsEmptyPeriodAction => 'Добавить запись';

  @override
  String get weightChartNeedTwo =>
      'Нужно минимум 2 взвешивания, чтобы построить график';

  @override
  String get procedureFormMainSection => 'Основное';

  @override
  String get procedureCategoryKindSystemHint =>
      'Системный тип категории изменить нельзя';

  @override
  String get diaryFiltersShow => 'Фильтры';

  @override
  String get diaryFiltersHide => 'Скрыть фильтры';

  @override
  String diaryFiltersCount(Object count) {
    return 'Фильтры ($count)';
  }

  @override
  String get diaryLoadMore => 'Показать ещё';

  @override
  String get settingsSilentRemindersLabel => 'Беззвучные напоминания';

  @override
  String get settingsSilentRemindersHint => 'Только уведомления, без звука.';

  @override
  String get healthProceduresHistory => 'История процедур здоровья';

  @override
  String get procedureMedicineLabel => 'Лекарство';

  @override
  String get procedureMedicineNone => 'Без лекарства';

  @override
  String get procedureMedicineAdd => 'Добавить новое';

  @override
  String get procedureMedicineInvalid => 'Выберите лекарство из справочника';

  @override
  String get procedureCompletedOnCreateLabel => 'Уже выполнена';

  @override
  String get diaryFilterHealthProcedures => 'Процедуры здоровья';

  @override
  String get analyticsDynamicsSection => 'Динамика';

  @override
  String get analyticsWalkChartTitle => 'Время прогулок';

  @override
  String get analyticsWalkChartNeedTwo =>
      'Нужно минимум 2 дня с прогулками, чтобы построить график';

  @override
  String get analyticsFoodChartTitle => 'Кормление';

  @override
  String get analyticsFoodChartNeedTwo =>
      'Нужно минимум 2 дня с кормлением, чтобы построить график';

  @override
  String get procedureScheduleOnce => 'Один раз';

  @override
  String get procedureOnceDateLabel => 'Дата';

  @override
  String analyticsTrendSummary(
    String title,
    String granularity,
    int count,
    String last,
  ) {
    return 'График «$title» ($granularity): $count точек, последнее $last';
  }

  @override
  String scheduleOnceSummary(String times) {
    return 'Один раз · $times';
  }

  @override
  String get healthRecordsSection => 'Прививки и обработки';

  @override
  String get healthRecordsEmpty => 'Записей о прививках и обработках пока нет';

  @override
  String get healthKindEmpty => 'Записей нет';

  @override
  String get procedureHealthKindLabel => 'Подкатегория';

  @override
  String get procedureHealthKindNone => 'Не указано';
}
