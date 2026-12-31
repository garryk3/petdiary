import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ru')];

  /// appTitle
  ///
  /// In ru, this message translates to:
  /// **'Дневник питомца'**
  String get appTitle;

  /// navHome
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get navHome;

  /// navDiary
  ///
  /// In ru, this message translates to:
  /// **'Дневник'**
  String get navDiary;

  /// navPets
  ///
  /// In ru, this message translates to:
  /// **'Питомцы'**
  String get navPets;

  /// navReminders
  ///
  /// In ru, this message translates to:
  /// **'Напоминания'**
  String get navReminders;

  /// navAnalytics
  ///
  /// In ru, this message translates to:
  /// **'Аналитика'**
  String get navAnalytics;

  /// navMore
  ///
  /// In ru, this message translates to:
  /// **'Ещё'**
  String get navMore;

  /// commonBack
  ///
  /// In ru, this message translates to:
  /// **'Назад'**
  String get commonBack;

  /// commonCancel
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get commonCancel;

  /// commonDone
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get commonDone;

  /// commonDismiss
  ///
  /// In ru, this message translates to:
  /// **'Скрыть'**
  String get commonDismiss;

  /// colorDefault
  ///
  /// In ru, this message translates to:
  /// **'По умолчанию'**
  String get colorDefault;

  /// periodDialogTitle
  ///
  /// In ru, this message translates to:
  /// **'Период'**
  String get periodDialogTitle;

  /// periodMonth
  ///
  /// In ru, this message translates to:
  /// **'Месяц'**
  String get periodMonth;

  /// periodYear
  ///
  /// In ru, this message translates to:
  /// **'Год'**
  String get periodYear;

  /// periodAll
  ///
  /// In ru, this message translates to:
  /// **'Всё время'**
  String get periodAll;

  /// commonLoading
  ///
  /// In ru, this message translates to:
  /// **'Загрузка…'**
  String get commonLoading;

  /// errorStateTitle
  ///
  /// In ru, this message translates to:
  /// **'Не удалось загрузить'**
  String get errorStateTitle;

  /// errorStateMessage
  ///
  /// In ru, this message translates to:
  /// **'Не удалось загрузить данные. Попробуйте позже.'**
  String get errorStateMessage;

  /// retry
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get retry;

  /// errorLabel
  ///
  /// In ru, this message translates to:
  /// **'Ошибка'**
  String get errorLabel;

  /// save
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// delete
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get delete;

  /// edit
  ///
  /// In ru, this message translates to:
  /// **'Изменить'**
  String get edit;

  /// add
  ///
  /// In ru, this message translates to:
  /// **'Добавить'**
  String get add;

  /// close
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get close;

  /// homeGreeting
  ///
  /// In ru, this message translates to:
  /// **'Привет, {name}!'**
  String homeGreeting(String name);

  /// homeGreetingNoPet
  ///
  /// In ru, this message translates to:
  /// **'Привет!'**
  String get homeGreetingNoPet;

  /// homeSubtitle
  ///
  /// In ru, this message translates to:
  /// **'Как прошёл день питомца?'**
  String get homeSubtitle;

  /// homeTodaySummary
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get homeTodaySummary;

  /// homeEntriesToday
  ///
  /// In ru, this message translates to:
  /// **'Записей за сегодня'**
  String get homeEntriesToday;

  /// homeWalksToday
  ///
  /// In ru, this message translates to:
  /// **'Прогулок сегодня'**
  String get homeWalksToday;

  /// homeRemindersActive
  ///
  /// In ru, this message translates to:
  /// **'Активных напоминаний'**
  String get homeRemindersActive;

  /// homePetsCount
  ///
  /// In ru, this message translates to:
  /// **'Питомцев'**
  String get homePetsCount;

  /// homeQuickAdd
  ///
  /// In ru, this message translates to:
  /// **'Добавить запись'**
  String get homeQuickAdd;

  /// homeAddPet
  ///
  /// In ru, this message translates to:
  /// **'Добавить питомца'**
  String get homeAddPet;

  /// homeRecentEntries
  ///
  /// In ru, this message translates to:
  /// **'Последние записи'**
  String get homeRecentEntries;

  /// homeUpcomingReminders
  ///
  /// In ru, this message translates to:
  /// **'Напоминания'**
  String get homeUpcomingReminders;

  /// homeEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Дневник пока пуст'**
  String get homeEmptyTitle;

  /// homeEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Добавьте питомца и первую запись об уходе.'**
  String get homeEmptyMessage;

  /// homeEmptyAction
  ///
  /// In ru, this message translates to:
  /// **'Добавить питомца'**
  String get homeEmptyAction;

  /// homeNoEntries
  ///
  /// In ru, this message translates to:
  /// **'Записей пока нет'**
  String get homeNoEntries;

  /// homeNoReminders
  ///
  /// In ru, this message translates to:
  /// **'Напоминаний пока нет'**
  String get homeNoReminders;

  /// homeSeeAll
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get homeSeeAll;

  /// diaryTitle
  ///
  /// In ru, this message translates to:
  /// **'Дневник'**
  String get diaryTitle;

  /// diaryEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Пока нет записей'**
  String get diaryEmptyTitle;

  /// diaryEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Запишите прогулку, кормление или визит к врачу.'**
  String get diaryEmptyMessage;

  /// diaryAdd
  ///
  /// In ru, this message translates to:
  /// **'Новая запись'**
  String get diaryAdd;

  /// diaryNewTitle
  ///
  /// In ru, this message translates to:
  /// **'Новая запись'**
  String get diaryNewTitle;

  /// diaryEditTitle
  ///
  /// In ru, this message translates to:
  /// **'Редактировать запись'**
  String get diaryEditTitle;

  /// diaryFilterAll
  ///
  /// In ru, this message translates to:
  /// **'Все питомцы'**
  String get diaryFilterAll;

  /// diaryFilterPet
  ///
  /// In ru, this message translates to:
  /// **'Питомец'**
  String get diaryFilterPet;

  /// diarySearchLabel
  ///
  /// In ru, this message translates to:
  /// **'Поиск'**
  String get diarySearchLabel;

  /// diarySearchHint
  ///
  /// In ru, this message translates to:
  /// **'Заголовок или заметка'**
  String get diarySearchHint;

  /// diarySearchClear
  ///
  /// In ru, this message translates to:
  /// **'Очистить поиск'**
  String get diarySearchClear;

  /// diaryKindFilterLabel
  ///
  /// In ru, this message translates to:
  /// **'Вид записи'**
  String get diaryKindFilterLabel;

  /// diaryKindFilterAll
  ///
  /// In ru, this message translates to:
  /// **'Все виды'**
  String get diaryKindFilterAll;

  /// periodDateFrom
  ///
  /// In ru, this message translates to:
  /// **'С'**
  String get periodDateFrom;

  /// periodDateTo
  ///
  /// In ru, this message translates to:
  /// **'По'**
  String get periodDateTo;

  /// diaryFiltersReset
  ///
  /// In ru, this message translates to:
  /// **'Сбросить'**
  String get diaryFiltersReset;

  /// diaryNothingFoundTitle
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get diaryNothingFoundTitle;

  /// diaryNothingFoundMessage
  ///
  /// In ru, this message translates to:
  /// **'Измените фильтры или сбросьте их.'**
  String get diaryNothingFoundMessage;

  /// diaryFiltersResetAction
  ///
  /// In ru, this message translates to:
  /// **'Сбросить фильтры'**
  String get diaryFiltersResetAction;

  /// diaryKindLabel
  ///
  /// In ru, this message translates to:
  /// **'Тип записи'**
  String get diaryKindLabel;

  /// diaryTitleLabel
  ///
  /// In ru, this message translates to:
  /// **'Заголовок'**
  String get diaryTitleLabel;

  /// diaryTitleHint
  ///
  /// In ru, this message translates to:
  /// **'Например, утренняя прогулка'**
  String get diaryTitleHint;

  /// diaryNotesLabel
  ///
  /// In ru, this message translates to:
  /// **'Заметки'**
  String get diaryNotesLabel;

  /// diaryNotesHint
  ///
  /// In ru, this message translates to:
  /// **'Что важно запомнить?'**
  String get diaryNotesHint;

  /// diaryDurationLabel
  ///
  /// In ru, this message translates to:
  /// **'Длительность, мин'**
  String get diaryDurationLabel;

  /// diaryDurationHint
  ///
  /// In ru, this message translates to:
  /// **'Необязательно'**
  String get diaryDurationHint;

  /// diaryDateTimeLabel
  ///
  /// In ru, this message translates to:
  /// **'Когда'**
  String get diaryDateTimeLabel;

  /// diaryPetLabel
  ///
  /// In ru, this message translates to:
  /// **'Питомец'**
  String get diaryPetLabel;

  /// diaryMedicineLabel
  ///
  /// In ru, this message translates to:
  /// **'Лекарство'**
  String get diaryMedicineLabel;

  /// diaryMedicineNone
  ///
  /// In ru, this message translates to:
  /// **'Без лекарства'**
  String get diaryMedicineNone;

  /// diaryMedicineEmptyHint
  ///
  /// In ru, this message translates to:
  /// **'Справочник лекарств пуст.'**
  String get diaryMedicineEmptyHint;

  /// diaryMedicineAdd
  ///
  /// In ru, this message translates to:
  /// **'Добавить лекарство'**
  String get diaryMedicineAdd;

  /// medicinesTitle
  ///
  /// In ru, this message translates to:
  /// **'Лекарства'**
  String get medicinesTitle;

  /// medicinesAdd
  ///
  /// In ru, this message translates to:
  /// **'Новое лекарство'**
  String get medicinesAdd;

  /// medicinesEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Лекарств нет'**
  String get medicinesEmptyTitle;

  /// medicinesEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Добавьте лекарства, чтобы выбирать их в записях дневника.'**
  String get medicinesEmptyMessage;

  /// medicinesSettingsSubtitle
  ///
  /// In ru, this message translates to:
  /// **'Название и описание'**
  String get medicinesSettingsSubtitle;

  /// medicineFormNewTitle
  ///
  /// In ru, this message translates to:
  /// **'Новое лекарство'**
  String get medicineFormNewTitle;

  /// medicineFormEditTitle
  ///
  /// In ru, this message translates to:
  /// **'Лекарство'**
  String get medicineFormEditTitle;

  /// medicineNameLabel
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get medicineNameLabel;

  /// medicineNameHint
  ///
  /// In ru, this message translates to:
  /// **'Например, Антигельминтик'**
  String get medicineNameHint;

  /// medicineNameRequired
  ///
  /// In ru, this message translates to:
  /// **'Укажите название'**
  String get medicineNameRequired;

  /// medicineDescriptionLabel
  ///
  /// In ru, this message translates to:
  /// **'Описание'**
  String get medicineDescriptionLabel;

  /// medicineDescriptionHint
  ///
  /// In ru, this message translates to:
  /// **'Дозировка, как принимать, заметки'**
  String get medicineDescriptionHint;

  /// medicineSaved
  ///
  /// In ru, this message translates to:
  /// **'Лекарство сохранено'**
  String get medicineSaved;

  /// medicineDeleted
  ///
  /// In ru, this message translates to:
  /// **'Лекарство удалено'**
  String get medicineDeleted;

  /// medicineSaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить лекарство'**
  String get medicineSaveFailed;

  /// medicineDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить лекарство?'**
  String get medicineDeleteConfirmTitle;

  /// medicineDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Удалить «{name}» из справочника?'**
  String medicineDeleteConfirmMessage(String name);

  /// medicineDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get medicineDeleteConfirm;

  /// medicineInUseTitle
  ///
  /// In ru, this message translates to:
  /// **'Нельзя удалить'**
  String get medicineInUseTitle;

  /// medicineInUse
  ///
  /// In ru, this message translates to:
  /// **'Лекарство используется в записях дневника ({count}) и не может быть удалено.'**
  String medicineInUse(int count);

  /// diarySaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить запись'**
  String get diarySaveFailed;

  /// diaryDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить запись?'**
  String get diaryDeleteConfirmTitle;

  /// diaryDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Запись «{title}» будет удалена без возможности восстановления.'**
  String diaryDeleteConfirmMessage(String title);

  /// diaryDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get diaryDeleteConfirm;

  /// diaryDeleted
  ///
  /// In ru, this message translates to:
  /// **'Запись удалена'**
  String get diaryDeleted;

  /// diarySaved
  ///
  /// In ru, this message translates to:
  /// **'Запись сохранена'**
  String get diarySaved;

  /// diaryDuration
  ///
  /// In ru, this message translates to:
  /// **'{minutes} мин'**
  String diaryDuration(int minutes);

  /// Ошибка длительности записи.
  ///
  /// In ru, this message translates to:
  /// **'Введите целое число минут (до 1440)'**
  String get diaryDurationInvalid;

  /// diaryNeedPet
  ///
  /// In ru, this message translates to:
  /// **'Сначала добавьте питомца'**
  String get diaryNeedPet;

  /// diaryPetMissing
  ///
  /// In ru, this message translates to:
  /// **'Питомец не найден'**
  String get diaryPetMissing;

  /// entryKindWalk
  ///
  /// In ru, this message translates to:
  /// **'Прогулка'**
  String get entryKindWalk;

  /// entryKindFeeding
  ///
  /// In ru, this message translates to:
  /// **'Кормление'**
  String get entryKindFeeding;

  /// entryKindMedication
  ///
  /// In ru, this message translates to:
  /// **'Лекарство'**
  String get entryKindMedication;

  /// entryKindVet
  ///
  /// In ru, this message translates to:
  /// **'Ветклиника'**
  String get entryKindVet;

  /// entryKindGrooming
  ///
  /// In ru, this message translates to:
  /// **'Груминг'**
  String get entryKindGrooming;

  /// entryKindPlay
  ///
  /// In ru, this message translates to:
  /// **'Игра'**
  String get entryKindPlay;

  /// entryKindTraining
  ///
  /// In ru, this message translates to:
  /// **'Дрессировка'**
  String get entryKindTraining;

  /// entryKindNote
  ///
  /// In ru, this message translates to:
  /// **'Заметка'**
  String get entryKindNote;

  /// petsTitle
  ///
  /// In ru, this message translates to:
  /// **'Питомцы'**
  String get petsTitle;

  /// petsEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Нет питомцев'**
  String get petsEmptyTitle;

  /// petsEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Добавьте профиль собаки, чтобы вести дневник ухода.'**
  String get petsEmptyMessage;

  /// petsAdd
  ///
  /// In ru, this message translates to:
  /// **'Добавить питомца'**
  String get petsAdd;

  /// petNewTitle
  ///
  /// In ru, this message translates to:
  /// **'Новый питомец'**
  String get petNewTitle;

  /// petEditTitle
  ///
  /// In ru, this message translates to:
  /// **'Профиль питомца'**
  String get petEditTitle;

  /// petNameLabel
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get petNameLabel;

  /// petNameHint
  ///
  /// In ru, this message translates to:
  /// **'Например, Рекс'**
  String get petNameHint;

  /// petBreedLabel
  ///
  /// In ru, this message translates to:
  /// **'Порода'**
  String get petBreedLabel;

  /// petBreedHint
  ///
  /// In ru, this message translates to:
  /// **'Необязательно'**
  String get petBreedHint;

  /// petBirthDateLabel
  ///
  /// In ru, this message translates to:
  /// **'Дата рождения'**
  String get petBirthDateLabel;

  /// petBirthDateNotSet
  ///
  /// In ru, this message translates to:
  /// **'Не указана'**
  String get petBirthDateNotSet;

  /// petWeightLabel
  ///
  /// In ru, this message translates to:
  /// **'Вес, кг'**
  String get petWeightLabel;

  /// petWeightHint
  ///
  /// In ru, this message translates to:
  /// **'Необязательно'**
  String get petWeightHint;

  /// petNotesLabel
  ///
  /// In ru, this message translates to:
  /// **'Заметки'**
  String get petNotesLabel;

  /// petNotesHint
  ///
  /// In ru, this message translates to:
  /// **'Характер, особенности, аллергии'**
  String get petNotesHint;

  /// petEmojiLabel
  ///
  /// In ru, this message translates to:
  /// **'Эмодзи'**
  String get petEmojiLabel;

  /// petEmojiHint
  ///
  /// In ru, this message translates to:
  /// **'🐶'**
  String get petEmojiHint;

  /// petNameRequired
  ///
  /// In ru, this message translates to:
  /// **'Укажите имя питомца'**
  String get petNameRequired;

  /// petWeightInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите вес числом'**
  String get petWeightInvalid;

  /// petSaved
  ///
  /// In ru, this message translates to:
  /// **'Профиль сохранён'**
  String get petSaved;

  /// petSaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить профиль'**
  String get petSaveFailed;

  /// petDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить питомца?'**
  String get petDeleteConfirmTitle;

  /// petDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Все записи и напоминания питомца «{name}» будут удалены.'**
  String petDeleteConfirmMessage(String name);

  /// petDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get petDeleteConfirm;

  /// petDeleted
  ///
  /// In ru, this message translates to:
  /// **'Питомец удалён'**
  String get petDeleted;

  /// petAgeYears
  ///
  /// In ru, this message translates to:
  /// **'{years} г.'**
  String petAgeYears(int years);

  /// petAgeMonths
  ///
  /// In ru, this message translates to:
  /// **'{months} мес.'**
  String petAgeMonths(int months);

  /// petAgeUnknown
  ///
  /// In ru, this message translates to:
  /// **'Возраст не указан'**
  String get petAgeUnknown;

  /// petWeightValue
  ///
  /// In ru, this message translates to:
  /// **'{weight} кг'**
  String petWeightValue(String weight);

  /// petBirthdayToday
  ///
  /// In ru, this message translates to:
  /// **'Сегодня день рождения!'**
  String get petBirthdayToday;

  /// remindersTitle
  ///
  /// In ru, this message translates to:
  /// **'Напоминания'**
  String get remindersTitle;

  /// remindersEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Нет напоминаний'**
  String get remindersEmptyTitle;

  /// remindersEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Создайте напоминание о прогулке, кормлении или лекарстве.'**
  String get remindersEmptyMessage;

  /// remindersAdd
  ///
  /// In ru, this message translates to:
  /// **'Новое напоминание'**
  String get remindersAdd;

  /// reminderNewTitle
  ///
  /// In ru, this message translates to:
  /// **'Новое напоминание'**
  String get reminderNewTitle;

  /// reminderEditTitle
  ///
  /// In ru, this message translates to:
  /// **'Редактировать напоминание'**
  String get reminderEditTitle;

  /// reminderTitleLabel
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get reminderTitleLabel;

  /// reminderTitleHint
  ///
  /// In ru, this message translates to:
  /// **'Например, вечерняя прогулка'**
  String get reminderTitleHint;

  /// reminderTitleRequired
  ///
  /// In ru, this message translates to:
  /// **'Укажите название'**
  String get reminderTitleRequired;

  /// reminderKindLabel
  ///
  /// In ru, this message translates to:
  /// **'Тип'**
  String get reminderKindLabel;

  /// reminderPetLabel
  ///
  /// In ru, this message translates to:
  /// **'Питомец'**
  String get reminderPetLabel;

  /// reminderNoPet
  ///
  /// In ru, this message translates to:
  /// **'Без питомца'**
  String get reminderNoPet;

  /// reminderTimeLabel
  ///
  /// In ru, this message translates to:
  /// **'Время'**
  String get reminderTimeLabel;

  /// reminderTimeHint
  ///
  /// In ru, this message translates to:
  /// **'ЧЧ:ММ'**
  String get reminderTimeHint;

  /// reminderTimeInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите время в формате ЧЧ:ММ'**
  String get reminderTimeInvalid;

  /// reminderDaysLabel
  ///
  /// In ru, this message translates to:
  /// **'Дни недели'**
  String get reminderDaysLabel;

  /// reminderDaysRequired
  ///
  /// In ru, this message translates to:
  /// **'Выберите хотя бы один день'**
  String get reminderDaysRequired;

  /// reminderSaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить напоминание'**
  String get reminderSaveFailed;

  /// reminderSaved
  ///
  /// In ru, this message translates to:
  /// **'Напоминание сохранено'**
  String get reminderSaved;

  /// reminderDeleted
  ///
  /// In ru, this message translates to:
  /// **'Напоминание удалено'**
  String get reminderDeleted;

  /// reminderDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить напоминание?'**
  String get reminderDeleteConfirmTitle;

  /// reminderDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Напоминание «{title}» будет удалено.'**
  String reminderDeleteConfirmMessage(String title);

  /// reminderDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get reminderDeleteConfirm;

  /// reminderNotificationBody
  ///
  /// In ru, this message translates to:
  /// **'Пора позаботиться о питомце'**
  String get reminderNotificationBody;

  /// reminderEnabled
  ///
  /// In ru, this message translates to:
  /// **'Включено'**
  String get reminderEnabled;

  /// reminderEveryDay
  ///
  /// In ru, this message translates to:
  /// **'Каждый день'**
  String get reminderEveryDay;

  /// reminderWeekdays
  ///
  /// In ru, this message translates to:
  /// **'По будням'**
  String get reminderWeekdays;

  /// reminderWeekends
  ///
  /// In ru, this message translates to:
  /// **'По выходным'**
  String get reminderWeekends;

  /// reminderToggleFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось изменить напоминание'**
  String get reminderToggleFailed;

  /// reminderKindOther
  ///
  /// In ru, this message translates to:
  /// **'Другое'**
  String get reminderKindOther;

  /// weekdayMonShort
  ///
  /// In ru, this message translates to:
  /// **'Пн'**
  String get weekdayMonShort;

  /// weekdayTueShort
  ///
  /// In ru, this message translates to:
  /// **'Вт'**
  String get weekdayTueShort;

  /// weekdayWedShort
  ///
  /// In ru, this message translates to:
  /// **'Ср'**
  String get weekdayWedShort;

  /// weekdayThuShort
  ///
  /// In ru, this message translates to:
  /// **'Чт'**
  String get weekdayThuShort;

  /// weekdayFriShort
  ///
  /// In ru, this message translates to:
  /// **'Пт'**
  String get weekdayFriShort;

  /// weekdaySatShort
  ///
  /// In ru, this message translates to:
  /// **'Сб'**
  String get weekdaySatShort;

  /// weekdaySunShort
  ///
  /// In ru, this message translates to:
  /// **'Вс'**
  String get weekdaySunShort;

  /// analyticsTitle
  ///
  /// In ru, this message translates to:
  /// **'Аналитика'**
  String get analyticsTitle;

  /// analyticsPeriodWeek
  ///
  /// In ru, this message translates to:
  /// **'7 дней'**
  String get analyticsPeriodWeek;

  /// analyticsPeriodMonth
  ///
  /// In ru, this message translates to:
  /// **'30 дней'**
  String get analyticsPeriodMonth;

  /// analyticsPeriodAll
  ///
  /// In ru, this message translates to:
  /// **'Всё время'**
  String get analyticsPeriodAll;

  /// analyticsTotalEntries
  ///
  /// In ru, this message translates to:
  /// **'Всего записей'**
  String get analyticsTotalEntries;

  /// analyticsWalks
  ///
  /// In ru, this message translates to:
  /// **'Прогулок'**
  String get analyticsWalks;

  /// analyticsFeedings
  ///
  /// In ru, this message translates to:
  /// **'Кормлений'**
  String get analyticsFeedings;

  /// analyticsMedications
  ///
  /// In ru, this message translates to:
  /// **'Лекарств'**
  String get analyticsMedications;

  /// analyticsByKind
  ///
  /// In ru, this message translates to:
  /// **'По типам'**
  String get analyticsByKind;

  /// analyticsByPet
  ///
  /// In ru, this message translates to:
  /// **'По питомцам'**
  String get analyticsByPet;

  /// analyticsEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Нет данных'**
  String get analyticsEmptyTitle;

  /// analyticsEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Добавьте записи в дневник, чтобы увидеть статистику.'**
  String get analyticsEmptyMessage;

  /// analyticsCount
  ///
  /// In ru, this message translates to:
  /// **'{count}'**
  String analyticsCount(int count);

  /// notificationsTitle
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get notificationsTitle;

  /// notificationsTooltip
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get notificationsTooltip;

  /// notificationsTooltipUnread
  ///
  /// In ru, this message translates to:
  /// **'Уведомления: {count} непрочитанных'**
  String notificationsTooltipUnread(int count);

  /// notificationsEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Нет уведомлений'**
  String get notificationsEmptyTitle;

  /// notificationsEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Здесь появятся события дневника и обновлений.'**
  String get notificationsEmptyMessage;

  /// notificationsMarkAllRead
  ///
  /// In ru, this message translates to:
  /// **'Прочитать все'**
  String get notificationsMarkAllRead;

  /// notificationsPetAdded
  ///
  /// In ru, this message translates to:
  /// **'Добавлен питомец: {name}'**
  String notificationsPetAdded(String name);

  /// notificationsEntryAdded
  ///
  /// In ru, this message translates to:
  /// **'Новая запись: {title}'**
  String notificationsEntryAdded(String title);

  /// notificationsReminderCreated
  ///
  /// In ru, this message translates to:
  /// **'Создано напоминание: {title}'**
  String notificationsReminderCreated(String title);

  /// notificationsBackupSaved
  ///
  /// In ru, this message translates to:
  /// **'Резервная копия сохранена'**
  String get notificationsBackupSaved;

  /// notificationsBackupImported
  ///
  /// In ru, this message translates to:
  /// **'Данные восстановлены из резервной копии'**
  String get notificationsBackupImported;

  /// notificationsUpdateAvailable
  ///
  /// In ru, this message translates to:
  /// **'Доступно обновление {tag}'**
  String notificationsUpdateAvailable(String tag);

  /// moreTitle
  ///
  /// In ru, this message translates to:
  /// **'Ещё'**
  String get moreTitle;

  /// moreAppSection
  ///
  /// In ru, this message translates to:
  /// **'Приложение'**
  String get moreAppSection;

  /// moreSettings
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get moreSettings;

  /// moreAbout
  ///
  /// In ru, this message translates to:
  /// **'О приложении'**
  String get moreAbout;

  /// aboutTitle
  ///
  /// In ru, this message translates to:
  /// **'О приложении'**
  String get aboutTitle;

  /// aboutDescription
  ///
  /// In ru, this message translates to:
  /// **'Дневник питомца помогает вести профиль собаки, ветпаспорт, вес и кормление, записывать прогулки и визиты к врачу, а также вовремя напоминать о важных делах.'**
  String get aboutDescription;

  /// aboutFeaturesTitle
  ///
  /// In ru, this message translates to:
  /// **'Что внутри'**
  String get aboutFeaturesTitle;

  /// aboutFeatures
  ///
  /// In ru, this message translates to:
  /// **'Профили питомцев с ветданными и фото, дневник ухода, ветпаспорт с напоминаниями, график веса, план кормления, документы, статистика, здоровье и лекарства, резервные копии и проверка обновлений.'**
  String get aboutFeatures;

  /// aboutDisclaimerTitle
  ///
  /// In ru, this message translates to:
  /// **'Важно'**
  String get aboutDisclaimerTitle;

  /// aboutDisclaimer
  ///
  /// In ru, this message translates to:
  /// **'Приложение не заменяет ветеринарного врача. Данные хранятся локально на устройстве; делайте резервные копии.'**
  String get aboutDisclaimer;

  /// settingsTitle
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get settingsTitle;

  /// settingsDisplaySection
  ///
  /// In ru, this message translates to:
  /// **'Отображение'**
  String get settingsDisplaySection;

  /// settingsHealthSection
  ///
  /// In ru, this message translates to:
  /// **'Здоровье'**
  String get settingsHealthSection;

  /// healthPageTitle
  ///
  /// In ru, this message translates to:
  /// **'Здоровье'**
  String get healthPageTitle;

  /// healthNoPetTitle
  ///
  /// In ru, this message translates to:
  /// **'Нет активного питомца'**
  String get healthNoPetTitle;

  /// healthNoPetMessage
  ///
  /// In ru, this message translates to:
  /// **'Добавьте питомца, чтобы вести раздел здоровья.'**
  String get healthNoPetMessage;

  /// healthUpcomingSection
  ///
  /// In ru, this message translates to:
  /// **'Ближайшие процедуры здоровья'**
  String get healthUpcomingSection;

  /// healthUpcomingEmpty
  ///
  /// In ru, this message translates to:
  /// **'На ближайшее время процедур здоровья нет'**
  String get healthUpcomingEmpty;

  /// healthMedicinesSection
  ///
  /// In ru, this message translates to:
  /// **'Лекарства'**
  String get healthMedicinesSection;

  /// healthAddMedicine
  ///
  /// In ru, this message translates to:
  /// **'Добавить лекарство'**
  String get healthAddMedicine;

  /// healthMedicationsEmpty
  ///
  /// In ru, this message translates to:
  /// **'Записей о приёме лекарств пока нет'**
  String get healthMedicationsEmpty;

  /// healthMedicationHistoryOpen
  ///
  /// In ru, this message translates to:
  /// **'Вся история'**
  String get healthMedicationHistoryOpen;

  /// healthPassportSection
  ///
  /// In ru, this message translates to:
  /// **'Прививки и ветпаспорт'**
  String get healthPassportSection;

  /// healthPassportEmpty
  ///
  /// In ru, this message translates to:
  /// **'Записей ветпаспорта пока нет'**
  String get healthPassportEmpty;

  /// healthPassportAdd
  ///
  /// In ru, this message translates to:
  /// **'Добавить запись'**
  String get healthPassportAdd;

  /// healthAllergiesSection
  ///
  /// In ru, this message translates to:
  /// **'Аллергии и хронические болезни'**
  String get healthAllergiesSection;

  /// healthAllergiesEmpty
  ///
  /// In ru, this message translates to:
  /// **'Не указано'**
  String get healthAllergiesEmpty;

  /// healthOpenPassport
  ///
  /// In ru, this message translates to:
  /// **'Открыть паспорт питомца'**
  String get healthOpenPassport;

  /// healthSymptomsSection
  ///
  /// In ru, this message translates to:
  /// **'Симптомы и визиты к врачу'**
  String get healthSymptomsSection;

  /// healthSymptomsEmpty
  ///
  /// In ru, this message translates to:
  /// **'Записей о симптомах и визитах нет'**
  String get healthSymptomsEmpty;

  /// medicationHistoryTitle
  ///
  /// In ru, this message translates to:
  /// **'История лекарств'**
  String get medicationHistoryTitle;

  /// medicationHistoryAll
  ///
  /// In ru, this message translates to:
  /// **'Всё время'**
  String get medicationHistoryAll;

  /// medicationHistoryPeriod
  ///
  /// In ru, this message translates to:
  /// **'Период'**
  String get medicationHistoryPeriod;

  /// medicationHistoryFrom
  ///
  /// In ru, this message translates to:
  /// **'С'**
  String get medicationHistoryFrom;

  /// medicationHistoryTo
  ///
  /// In ru, this message translates to:
  /// **'По'**
  String get medicationHistoryTo;

  /// medicationHistoryDatePlaceholder
  ///
  /// In ru, this message translates to:
  /// **'Выберите дату'**
  String get medicationHistoryDatePlaceholder;

  /// medicationHistoryEmpty
  ///
  /// In ru, this message translates to:
  /// **'Записей о приёме лекарств пока нет'**
  String get medicationHistoryEmpty;

  /// medicationHistoryEmptyPeriod
  ///
  /// In ru, this message translates to:
  /// **'За выбранный период записей нет'**
  String get medicationHistoryEmptyPeriod;

  /// medicationHistoryEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Записи о приёме лекарств появляются из дневника (вид «Лекарство»).'**
  String get medicationHistoryEmptyMessage;

  /// medicationHistoryLoadMore
  ///
  /// In ru, this message translates to:
  /// **'Показать ещё'**
  String get medicationHistoryLoadMore;

  /// settingsThemeLabel
  ///
  /// In ru, this message translates to:
  /// **'Тема'**
  String get settingsThemeLabel;

  /// settingsThemeSystem
  ///
  /// In ru, this message translates to:
  /// **'Как в системе'**
  String get settingsThemeSystem;

  /// settingsThemeLight
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get settingsThemeLight;

  /// settingsThemeDark
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get settingsThemeDark;

  /// settingsSkipSplashLabel
  ///
  /// In ru, this message translates to:
  /// **'Пропускать видеозаставку'**
  String get settingsSkipSplashLabel;

  /// settingsNotificationsSection
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get settingsNotificationsSection;

  /// settingsNotificationsEnabled
  ///
  /// In ru, this message translates to:
  /// **'Уведомления включены'**
  String get settingsNotificationsEnabled;

  /// settingsNotificationsDisabled
  ///
  /// In ru, this message translates to:
  /// **'Уведомления отключены'**
  String get settingsNotificationsDisabled;

  /// settingsNotificationsUnknown
  ///
  /// In ru, this message translates to:
  /// **'Статус уведомлений неизвестен'**
  String get settingsNotificationsUnknown;

  /// settingsNotificationsExactEnabled
  ///
  /// In ru, this message translates to:
  /// **'Точные будильники включены'**
  String get settingsNotificationsExactEnabled;

  /// settingsNotificationsExactDisabled
  ///
  /// In ru, this message translates to:
  /// **'Точные будильники отключены'**
  String get settingsNotificationsExactDisabled;

  /// settingsNotificationsRequest
  ///
  /// In ru, this message translates to:
  /// **'Разрешить уведомления'**
  String get settingsNotificationsRequest;

  /// settingsNotificationsExactRequest
  ///
  /// In ru, this message translates to:
  /// **'Настроить точные будильники'**
  String get settingsNotificationsExactRequest;

  /// settingsNotificationsExactHint
  ///
  /// In ru, this message translates to:
  /// **'Без точных будильников Android может откладывать напоминания. На Xiaomi, Huawei и Samsung дополнительно отключите оптимизацию батареи.'**
  String get settingsNotificationsExactHint;

  /// settingsNotificationsBatteryEnabled
  ///
  /// In ru, this message translates to:
  /// **'Оптимизация батареи включена'**
  String get settingsNotificationsBatteryEnabled;

  /// settingsNotificationsBatteryExempt
  ///
  /// In ru, this message translates to:
  /// **'Оптимизация батареи отключена для приложения'**
  String get settingsNotificationsBatteryExempt;

  /// settingsNotificationsBatteryRequest
  ///
  /// In ru, this message translates to:
  /// **'Отключить оптимизацию'**
  String get settingsNotificationsBatteryRequest;

  /// settingsNotificationsBatteryHint
  ///
  /// In ru, this message translates to:
  /// **'Нужно не всем: некоторые прошивки откладывают фоновые напоминания, пока включена оптимизация батареи.'**
  String get settingsNotificationsBatteryHint;

  /// settingsNotificationsErrorCheck
  ///
  /// In ru, this message translates to:
  /// **'Не удалось проверить разрешения'**
  String get settingsNotificationsErrorCheck;

  /// settingsNotificationsErrorRequest
  ///
  /// In ru, this message translates to:
  /// **'Не удалось запросить разрешение'**
  String get settingsNotificationsErrorRequest;

  /// settingsNotificationsErrorBatteryRequest
  ///
  /// In ru, this message translates to:
  /// **'Не удалось запросить исключение из оптимизации батареи'**
  String get settingsNotificationsErrorBatteryRequest;

  /// settingsNotificationsHint
  ///
  /// In ru, this message translates to:
  /// **'Приложение присылает напоминания о прогулках, кормлении и лекарствах, а также сообщения о важных действиях.'**
  String get settingsNotificationsHint;

  /// settingsBackupSection
  ///
  /// In ru, this message translates to:
  /// **'Резервная копия'**
  String get settingsBackupSection;

  /// settingsBackupWarning
  ///
  /// In ru, this message translates to:
  /// **'Файл резервной копии не зашифрован и содержит ваши данные о питомцах. Храните и передавайте его только доверенным способом.'**
  String get settingsBackupWarning;

  /// backupShare
  ///
  /// In ru, this message translates to:
  /// **'Поделиться'**
  String get backupShare;

  /// backupSave
  ///
  /// In ru, this message translates to:
  /// **'Сохранить файл'**
  String get backupSave;

  /// backupImport
  ///
  /// In ru, this message translates to:
  /// **'Импортировать'**
  String get backupImport;

  /// backupImportConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Заменить данные?'**
  String get backupImportConfirmTitle;

  /// backupImportConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Текущие локальные данные будут заменены. Рекомендуется сначала сохранить резервную копию.'**
  String get backupImportConfirmMessage;

  /// backupImportConfirm
  ///
  /// In ru, this message translates to:
  /// **'Заменить'**
  String get backupImportConfirm;

  /// backupRestartTitle
  ///
  /// In ru, this message translates to:
  /// **'Импорт завершён'**
  String get backupRestartTitle;

  /// backupRestartMessage
  ///
  /// In ru, this message translates to:
  /// **'Данные загружены. Приложение будет перезапущено, чтобы открыть новую базу.'**
  String get backupRestartMessage;

  /// backupRestartOk
  ///
  /// In ru, this message translates to:
  /// **'Перезапустить'**
  String get backupRestartOk;

  /// backupExportShared
  ///
  /// In ru, this message translates to:
  /// **'Файл передан системе.'**
  String get backupExportShared;

  /// backupExportSaved
  ///
  /// In ru, this message translates to:
  /// **'Резервная копия сохранена.'**
  String get backupExportSaved;

  /// backupShareCancelled
  ///
  /// In ru, this message translates to:
  /// **'Отправка отменена.'**
  String get backupShareCancelled;

  /// backupShareUnknown
  ///
  /// In ru, this message translates to:
  /// **'Файл подготовлен. Результат отправки неизвестен.'**
  String get backupShareUnknown;

  /// backupSaveCancelled
  ///
  /// In ru, this message translates to:
  /// **'Сохранение отменено.'**
  String get backupSaveCancelled;

  /// backupImportDone
  ///
  /// In ru, this message translates to:
  /// **'Импорт выполнен.'**
  String get backupImportDone;

  /// backupExportFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось создать резервную копию.'**
  String get backupExportFailed;

  /// backupImportFailed
  ///
  /// In ru, this message translates to:
  /// **'Импорт не выполнен, прежние данные восстановлены.'**
  String get backupImportFailed;

  /// backupRestoreFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось автоматически восстановить прежние данные. Не вводите новые данные и не повторяйте импорт. Rollback-файл сохранён на устройстве.'**
  String get backupRestoreFailed;

  /// backupValidationNotDatabase
  ///
  /// In ru, this message translates to:
  /// **'Выбранный файл не является базой данных.'**
  String get backupValidationNotDatabase;

  /// backupValidationCorrupted
  ///
  /// In ru, this message translates to:
  /// **'Файл резервной копии повреждён.'**
  String get backupValidationCorrupted;

  /// backupValidationNewerSchema
  ///
  /// In ru, this message translates to:
  /// **'Копия создана более новой версией приложения (схема {schema}, поддерживается {installed}).'**
  String backupValidationNewerSchema(int schema, int installed);

  /// backupValidationOtherApp
  ///
  /// In ru, this message translates to:
  /// **'Файл не является резервной копией Дневника питомца.'**
  String get backupValidationOtherApp;

  /// backupValidationReferences
  ///
  /// In ru, this message translates to:
  /// **'В резервной копии нарушены ссылки между данными.'**
  String get backupValidationReferences;

  /// settingsAboutSection
  ///
  /// In ru, this message translates to:
  /// **'О приложении и обновлениях'**
  String get settingsAboutSection;

  /// settingsUpdateVersion
  ///
  /// In ru, this message translates to:
  /// **'Версия {version}'**
  String settingsUpdateVersion(String version);

  /// updateVersionUnavailable
  ///
  /// In ru, this message translates to:
  /// **'Версия недоступна'**
  String get updateVersionUnavailable;

  /// updateCheck
  ///
  /// In ru, this message translates to:
  /// **'Проверить обновления'**
  String get updateCheck;

  /// updateOpen
  ///
  /// In ru, this message translates to:
  /// **'Открыть страницу обновления'**
  String get updateOpen;

  /// updateChecking
  ///
  /// In ru, this message translates to:
  /// **'Проверяем обновления…'**
  String get updateChecking;

  /// updateUpToDate
  ///
  /// In ru, this message translates to:
  /// **'У вас последняя версия.'**
  String get updateUpToDate;

  /// updateAvailableSimple
  ///
  /// In ru, this message translates to:
  /// **'Доступно обновление.'**
  String get updateAvailableSimple;

  /// updateAvailable
  ///
  /// In ru, this message translates to:
  /// **'Доступно обновление {tag}.'**
  String updateAvailable(String tag);

  /// updateNoReleases
  ///
  /// In ru, this message translates to:
  /// **'Релизов пока нет.'**
  String get updateNoReleases;

  /// updateNetworkError
  ///
  /// In ru, this message translates to:
  /// **'Нет соединения с GitHub. Проверьте интернет и повторите.'**
  String get updateNetworkError;

  /// updateInvalidResponse
  ///
  /// In ru, this message translates to:
  /// **'GitHub вернул неожиданный ответ.'**
  String get updateInvalidResponse;

  /// updateCheckError
  ///
  /// In ru, this message translates to:
  /// **'Не удалось проверить обновления.'**
  String get updateCheckError;

  /// updateOpenFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть браузер.'**
  String get updateOpenFailed;

  /// notFoundTitle
  ///
  /// In ru, this message translates to:
  /// **'Страница не найдена'**
  String get notFoundTitle;

  /// notFoundMessage
  ///
  /// In ru, this message translates to:
  /// **'Такой страницы нет. Вернитесь на главную.'**
  String get notFoundMessage;

  /// notFoundHome
  ///
  /// In ru, this message translates to:
  /// **'На главную'**
  String get notFoundHome;

  /// actionBackupSavedTitle
  ///
  /// In ru, this message translates to:
  /// **'Резервная копия'**
  String get actionBackupSavedTitle;

  /// actionBackupSavedBody
  ///
  /// In ru, this message translates to:
  /// **'Файл резервной копии сохранён.'**
  String get actionBackupSavedBody;

  /// actionBackupImportedTitle
  ///
  /// In ru, this message translates to:
  /// **'Импорт завершён'**
  String get actionBackupImportedTitle;

  /// actionBackupImportedBody
  ///
  /// In ru, this message translates to:
  /// **'Данные восстановлены из резервной копии.'**
  String get actionBackupImportedBody;

  /// actionUpdateTitle
  ///
  /// In ru, this message translates to:
  /// **'Обновление Дневника питомца'**
  String get actionUpdateTitle;

  /// actionUpdateBody
  ///
  /// In ru, this message translates to:
  /// **'Доступна версия {tag}.'**
  String actionUpdateBody(String tag);

  /// petSexLabel
  ///
  /// In ru, this message translates to:
  /// **'Пол'**
  String get petSexLabel;

  /// petSexMale
  ///
  /// In ru, this message translates to:
  /// **'Мальчик'**
  String get petSexMale;

  /// petSexFemale
  ///
  /// In ru, this message translates to:
  /// **'Девочка'**
  String get petSexFemale;

  /// petSexUnknown
  ///
  /// In ru, this message translates to:
  /// **'Не указан'**
  String get petSexUnknown;

  /// petPhotoLabel
  ///
  /// In ru, this message translates to:
  /// **'Фото'**
  String get petPhotoLabel;

  /// petPhotoEmpty
  ///
  /// In ru, this message translates to:
  /// **'Фото не выбрано'**
  String get petPhotoEmpty;

  /// petPickPhoto
  ///
  /// In ru, this message translates to:
  /// **'Выбрать фото'**
  String get petPickPhoto;

  /// petReplacePhoto
  ///
  /// In ru, this message translates to:
  /// **'Заменить фото'**
  String get petReplacePhoto;

  /// petRemovePhoto
  ///
  /// In ru, this message translates to:
  /// **'Убрать фото'**
  String get petRemovePhoto;

  /// petColorLabel
  ///
  /// In ru, this message translates to:
  /// **'Окрас'**
  String get petColorLabel;

  /// petColorHint
  ///
  /// In ru, this message translates to:
  /// **'Например, рыжий с белым'**
  String get petColorHint;

  /// petChipLabel
  ///
  /// In ru, this message translates to:
  /// **'Чип / клеймо'**
  String get petChipLabel;

  /// petChipHint
  ///
  /// In ru, this message translates to:
  /// **'Номер микрочипа или клейма'**
  String get petChipHint;

  /// petVetPassportLabel
  ///
  /// In ru, this message translates to:
  /// **'Номер ветпаспорта'**
  String get petVetPassportLabel;

  /// petVetPassportHint
  ///
  /// In ru, this message translates to:
  /// **'Номер документа'**
  String get petVetPassportHint;

  /// petSterilizedLabel
  ///
  /// In ru, this message translates to:
  /// **'Стерилизован(а)'**
  String get petSterilizedLabel;

  /// petBirthWeightLabel
  ///
  /// In ru, this message translates to:
  /// **'Вес при рождении, кг'**
  String get petBirthWeightLabel;

  /// petTargetWeightLabel
  ///
  /// In ru, this message translates to:
  /// **'Целевой вес, кг'**
  String get petTargetWeightLabel;

  /// petAllergiesLabel
  ///
  /// In ru, this message translates to:
  /// **'Аллергии'**
  String get petAllergiesLabel;

  /// petAllergiesHint
  ///
  /// In ru, this message translates to:
  /// **'На что аллергия'**
  String get petAllergiesHint;

  /// petChronicLabel
  ///
  /// In ru, this message translates to:
  /// **'Хронические болезни'**
  String get petChronicLabel;

  /// petChronicHint
  ///
  /// In ru, this message translates to:
  /// **'Диагнозы и особенности'**
  String get petChronicHint;

  /// petFeedingNotesLabel
  ///
  /// In ru, this message translates to:
  /// **'Особенности питания'**
  String get petFeedingNotesLabel;

  /// petFeedingNotesHint
  ///
  /// In ru, this message translates to:
  /// **'Корм, ограничения, лакомства'**
  String get petFeedingNotesHint;

  /// petOwnerContactLabel
  ///
  /// In ru, this message translates to:
  /// **'Контакт владельца'**
  String get petOwnerContactLabel;

  /// petOwnerContactHint
  ///
  /// In ru, this message translates to:
  /// **'Телефон или мессенджер'**
  String get petOwnerContactHint;

  /// petVetContactLabel
  ///
  /// In ru, this message translates to:
  /// **'Контакт ветеринара'**
  String get petVetContactLabel;

  /// petVetContactHint
  ///
  /// In ru, this message translates to:
  /// **'Клиника и телефон'**
  String get petVetContactHint;

  /// petMainSection
  ///
  /// In ru, this message translates to:
  /// **'Основное'**
  String get petMainSection;

  /// petVetSection
  ///
  /// In ru, this message translates to:
  /// **'Ветеринарные данные'**
  String get petVetSection;

  /// petCareSection
  ///
  /// In ru, this message translates to:
  /// **'Уход и контакты'**
  String get petCareSection;

  /// attachmentEmpty
  ///
  /// In ru, this message translates to:
  /// **'Файл не выбран'**
  String get attachmentEmpty;

  /// attachmentPick
  ///
  /// In ru, this message translates to:
  /// **'Выбрать файл'**
  String get attachmentPick;

  /// attachmentReplace
  ///
  /// In ru, this message translates to:
  /// **'Заменить файл'**
  String get attachmentReplace;

  /// attachmentRemove
  ///
  /// In ru, this message translates to:
  /// **'Убрать файл'**
  String get attachmentRemove;

  /// attachmentImageLabel
  ///
  /// In ru, this message translates to:
  /// **'Вложение'**
  String get attachmentImageLabel;

  /// healthTitle
  ///
  /// In ru, this message translates to:
  /// **'Ветпаспорт'**
  String get healthTitle;

  /// healthAdd
  ///
  /// In ru, this message translates to:
  /// **'Добавить процедуру'**
  String get healthAdd;

  /// healthEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Ветпаспорт пуст'**
  String get healthEmptyTitle;

  /// healthEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Добавьте прививку, дегельминтизацию или осмотр.'**
  String get healthEmptyMessage;

  /// healthDisclaimer
  ///
  /// In ru, this message translates to:
  /// **'Раздел помогает вести записи, но не заменяет ветеринарного врача. Схемы вакцинации и обработок согласуйте с врачом.'**
  String get healthDisclaimer;

  /// healthFormNewTitle
  ///
  /// In ru, this message translates to:
  /// **'Новая процедура'**
  String get healthFormNewTitle;

  /// healthFormEditTitle
  ///
  /// In ru, this message translates to:
  /// **'Редактировать процедуру'**
  String get healthFormEditTitle;

  /// healthKindLabel
  ///
  /// In ru, this message translates to:
  /// **'Вид процедуры'**
  String get healthKindLabel;

  /// healthKindVaccination
  ///
  /// In ru, this message translates to:
  /// **'Прививка'**
  String get healthKindVaccination;

  /// healthKindDeworming
  ///
  /// In ru, this message translates to:
  /// **'Дегельминтизация'**
  String get healthKindDeworming;

  /// healthKindParasite
  ///
  /// In ru, this message translates to:
  /// **'Обработка от блох и клещей'**
  String get healthKindParasite;

  /// healthKindCheckup
  ///
  /// In ru, this message translates to:
  /// **'Осмотр'**
  String get healthKindCheckup;

  /// healthKindOther
  ///
  /// In ru, this message translates to:
  /// **'Другое'**
  String get healthKindOther;

  /// healthTitleLabel
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get healthTitleLabel;

  /// healthTitleHint
  ///
  /// In ru, this message translates to:
  /// **'Например, вакцинация от бешенства'**
  String get healthTitleHint;

  /// healthTitleRequired
  ///
  /// In ru, this message translates to:
  /// **'Укажите название'**
  String get healthTitleRequired;

  /// healthPetLabel
  ///
  /// In ru, this message translates to:
  /// **'Питомец'**
  String get healthPetLabel;

  /// healthPetRequired
  ///
  /// In ru, this message translates to:
  /// **'Выберите питомца'**
  String get healthPetRequired;

  /// healthPetMissing
  ///
  /// In ru, this message translates to:
  /// **'Питомец не найден'**
  String get healthPetMissing;

  /// healthPerformedLabel
  ///
  /// In ru, this message translates to:
  /// **'Дата выполнения'**
  String get healthPerformedLabel;

  /// healthNextEnabled
  ///
  /// In ru, this message translates to:
  /// **'Есть следующая дата'**
  String get healthNextEnabled;

  /// healthNextLabel
  ///
  /// In ru, this message translates to:
  /// **'Следующая дата'**
  String get healthNextLabel;

  /// healthNextBeforePerformed
  ///
  /// In ru, this message translates to:
  /// **'Следующая дата не может быть раньше даты выполнения'**
  String get healthNextBeforePerformed;

  /// healthReminderDaysLabel
  ///
  /// In ru, this message translates to:
  /// **'Напомнить за, дней'**
  String get healthReminderDaysLabel;

  /// healthReminderDaysInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите число от 0 до 365'**
  String get healthReminderDaysInvalid;

  /// healthReminderHint
  ///
  /// In ru, this message translates to:
  /// **'Уведомление придёт в 09:00 за указанное число дней до следующей даты.'**
  String get healthReminderHint;

  /// healthDoseLabel
  ///
  /// In ru, this message translates to:
  /// **'Доза / серия'**
  String get healthDoseLabel;

  /// healthDoseHint
  ///
  /// In ru, this message translates to:
  /// **'Например, 1 мл или серия 123'**
  String get healthDoseHint;

  /// healthClinicLabel
  ///
  /// In ru, this message translates to:
  /// **'Клиника'**
  String get healthClinicLabel;

  /// healthClinicHint
  ///
  /// In ru, this message translates to:
  /// **'Название ветклиники'**
  String get healthClinicHint;

  /// healthDoctorLabel
  ///
  /// In ru, this message translates to:
  /// **'Врач'**
  String get healthDoctorLabel;

  /// healthDoctorHint
  ///
  /// In ru, this message translates to:
  /// **'Фамилия и имя врача'**
  String get healthDoctorHint;

  /// healthNotesLabel
  ///
  /// In ru, this message translates to:
  /// **'Заметки'**
  String get healthNotesLabel;

  /// healthNotesHint
  ///
  /// In ru, this message translates to:
  /// **'Реакции, рекомендации, номер документа'**
  String get healthNotesHint;

  /// healthAttachmentLabel
  ///
  /// In ru, this message translates to:
  /// **'Фото документа'**
  String get healthAttachmentLabel;

  /// healthSaved
  ///
  /// In ru, this message translates to:
  /// **'Процедура сохранена'**
  String get healthSaved;

  /// healthSaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить процедуру'**
  String get healthSaveFailed;

  /// healthDeleted
  ///
  /// In ru, this message translates to:
  /// **'Процедура удалена'**
  String get healthDeleted;

  /// healthDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить процедуру?'**
  String get healthDeleteConfirmTitle;

  /// healthDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Запись «{title}» будет удалена.'**
  String healthDeleteConfirmMessage(String title);

  /// healthDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get healthDeleteConfirm;

  /// healthStatusDone
  ///
  /// In ru, this message translates to:
  /// **'Сделано'**
  String get healthStatusDone;

  /// healthStatusUpcoming
  ///
  /// In ru, this message translates to:
  /// **'Запланировано'**
  String get healthStatusUpcoming;

  /// healthStatusDueSoon
  ///
  /// In ru, this message translates to:
  /// **'Скоро'**
  String get healthStatusDueSoon;

  /// healthStatusOverdue
  ///
  /// In ru, this message translates to:
  /// **'Просрочено'**
  String get healthStatusOverdue;

  /// healthNextDateValue
  ///
  /// In ru, this message translates to:
  /// **'Следующая дата: {date}'**
  String healthNextDateValue(String date);

  /// healthPerformedDateValue
  ///
  /// In ru, this message translates to:
  /// **'Выполнено: {date}'**
  String healthPerformedDateValue(String date);

  /// healthRecordNotificationBody
  ///
  /// In ru, this message translates to:
  /// **'Пора выполнить процедуру из ветпаспорта'**
  String get healthRecordNotificationBody;

  /// notificationsHealthAdded
  ///
  /// In ru, this message translates to:
  /// **'Добавлена процедура: {title}'**
  String notificationsHealthAdded(String title);

  /// weightTitle
  ///
  /// In ru, this message translates to:
  /// **'Вес и рост'**
  String get weightTitle;

  /// weightAdd
  ///
  /// In ru, this message translates to:
  /// **'Добавить взвешивание'**
  String get weightAdd;

  /// weightEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Нет измерений'**
  String get weightEmptyTitle;

  /// weightEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Добавьте первое взвешивание, чтобы видеть динамику.'**
  String get weightEmptyMessage;

  /// weightChartTitle
  ///
  /// In ru, this message translates to:
  /// **'Динамика веса'**
  String get weightChartTitle;

  /// weightChartSummaryGranularity
  ///
  /// In ru, this message translates to:
  /// **'График веса ({granularity}): {count} измерений, последнее {last}'**
  String weightChartSummaryGranularity(
    String granularity,
    int count,
    String last,
  );

  /// weightChartGranularityDay
  ///
  /// In ru, this message translates to:
  /// **'по дням'**
  String get weightChartGranularityDay;

  /// weightChartGranularityMonth
  ///
  /// In ru, this message translates to:
  /// **'по месяцам'**
  String get weightChartGranularityMonth;

  /// weightChartGranularityYear
  ///
  /// In ru, this message translates to:
  /// **'по годам'**
  String get weightChartGranularityYear;

  /// weightChartFallbackAllHistory
  ///
  /// In ru, this message translates to:
  /// **'За выбранный период мало взвешиваний — показана вся история'**
  String get weightChartFallbackAllHistory;

  /// weightLatestLabel
  ///
  /// In ru, this message translates to:
  /// **'Текущий вес'**
  String get weightLatestLabel;

  /// weightTargetLabel
  ///
  /// In ru, this message translates to:
  /// **'Целевой вес'**
  String get weightTargetLabel;

  /// weightChangeLabel
  ///
  /// In ru, this message translates to:
  /// **'Изменение'**
  String get weightChangeLabel;

  /// weightTargetNotSet
  ///
  /// In ru, this message translates to:
  /// **'Не указан'**
  String get weightTargetNotSet;

  /// weightFormNewTitle
  ///
  /// In ru, this message translates to:
  /// **'Новое взвешивание'**
  String get weightFormNewTitle;

  /// weightFormEditTitle
  ///
  /// In ru, this message translates to:
  /// **'Редактировать взвешивание'**
  String get weightFormEditTitle;

  /// weightDateLabel
  ///
  /// In ru, this message translates to:
  /// **'Дата взвешивания'**
  String get weightDateLabel;

  /// weightValueLabel
  ///
  /// In ru, this message translates to:
  /// **'Вес, кг'**
  String get weightValueLabel;

  /// weightValueHint
  ///
  /// In ru, this message translates to:
  /// **'Например, 12.5'**
  String get weightValueHint;

  /// weightValueInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите вес числом (0–500 кг)'**
  String get weightValueInvalid;

  /// weightNoteLabel
  ///
  /// In ru, this message translates to:
  /// **'Заметка'**
  String get weightNoteLabel;

  /// weightNoteHint
  ///
  /// In ru, this message translates to:
  /// **'Необязательно'**
  String get weightNoteHint;

  /// weightSaved
  ///
  /// In ru, this message translates to:
  /// **'Взвешивание сохранено'**
  String get weightSaved;

  /// weightSaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить взвешивание'**
  String get weightSaveFailed;

  /// weightDeleted
  ///
  /// In ru, this message translates to:
  /// **'Взвешивание удалено'**
  String get weightDeleted;

  /// weightDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить взвешивание?'**
  String get weightDeleteConfirmTitle;

  /// weightDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Измерение от {date} будет удалено.'**
  String weightDeleteConfirmMessage(String date);

  /// weightDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get weightDeleteConfirm;

  /// weightKgValue
  ///
  /// In ru, this message translates to:
  /// **'{value} кг'**
  String weightKgValue(String value);

  /// feedingTitle
  ///
  /// In ru, this message translates to:
  /// **'Кормление'**
  String get feedingTitle;

  /// feedingPlanSection
  ///
  /// In ru, this message translates to:
  /// **'План кормления'**
  String get feedingPlanSection;

  /// feedingFoodKindLabel
  ///
  /// In ru, this message translates to:
  /// **'Тип корма'**
  String get feedingFoodKindLabel;

  /// feedingKindDry
  ///
  /// In ru, this message translates to:
  /// **'Сухой'**
  String get feedingKindDry;

  /// feedingKindWet
  ///
  /// In ru, this message translates to:
  /// **'Влажный'**
  String get feedingKindWet;

  /// feedingKindNatural
  ///
  /// In ru, this message translates to:
  /// **'Натуральный'**
  String get feedingKindNatural;

  /// feedingKindMixed
  ///
  /// In ru, this message translates to:
  /// **'Смешанный'**
  String get feedingKindMixed;

  /// feedingBrandLabel
  ///
  /// In ru, this message translates to:
  /// **'Бренд / корм'**
  String get feedingBrandLabel;

  /// feedingBrandHint
  ///
  /// In ru, this message translates to:
  /// **'Название корма'**
  String get feedingBrandHint;

  /// feedingManualNormLabel
  ///
  /// In ru, this message translates to:
  /// **'Ручная норма, г/день'**
  String get feedingManualNormLabel;

  /// feedingManualNormHint
  ///
  /// In ru, this message translates to:
  /// **'Сколько корма давать в день'**
  String get feedingManualNormHint;

  /// feedingManualNormInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите число больше 0'**
  String get feedingManualNormInvalid;

  /// feedingNotesLabel
  ///
  /// In ru, this message translates to:
  /// **'Заметки о кормлении'**
  String get feedingNotesLabel;

  /// feedingNotesHint
  ///
  /// In ru, this message translates to:
  /// **'Режим, ограничения'**
  String get feedingNotesHint;

  /// feedingSave
  ///
  /// In ru, this message translates to:
  /// **'Сохранить план'**
  String get feedingSave;

  /// feedingSaved
  ///
  /// In ru, this message translates to:
  /// **'План кормления сохранён'**
  String get feedingSaved;

  /// feedingSaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить план'**
  String get feedingSaveFailed;

  /// feedingDeleted
  ///
  /// In ru, this message translates to:
  /// **'План кормления удалён'**
  String get feedingDeleted;

  /// feedingDelete
  ///
  /// In ru, this message translates to:
  /// **'Удалить план'**
  String get feedingDelete;

  /// feedingNormGrams
  ///
  /// In ru, this message translates to:
  /// **'{value} г/день'**
  String feedingNormGrams(String value);

  /// feedingHistorySection
  ///
  /// In ru, this message translates to:
  /// **'Последние кормления'**
  String get feedingHistorySection;

  /// feedingHistoryEmpty
  ///
  /// In ru, this message translates to:
  /// **'Записей о кормлении пока нет'**
  String get feedingHistoryEmpty;

  /// feedingCreateReminder
  ///
  /// In ru, this message translates to:
  /// **'Создать напоминание'**
  String get feedingCreateReminder;

  /// feedingNoPet
  ///
  /// In ru, this message translates to:
  /// **'Сначала добавьте питомца'**
  String get feedingNoPet;

  /// documentsTitle
  ///
  /// In ru, this message translates to:
  /// **'Документы'**
  String get documentsTitle;

  /// documentsAdd
  ///
  /// In ru, this message translates to:
  /// **'Добавить документ'**
  String get documentsAdd;

  /// documentsEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Документов нет'**
  String get documentsEmptyTitle;

  /// documentsEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Добавьте ветпаспорт, анализы или чеки с фото.'**
  String get documentsEmptyMessage;

  /// documentsDisclaimer
  ///
  /// In ru, this message translates to:
  /// **'Документы хранятся локально на устройстве. Делайте резервные копии.'**
  String get documentsDisclaimer;

  /// documentsFormNewTitle
  ///
  /// In ru, this message translates to:
  /// **'Новый документ'**
  String get documentsFormNewTitle;

  /// documentsFormEditTitle
  ///
  /// In ru, this message translates to:
  /// **'Редактировать документ'**
  String get documentsFormEditTitle;

  /// documentsKindLabel
  ///
  /// In ru, this message translates to:
  /// **'Тип документа'**
  String get documentsKindLabel;

  /// documentsKindPassport
  ///
  /// In ru, this message translates to:
  /// **'Ветпаспорт'**
  String get documentsKindPassport;

  /// documentsKindTests
  ///
  /// In ru, this message translates to:
  /// **'Анализы'**
  String get documentsKindTests;

  /// documentsKindReceipt
  ///
  /// In ru, this message translates to:
  /// **'Чек'**
  String get documentsKindReceipt;

  /// documentsKindOther
  ///
  /// In ru, this message translates to:
  /// **'Другое'**
  String get documentsKindOther;

  /// documentsTitleLabel
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get documentsTitleLabel;

  /// documentsTitleHint
  ///
  /// In ru, this message translates to:
  /// **'Например, биохимия крови'**
  String get documentsTitleHint;

  /// documentsTitleRequired
  ///
  /// In ru, this message translates to:
  /// **'Укажите название'**
  String get documentsTitleRequired;

  /// documentsPetLabel
  ///
  /// In ru, this message translates to:
  /// **'Питомец'**
  String get documentsPetLabel;

  /// documentsPetMissing
  ///
  /// In ru, this message translates to:
  /// **'Питомец не найден'**
  String get documentsPetMissing;

  /// documentsDateLabel
  ///
  /// In ru, this message translates to:
  /// **'Дата документа'**
  String get documentsDateLabel;

  /// documentsExpiresEnabled
  ///
  /// In ru, this message translates to:
  /// **'Есть срок действия'**
  String get documentsExpiresEnabled;

  /// documentsExpiresLabel
  ///
  /// In ru, this message translates to:
  /// **'Действует до'**
  String get documentsExpiresLabel;

  /// documentsExpiresInvalid
  ///
  /// In ru, this message translates to:
  /// **'Срок не может быть раньше даты документа'**
  String get documentsExpiresInvalid;

  /// documentsFileLabel
  ///
  /// In ru, this message translates to:
  /// **'Файл / фото'**
  String get documentsFileLabel;

  /// documentsNotesLabel
  ///
  /// In ru, this message translates to:
  /// **'Заметки'**
  String get documentsNotesLabel;

  /// documentsNotesHint
  ///
  /// In ru, this message translates to:
  /// **'Комментарий к документу'**
  String get documentsNotesHint;

  /// documentsSaved
  ///
  /// In ru, this message translates to:
  /// **'Документ сохранён'**
  String get documentsSaved;

  /// documentsSaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить документ'**
  String get documentsSaveFailed;

  /// documentsDeleted
  ///
  /// In ru, this message translates to:
  /// **'Документ удалён'**
  String get documentsDeleted;

  /// documentsDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить документ?'**
  String get documentsDeleteConfirmTitle;

  /// documentsDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Документ «{title}» будет удалён.'**
  String documentsDeleteConfirmMessage(String title);

  /// documentsDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get documentsDeleteConfirm;

  /// documentsExpiresValue
  ///
  /// In ru, this message translates to:
  /// **'Действует до {date}'**
  String documentsExpiresValue(String date);

  /// homeCareSection
  ///
  /// In ru, this message translates to:
  /// **'Забота'**
  String get homeCareSection;

  /// homeHealthTile
  ///
  /// In ru, this message translates to:
  /// **'Ветпаспорт'**
  String get homeHealthTile;

  /// homeHealthSubtitle
  ///
  /// In ru, this message translates to:
  /// **'Прививки, обработки и осмотры'**
  String get homeHealthSubtitle;

  /// homeWeightTile
  ///
  /// In ru, this message translates to:
  /// **'Вес и рост'**
  String get homeWeightTile;

  /// homeFeedingTile
  ///
  /// In ru, this message translates to:
  /// **'Кормление'**
  String get homeFeedingTile;

  /// homeDocumentsTile
  ///
  /// In ru, this message translates to:
  /// **'Документы'**
  String get homeDocumentsTile;

  /// homeUpcomingProcedures
  ///
  /// In ru, this message translates to:
  /// **'Ближайшие процедуры'**
  String get homeUpcomingProcedures;

  /// homeNoProcedures
  ///
  /// In ru, this message translates to:
  /// **'Процедур пока нет'**
  String get homeNoProcedures;

  /// homeHealthStats
  ///
  /// In ru, this message translates to:
  /// **'Просрочено: {overdue} · скоро: {soon}'**
  String homeHealthStats(int overdue, int soon);

  /// moreCareSection
  ///
  /// In ru, this message translates to:
  /// **'Забота о питомце'**
  String get moreCareSection;

  /// entryKindSymptom
  ///
  /// In ru, this message translates to:
  /// **'Симптом'**
  String get entryKindSymptom;

  /// settingsPetsSection
  ///
  /// In ru, this message translates to:
  /// **'Питомцы'**
  String get settingsPetsSection;

  /// settingsPetsSubtitle
  ///
  /// In ru, this message translates to:
  /// **'Профили, ветданные и фото'**
  String get settingsPetsSubtitle;

  /// homeDocumentsCount
  ///
  /// In ru, this message translates to:
  /// **'Документов: {count}'**
  String homeDocumentsCount(int count);

  /// Плейсхолдер поля выбора времени.
  ///
  /// In ru, this message translates to:
  /// **'Выберите время'**
  String get timePickerPlaceholder;

  /// navProcedures
  ///
  /// In ru, this message translates to:
  /// **'Процедуры'**
  String get navProcedures;

  /// proceduresTitle
  ///
  /// In ru, this message translates to:
  /// **'Процедуры'**
  String get proceduresTitle;

  /// proceduresAdd
  ///
  /// In ru, this message translates to:
  /// **'Новая процедура'**
  String get proceduresAdd;

  /// proceduresEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Нет процедур'**
  String get proceduresEmptyTitle;

  /// proceduresEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Создайте процедуру ухода: прогулку, кормление или мытьё.'**
  String get proceduresEmptyMessage;

  /// proceduresNeedCategory
  ///
  /// In ru, this message translates to:
  /// **'Сначала создайте категорию процедур.'**
  String get proceduresNeedCategory;

  /// proceduresCategoriesTooltip
  ///
  /// In ru, this message translates to:
  /// **'Категории процедур'**
  String get proceduresCategoriesTooltip;

  /// procedureFormNewTitle
  ///
  /// In ru, this message translates to:
  /// **'Новая процедура'**
  String get procedureFormNewTitle;

  /// procedureFormEditTitle
  ///
  /// In ru, this message translates to:
  /// **'Редактировать процедуру'**
  String get procedureFormEditTitle;

  /// procedureCategoryLabel
  ///
  /// In ru, this message translates to:
  /// **'Категория'**
  String get procedureCategoryLabel;

  /// procedureCategoryRequired
  ///
  /// In ru, this message translates to:
  /// **'Выберите категорию'**
  String get procedureCategoryRequired;

  /// procedureAddCategory
  ///
  /// In ru, this message translates to:
  /// **'Добавить категорию'**
  String get procedureAddCategory;

  /// procedureTitleLabel
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get procedureTitleLabel;

  /// procedureTitleHint
  ///
  /// In ru, this message translates to:
  /// **'По умолчанию — название категории'**
  String get procedureTitleHint;

  /// procedureScheduleSection
  ///
  /// In ru, this message translates to:
  /// **'Расписание'**
  String get procedureScheduleSection;

  /// procedureScheduleTypeLabel
  ///
  /// In ru, this message translates to:
  /// **'Тип расписания'**
  String get procedureScheduleTypeLabel;

  /// procedureScheduleDaily
  ///
  /// In ru, this message translates to:
  /// **'Несколько раз в день'**
  String get procedureScheduleDaily;

  /// procedureScheduleWeekly
  ///
  /// In ru, this message translates to:
  /// **'По дням недели'**
  String get procedureScheduleWeekly;

  /// procedureScheduleInterval
  ///
  /// In ru, this message translates to:
  /// **'С интервалом'**
  String get procedureScheduleInterval;

  /// procedureTimesLabel
  ///
  /// In ru, this message translates to:
  /// **'Время выполнения'**
  String get procedureTimesLabel;

  /// procedureTimesAdd
  ///
  /// In ru, this message translates to:
  /// **'Добавить время'**
  String get procedureTimesAdd;

  /// procedureTimesRemoveTooltip
  ///
  /// In ru, this message translates to:
  /// **'Удалить время'**
  String get procedureTimesRemoveTooltip;

  /// procedureTimesRequired
  ///
  /// In ru, this message translates to:
  /// **'Добавьте хотя бы одно время'**
  String get procedureTimesRequired;

  /// procedureTimesMax
  ///
  /// In ru, this message translates to:
  /// **'Не более 8 времён в сутки'**
  String get procedureTimesMax;

  /// procedureIntervalValueLabel
  ///
  /// In ru, this message translates to:
  /// **'Интервал'**
  String get procedureIntervalValueLabel;

  /// procedureIntervalHint
  ///
  /// In ru, this message translates to:
  /// **'Например, 2'**
  String get procedureIntervalHint;

  /// procedureIntervalInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите целое число от 1 до 365'**
  String get procedureIntervalInvalid;

  /// procedureIntervalUnitLabel
  ///
  /// In ru, this message translates to:
  /// **'Единица'**
  String get procedureIntervalUnitLabel;

  /// procedureIntervalUnitDays
  ///
  /// In ru, this message translates to:
  /// **'Дни'**
  String get procedureIntervalUnitDays;

  /// procedureIntervalUnitWeeks
  ///
  /// In ru, this message translates to:
  /// **'Недели'**
  String get procedureIntervalUnitWeeks;

  /// procedureIntervalUnitMonths
  ///
  /// In ru, this message translates to:
  /// **'Месяцы'**
  String get procedureIntervalUnitMonths;

  /// procedureIntervalAnchorLabel
  ///
  /// In ru, this message translates to:
  /// **'Отсчёт'**
  String get procedureIntervalAnchorLabel;

  /// procedureIntervalAnchorFixed
  ///
  /// In ru, this message translates to:
  /// **'По календарю (от даты старта)'**
  String get procedureIntervalAnchorFixed;

  /// procedureIntervalAnchorCompletion
  ///
  /// In ru, this message translates to:
  /// **'От выполнения процедуры'**
  String get procedureIntervalAnchorCompletion;

  /// procedureStartDateLabel
  ///
  /// In ru, this message translates to:
  /// **'Дата начала'**
  String get procedureStartDateLabel;

  /// procedureEndDateEnabled
  ///
  /// In ru, this message translates to:
  /// **'Есть дата окончания'**
  String get procedureEndDateEnabled;

  /// procedureEndDateLabel
  ///
  /// In ru, this message translates to:
  /// **'Дата окончания'**
  String get procedureEndDateLabel;

  /// procedureEndBeforeStart
  ///
  /// In ru, this message translates to:
  /// **'Дата окончания не может быть раньше даты начала'**
  String get procedureEndBeforeStart;

  /// procedureActiveLabel
  ///
  /// In ru, this message translates to:
  /// **'Активна'**
  String get procedureActiveLabel;

  /// procedureRequiresDataLabel
  ///
  /// In ru, this message translates to:
  /// **'Требует ввода данных при выполнении'**
  String get procedureRequiresDataLabel;

  /// procedureSaved
  ///
  /// In ru, this message translates to:
  /// **'Процедура сохранена'**
  String get procedureSaved;

  /// procedureSaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить процедуру'**
  String get procedureSaveFailed;

  /// procedureDeleted
  ///
  /// In ru, this message translates to:
  /// **'Процедура удалена'**
  String get procedureDeleted;

  /// procedureDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить процедуру?'**
  String get procedureDeleteConfirmTitle;

  /// procedureDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Процедура «{title}» и её расписание будут удалены.'**
  String procedureDeleteConfirmMessage(String title);

  /// procedureDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get procedureDeleteConfirm;

  /// procedureStatusPlanned
  ///
  /// In ru, this message translates to:
  /// **'Запланировано'**
  String get procedureStatusPlanned;

  /// procedureStatusDone
  ///
  /// In ru, this message translates to:
  /// **'Выполнено'**
  String get procedureStatusDone;

  /// procedureStatusSkipped
  ///
  /// In ru, this message translates to:
  /// **'Пропущено'**
  String get procedureStatusSkipped;

  /// procedureMarkDone
  ///
  /// In ru, this message translates to:
  /// **'Отметить выполненной'**
  String get procedureMarkDone;

  /// procedureMarkSkipped
  ///
  /// In ru, this message translates to:
  /// **'Пропустить'**
  String get procedureMarkSkipped;

  /// procedureDoneDialogTitle
  ///
  /// In ru, this message translates to:
  /// **'Выполнение процедуры'**
  String get procedureDoneDialogTitle;

  /// procedureDoneNoteLabel
  ///
  /// In ru, this message translates to:
  /// **'Заметка (необязательно)'**
  String get procedureDoneNoteLabel;

  /// procedureDoneConfirm
  ///
  /// In ru, this message translates to:
  /// **'Выполнено'**
  String get procedureDoneConfirm;

  /// procedureNotificationBody
  ///
  /// In ru, this message translates to:
  /// **'Пора выполнить процедуру'**
  String get procedureNotificationBody;

  /// proceduresTodaySection
  ///
  /// In ru, this message translates to:
  /// **'Процедуры на сегодня'**
  String get proceduresTodaySection;

  /// proceduresTodayEmpty
  ///
  /// In ru, this message translates to:
  /// **'На сегодня процедур нет'**
  String get proceduresTodayEmpty;

  /// missedProceduresSection
  ///
  /// In ru, this message translates to:
  /// **'Пропущенные процедуры'**
  String get missedProceduresSection;

  /// missedProceduresLoadMore
  ///
  /// In ru, this message translates to:
  /// **'Показать ещё'**
  String get missedProceduresLoadMore;

  /// notificationsProcedureCreated
  ///
  /// In ru, this message translates to:
  /// **'Создана процедура: {title}'**
  String notificationsProcedureCreated(String title);

  /// procedureCategoriesTitle
  ///
  /// In ru, this message translates to:
  /// **'Категории процедур'**
  String get procedureCategoriesTitle;

  /// procedureCategoriesAdd
  ///
  /// In ru, this message translates to:
  /// **'Новая категория'**
  String get procedureCategoriesAdd;

  /// procedureCategoriesEmptyTitle
  ///
  /// In ru, this message translates to:
  /// **'Категорий нет'**
  String get procedureCategoriesEmptyTitle;

  /// procedureCategoriesEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Создайте категорию: прогулка, кормление, мытьё.'**
  String get procedureCategoriesEmptyMessage;

  /// procedureCategoryNameLabel
  ///
  /// In ru, this message translates to:
  /// **'Название категории'**
  String get procedureCategoryNameLabel;

  /// procedureCategoryNameHint
  ///
  /// In ru, this message translates to:
  /// **'Например, Прогулка'**
  String get procedureCategoryNameHint;

  /// procedureCategoryNameRequired
  ///
  /// In ru, this message translates to:
  /// **'Укажите название'**
  String get procedureCategoryNameRequired;

  /// procedureCategoryEmojiLabel
  ///
  /// In ru, this message translates to:
  /// **'Эмодзи'**
  String get procedureCategoryEmojiLabel;

  /// procedureCategoryEmojiHint
  ///
  /// In ru, this message translates to:
  /// **'🐕'**
  String get procedureCategoryEmojiHint;

  /// procedureCategorySaved
  ///
  /// In ru, this message translates to:
  /// **'Категория сохранена'**
  String get procedureCategorySaved;

  /// procedureCategorySaveFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить категорию'**
  String get procedureCategorySaveFailed;

  /// procedureCategoryDeleted
  ///
  /// In ru, this message translates to:
  /// **'Категория удалена'**
  String get procedureCategoryDeleted;

  /// procedureCategoryDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить категорию?'**
  String get procedureCategoryDeleteConfirmTitle;

  /// procedureCategoryDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Категория «{name}» будет удалена.'**
  String procedureCategoryDeleteConfirmMessage(String name);

  /// procedureCategoryDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get procedureCategoryDeleteConfirm;

  /// procedureCategoryInUse
  ///
  /// In ru, this message translates to:
  /// **'Категория используется в процедурах: {count}. Сначала перенесите или удалите их.'**
  String procedureCategoryInUse(int count);

  /// procedureCategoryFormNewTitle
  ///
  /// In ru, this message translates to:
  /// **'Новая категория'**
  String get procedureCategoryFormNewTitle;

  /// procedureCategoryFormEditTitle
  ///
  /// In ru, this message translates to:
  /// **'Редактировать категорию'**
  String get procedureCategoryFormEditTitle;

  /// procedureCategoryUsageCount
  ///
  /// In ru, this message translates to:
  /// **'Процедур: {count}'**
  String procedureCategoryUsageCount(int count);

  /// scheduleDailySummary
  ///
  /// In ru, this message translates to:
  /// **'Ежедневно: {times}'**
  String scheduleDailySummary(String times);

  /// scheduleWeeklySummary
  ///
  /// In ru, this message translates to:
  /// **'{days}: {times}'**
  String scheduleWeeklySummary(String days, String times);

  /// scheduleIntervalDays
  ///
  /// In ru, this message translates to:
  /// **'Каждые {count} дн.: {times}'**
  String scheduleIntervalDays(int count, String times);

  /// scheduleIntervalWeeks
  ///
  /// In ru, this message translates to:
  /// **'Каждые {count} нед.: {times}'**
  String scheduleIntervalWeeks(int count, String times);

  /// scheduleIntervalMonths
  ///
  /// In ru, this message translates to:
  /// **'Каждые {count} мес.: {times}'**
  String scheduleIntervalMonths(int count, String times);

  /// scheduleFixedSuffix
  ///
  /// In ru, this message translates to:
  /// **' · по календарю'**
  String get scheduleFixedSuffix;

  /// scheduleCompletionSuffix
  ///
  /// In ru, this message translates to:
  /// **' · от выполнения'**
  String get scheduleCompletionSuffix;

  /// feedingCreateProcedure
  ///
  /// In ru, this message translates to:
  /// **'Создать процедуру'**
  String get feedingCreateProcedure;

  /// Подпись слота времени процедуры.
  ///
  /// In ru, this message translates to:
  /// **'Время {index}'**
  String procedureTimeSlotLabel(int index);

  /// petPassportTitle
  ///
  /// In ru, this message translates to:
  /// **'Паспорт питомца'**
  String get petPassportTitle;

  /// petDimensionsSection
  ///
  /// In ru, this message translates to:
  /// **'Промеры и вес'**
  String get petDimensionsSection;

  /// petHeightLabel
  ///
  /// In ru, this message translates to:
  /// **'Рост в холке, см'**
  String get petHeightLabel;

  /// petChestLabel
  ///
  /// In ru, this message translates to:
  /// **'Обхват груди, см'**
  String get petChestLabel;

  /// petNeckLabel
  ///
  /// In ru, this message translates to:
  /// **'Обхват шеи, см'**
  String get petNeckLabel;

  /// petBackLengthLabel
  ///
  /// In ru, this message translates to:
  /// **'Длина спины, см'**
  String get petBackLengthLabel;

  /// petMeasurementInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите число от 1 до 300'**
  String get petMeasurementInvalid;

  /// petWeightHistorySection
  ///
  /// In ru, this message translates to:
  /// **'История веса'**
  String get petWeightHistorySection;

  /// petAddWeight
  ///
  /// In ru, this message translates to:
  /// **'Добавить взвешивание'**
  String get petAddWeight;

  /// petWeightAdded
  ///
  /// In ru, this message translates to:
  /// **'Взвешивание добавлено'**
  String get petWeightAdded;

  /// petWeightAddFailed
  ///
  /// In ru, this message translates to:
  /// **'Не удалось добавить взвешивание'**
  String get petWeightAddFailed;

  /// petProceduresSection
  ///
  /// In ru, this message translates to:
  /// **'Выполненные процедуры'**
  String get petProceduresSection;

  /// petAddHealthRecord
  ///
  /// In ru, this message translates to:
  /// **'Добавить процедуру'**
  String get petAddHealthRecord;

  /// petNoHealthRecords
  ///
  /// In ru, this message translates to:
  /// **'Процедур пока нет'**
  String get petNoHealthRecords;

  /// petManagePetsTitle
  ///
  /// In ru, this message translates to:
  /// **'Питомцы'**
  String get petManagePetsTitle;

  /// petNoPetYet
  ///
  /// In ru, this message translates to:
  /// **'Сначала добавьте питомца'**
  String get petNoPetYet;

  /// procedureCategoryIconLabel
  ///
  /// In ru, this message translates to:
  /// **'Иконка'**
  String get procedureCategoryIconLabel;

  /// procedureCategoryIconPaw
  ///
  /// In ru, this message translates to:
  /// **'Лапа'**
  String get procedureCategoryIconPaw;

  /// procedureCategoryIconFootprints
  ///
  /// In ru, this message translates to:
  /// **'Прогулка'**
  String get procedureCategoryIconFootprints;

  /// procedureCategoryIconUtensils
  ///
  /// In ru, this message translates to:
  /// **'Кормление'**
  String get procedureCategoryIconUtensils;

  /// procedureCategoryIconScissors
  ///
  /// In ru, this message translates to:
  /// **'Груминг'**
  String get procedureCategoryIconScissors;

  /// procedureCategoryIconPill
  ///
  /// In ru, this message translates to:
  /// **'Лекарство'**
  String get procedureCategoryIconPill;

  /// procedureCategoryIconSyringe
  ///
  /// In ru, this message translates to:
  /// **'Прививка'**
  String get procedureCategoryIconSyringe;

  /// procedureCategoryIconStethoscope
  ///
  /// In ru, this message translates to:
  /// **'Ветеринар'**
  String get procedureCategoryIconStethoscope;

  /// procedureCategoryIconBath
  ///
  /// In ru, this message translates to:
  /// **'Купание'**
  String get procedureCategoryIconBath;

  /// procedureCategoryIconGamepad
  ///
  /// In ru, this message translates to:
  /// **'Игра'**
  String get procedureCategoryIconGamepad;

  /// procedureCategoryIconTraining
  ///
  /// In ru, this message translates to:
  /// **'Дрессировка'**
  String get procedureCategoryIconTraining;

  /// procedureCategoryIconHeart
  ///
  /// In ru, this message translates to:
  /// **'Здоровье'**
  String get procedureCategoryIconHeart;

  /// procedureCategoryIconBone
  ///
  /// In ru, this message translates to:
  /// **'Лакомство'**
  String get procedureCategoryIconBone;

  /// procedureCategoryIconDog
  ///
  /// In ru, this message translates to:
  /// **'Собака'**
  String get procedureCategoryIconDog;

  /// procedureCategoryIconShield
  ///
  /// In ru, this message translates to:
  /// **'Защита'**
  String get procedureCategoryIconShield;

  /// procedureCategoryIconClipboard
  ///
  /// In ru, this message translates to:
  /// **'Осмотр'**
  String get procedureCategoryIconClipboard;

  /// procedureCategoryIconDroplet
  ///
  /// In ru, this message translates to:
  /// **'Мытьё'**
  String get procedureCategoryIconDroplet;

  /// Подпись плитки паспорта питомца.
  ///
  /// In ru, this message translates to:
  /// **'Профиль, промеры, вес и процедуры'**
  String get homePassportSubtitle;

  /// splashSkip
  ///
  /// In ru, this message translates to:
  /// **'Нажмите, чтобы пропустить'**
  String get splashSkip;

  /// homeSwitchPetTooltip
  ///
  /// In ru, this message translates to:
  /// **'Сменить питомца'**
  String get homeSwitchPetTooltip;

  /// homeSwitchPetTitle
  ///
  /// In ru, this message translates to:
  /// **'Выберите питомца'**
  String get homeSwitchPetTitle;

  /// homePetMeta
  ///
  /// In ru, this message translates to:
  /// **'{age} · {weight}'**
  String homePetMeta(Object age, Object weight);

  /// petWeightUnknown
  ///
  /// In ru, this message translates to:
  /// **'Вес не указан'**
  String get petWeightUnknown;

  /// feedingGramsValue
  ///
  /// In ru, this message translates to:
  /// **'{grams} г'**
  String feedingGramsValue(Object grams);

  /// feedingMealsPerDayLabel
  ///
  /// In ru, this message translates to:
  /// **'Кормлений в день'**
  String get feedingMealsPerDayLabel;

  /// feedingMealsPerDayInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите целое число от 1 до 10'**
  String get feedingMealsPerDayInvalid;

  /// feedingPortionLabel
  ///
  /// In ru, this message translates to:
  /// **'Порция {index}, г'**
  String feedingPortionLabel(Object index);

  /// feedingPortionHint
  ///
  /// In ru, this message translates to:
  /// **'Необязательно'**
  String get feedingPortionHint;

  /// feedingPortionInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите число больше 0'**
  String get feedingPortionInvalid;

  /// feedingTotalPortion
  ///
  /// In ru, this message translates to:
  /// **'Всего в день: {grams} г'**
  String feedingTotalPortion(Object grams);

  /// feedingTotalPortionUnknown
  ///
  /// In ru, this message translates to:
  /// **'Всего в день: —'**
  String get feedingTotalPortionUnknown;

  /// feedingGramsAllTime
  ///
  /// In ru, this message translates to:
  /// **'За всё время: {grams} г'**
  String feedingGramsAllTime(Object grams);

  /// feedingLoadMore
  ///
  /// In ru, this message translates to:
  /// **'Показать ещё'**
  String get feedingLoadMore;

  /// feedingStatsAvgPerDay
  ///
  /// In ru, this message translates to:
  /// **'В среднем в день'**
  String get feedingStatsAvgPerDay;

  /// feedingStatsTrendLabel
  ///
  /// In ru, this message translates to:
  /// **'Тенденция'**
  String get feedingStatsTrendLabel;

  /// feedingStatsTrendUp
  ///
  /// In ru, this message translates to:
  /// **'↑ +{percent}%'**
  String feedingStatsTrendUp(String percent);

  /// feedingStatsTrendDown
  ///
  /// In ru, this message translates to:
  /// **'↓ −{percent}%'**
  String feedingStatsTrendDown(String percent);

  /// feedingStatsTrendFlat
  ///
  /// In ru, this message translates to:
  /// **'→ 0%'**
  String get feedingStatsTrendFlat;

  /// feedingStatsNoData
  ///
  /// In ru, this message translates to:
  /// **'За последние 3 месяца записей о кормлении нет'**
  String get feedingStatsNoData;

  /// feedingHistoryOpen
  ///
  /// In ru, this message translates to:
  /// **'Вся история'**
  String get feedingHistoryOpen;

  /// feedingHistoryTitle
  ///
  /// In ru, this message translates to:
  /// **'История кормлений'**
  String get feedingHistoryTitle;

  /// feedingHistoryPeriodAll
  ///
  /// In ru, this message translates to:
  /// **'Всё время'**
  String get feedingHistoryPeriodAll;

  /// feedingHistoryPeriodWeek
  ///
  /// In ru, this message translates to:
  /// **'7 дней'**
  String get feedingHistoryPeriodWeek;

  /// feedingHistoryPeriodMonth
  ///
  /// In ru, this message translates to:
  /// **'30 дней'**
  String get feedingHistoryPeriodMonth;

  /// feedingHistoryPeriodQuarter
  ///
  /// In ru, this message translates to:
  /// **'3 месяца'**
  String get feedingHistoryPeriodQuarter;

  /// feedingHistoryPeriodCustom
  ///
  /// In ru, this message translates to:
  /// **'Период'**
  String get feedingHistoryPeriodCustom;

  /// feedingHistoryPeriodFrom
  ///
  /// In ru, this message translates to:
  /// **'С'**
  String get feedingHistoryPeriodFrom;

  /// feedingHistoryPeriodTo
  ///
  /// In ru, this message translates to:
  /// **'По'**
  String get feedingHistoryPeriodTo;

  /// feedingHistoryDatePlaceholder
  ///
  /// In ru, this message translates to:
  /// **'Выберите дату'**
  String get feedingHistoryDatePlaceholder;

  /// feedingHistoryEmptyPeriod
  ///
  /// In ru, this message translates to:
  /// **'За выбранный период кормлений нет'**
  String get feedingHistoryEmptyPeriod;

  /// feedingHistoryEmptyMessage
  ///
  /// In ru, this message translates to:
  /// **'Записи о кормлении появляются из дневника и завершённых процедур кормления.'**
  String get feedingHistoryEmptyMessage;

  /// feedingGramsPeriod
  ///
  /// In ru, this message translates to:
  /// **'За период: {grams} г'**
  String feedingGramsPeriod(String grams);

  /// procedureShowOnHomeLabel
  ///
  /// In ru, this message translates to:
  /// **'Показывать на главной'**
  String get procedureShowOnHomeLabel;

  /// procedureDoneDurationLabel
  ///
  /// In ru, this message translates to:
  /// **'Длительность прогулки, мин'**
  String get procedureDoneDurationLabel;

  /// procedureDoneDurationInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите целое число минут (до 1440)'**
  String get procedureDoneDurationInvalid;

  /// procedureDoneGramsLabel
  ///
  /// In ru, this message translates to:
  /// **'Количество корма, г'**
  String get procedureDoneGramsLabel;

  /// procedureDoneGramsInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите целое число грамм (до 10000)'**
  String get procedureDoneGramsInvalid;

  /// procedureCategoryKindLabel
  ///
  /// In ru, this message translates to:
  /// **'Тип категории'**
  String get procedureCategoryKindLabel;

  /// procedureCategoryKindWalk
  ///
  /// In ru, this message translates to:
  /// **'Прогулка'**
  String get procedureCategoryKindWalk;

  /// procedureCategoryKindFeeding
  ///
  /// In ru, this message translates to:
  /// **'Кормление'**
  String get procedureCategoryKindFeeding;

  /// procedureCategoryKindOther
  ///
  /// In ru, this message translates to:
  /// **'Другое'**
  String get procedureCategoryKindOther;

  /// procedureCategorySystemProtected
  ///
  /// In ru, this message translates to:
  /// **'Системную категорию нельзя удалить'**
  String get procedureCategorySystemProtected;

  /// analyticsAvgWalksPerDay
  ///
  /// In ru, this message translates to:
  /// **'Прогулок в день'**
  String get analyticsAvgWalksPerDay;

  /// analyticsAvgWalkDuration
  ///
  /// In ru, this message translates to:
  /// **'Средняя прогулка'**
  String get analyticsAvgWalkDuration;

  /// analyticsAvgFoodPerDay
  ///
  /// In ru, this message translates to:
  /// **'Корма в день'**
  String get analyticsAvgFoodPerDay;

  /// analyticsLatestWeight
  ///
  /// In ru, this message translates to:
  /// **'Текущий вес'**
  String get analyticsLatestWeight;

  /// analyticsTargetWeight
  ///
  /// In ru, this message translates to:
  /// **'Ожидаемый вес'**
  String get analyticsTargetWeight;

  /// analyticsWeightStatusAbove
  ///
  /// In ru, this message translates to:
  /// **'Выше цели на {diff}'**
  String analyticsWeightStatusAbove(Object diff);

  /// analyticsWeightStatusBelow
  ///
  /// In ru, this message translates to:
  /// **'Ниже цели на {diff}'**
  String analyticsWeightStatusBelow(Object diff);

  /// analyticsWeightStatusNormal
  ///
  /// In ru, this message translates to:
  /// **'В пределах нормы'**
  String get analyticsWeightStatusNormal;

  /// analyticsWeightStatusUnknown
  ///
  /// In ru, this message translates to:
  /// **'Укажите целевой вес в профиле'**
  String get analyticsWeightStatusUnknown;

  /// analyticsWeightStatusAddWeight
  ///
  /// In ru, this message translates to:
  /// **'Добавьте взвешивание или вес в профиле'**
  String get analyticsWeightStatusAddWeight;

  /// analyticsWeightDynamics
  ///
  /// In ru, this message translates to:
  /// **'Динамика веса'**
  String get analyticsWeightDynamics;

  /// analyticsBestWeekday
  ///
  /// In ru, this message translates to:
  /// **'Лучший день для прогулок'**
  String get analyticsBestWeekday;

  /// analyticsSkippedProcedures
  ///
  /// In ru, this message translates to:
  /// **'Пропущено процедур'**
  String get analyticsSkippedProcedures;

  /// analyticsAvgFeedingsPerDay
  ///
  /// In ru, this message translates to:
  /// **'Кормлений в день'**
  String get analyticsAvgFeedingsPerDay;

  /// analyticsNearestVaccination
  ///
  /// In ru, this message translates to:
  /// **'Ближайшая прививка'**
  String get analyticsNearestVaccination;

  /// analyticsNearestProcedure
  ///
  /// In ru, this message translates to:
  /// **'Ближайшая процедура'**
  String get analyticsNearestProcedure;

  /// analyticsDiaryRegularity
  ///
  /// In ru, this message translates to:
  /// **'Регулярность дневника'**
  String get analyticsDiaryRegularity;

  /// analyticsNoDataValue
  ///
  /// In ru, this message translates to:
  /// **'—'**
  String get analyticsNoDataValue;

  /// analyticsMinutesValue
  ///
  /// In ru, this message translates to:
  /// **'{minutes} мин'**
  String analyticsMinutesValue(Object minutes);

  /// analyticsPercentValue
  ///
  /// In ru, this message translates to:
  /// **'{value}%'**
  String analyticsPercentValue(Object value);

  /// analyticsWeightSection
  ///
  /// In ru, this message translates to:
  /// **'Вес и цель'**
  String get analyticsWeightSection;

  /// analyticsAdditionalSection
  ///
  /// In ru, this message translates to:
  /// **'Полезные метрики'**
  String get analyticsAdditionalSection;

  /// homeUpcomingProceduresEmpty
  ///
  /// In ru, this message translates to:
  /// **'На ближайшие 3 дня процедур нет'**
  String get homeUpcomingProceduresEmpty;

  /// diaryAmountLabel
  ///
  /// In ru, this message translates to:
  /// **'Количество корма, г'**
  String get diaryAmountLabel;

  /// diaryAmountHint
  ///
  /// In ru, this message translates to:
  /// **'Необязательно'**
  String get diaryAmountHint;

  /// diaryAmountInvalid
  ///
  /// In ru, this message translates to:
  /// **'Введите целое число грамм (до 10000)'**
  String get diaryAmountInvalid;

  /// feedingDeleteConfirmTitle
  ///
  /// In ru, this message translates to:
  /// **'Удалить план кормления?'**
  String get feedingDeleteConfirmTitle;

  /// feedingDeleteConfirmMessage
  ///
  /// In ru, this message translates to:
  /// **'Бренд, норма и порции плана будут удалены. Это действие нельзя отменить.'**
  String get feedingDeleteConfirmMessage;

  /// feedingDeleteConfirm
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get feedingDeleteConfirm;

  /// analyticsNoPetTitle
  ///
  /// In ru, this message translates to:
  /// **'Сначала добавьте питомца'**
  String get analyticsNoPetTitle;

  /// analyticsNoPetMessage
  ///
  /// In ru, this message translates to:
  /// **'Аналитика считается по активному питомцу. Добавьте питомца, чтобы увидеть статистику.'**
  String get analyticsNoPetMessage;

  /// analyticsEmptyPeriodTitle
  ///
  /// In ru, this message translates to:
  /// **'За этот период данных нет'**
  String get analyticsEmptyPeriodTitle;

  /// analyticsEmptyPeriodMessage
  ///
  /// In ru, this message translates to:
  /// **'Добавьте прогулку, кормление или взвешивание — метрики появятся сразу.'**
  String get analyticsEmptyPeriodMessage;

  /// analyticsEmptyPeriodAction
  ///
  /// In ru, this message translates to:
  /// **'Добавить запись'**
  String get analyticsEmptyPeriodAction;

  /// weightChartNeedTwo
  ///
  /// In ru, this message translates to:
  /// **'Нужно минимум 2 взвешивания, чтобы построить график'**
  String get weightChartNeedTwo;

  /// procedureFormMainSection
  ///
  /// In ru, this message translates to:
  /// **'Основное'**
  String get procedureFormMainSection;

  /// procedureCategoryKindSystemHint
  ///
  /// In ru, this message translates to:
  /// **'Системный тип категории изменить нельзя'**
  String get procedureCategoryKindSystemHint;

  /// diaryFiltersShow
  ///
  /// In ru, this message translates to:
  /// **'Фильтры'**
  String get diaryFiltersShow;

  /// diaryFiltersHide
  ///
  /// In ru, this message translates to:
  /// **'Скрыть фильтры'**
  String get diaryFiltersHide;

  /// diaryFiltersCount
  ///
  /// In ru, this message translates to:
  /// **'Фильтры ({count})'**
  String diaryFiltersCount(Object count);

  /// diaryLoadMore
  ///
  /// In ru, this message translates to:
  /// **'Показать ещё'**
  String get diaryLoadMore;

  /// settingsSilentRemindersLabel
  ///
  /// In ru, this message translates to:
  /// **'Беззвучные напоминания'**
  String get settingsSilentRemindersLabel;

  /// settingsSilentRemindersHint
  ///
  /// In ru, this message translates to:
  /// **'Только уведомления, без звука.'**
  String get settingsSilentRemindersHint;

  /// healthProceduresHistory
  ///
  /// In ru, this message translates to:
  /// **'История процедур здоровья'**
  String get healthProceduresHistory;

  /// procedureMedicineLabel
  ///
  /// In ru, this message translates to:
  /// **'Лекарство'**
  String get procedureMedicineLabel;

  /// procedureMedicineNone
  ///
  /// In ru, this message translates to:
  /// **'Без лекарства'**
  String get procedureMedicineNone;

  /// procedureMedicineAdd
  ///
  /// In ru, this message translates to:
  /// **'Добавить новое'**
  String get procedureMedicineAdd;

  /// procedureMedicineInvalid
  ///
  /// In ru, this message translates to:
  /// **'Выберите лекарство из справочника'**
  String get procedureMedicineInvalid;

  /// procedureCompletedOnCreateLabel
  ///
  /// In ru, this message translates to:
  /// **'Уже выполнена'**
  String get procedureCompletedOnCreateLabel;

  /// diaryFilterHealthProcedures
  ///
  /// In ru, this message translates to:
  /// **'Процедуры здоровья'**
  String get diaryFilterHealthProcedures;

  /// analyticsDynamicsSection
  ///
  /// In ru, this message translates to:
  /// **'Динамика'**
  String get analyticsDynamicsSection;

  /// analyticsWalkChartTitle
  ///
  /// In ru, this message translates to:
  /// **'Время прогулок'**
  String get analyticsWalkChartTitle;

  /// analyticsWalkChartNeedTwo
  ///
  /// In ru, this message translates to:
  /// **'Нужно минимум 2 дня с прогулками, чтобы построить график'**
  String get analyticsWalkChartNeedTwo;

  /// analyticsFoodChartTitle
  ///
  /// In ru, this message translates to:
  /// **'Кормление'**
  String get analyticsFoodChartTitle;

  /// analyticsFoodChartNeedTwo
  ///
  /// In ru, this message translates to:
  /// **'Нужно минимум 2 дня с кормлением, чтобы построить график'**
  String get analyticsFoodChartNeedTwo;

  /// procedureScheduleOnce
  ///
  /// In ru, this message translates to:
  /// **'Один раз'**
  String get procedureScheduleOnce;

  /// procedureOnceDateLabel
  ///
  /// In ru, this message translates to:
  /// **'Дата'**
  String get procedureOnceDateLabel;

  /// analyticsTrendSummary
  ///
  /// In ru, this message translates to:
  /// **'График «{title}» ({granularity}): {count} точек, последнее {last}'**
  String analyticsTrendSummary(
    String title,
    String granularity,
    int count,
    String last,
  );

  /// scheduleOnceSummary
  ///
  /// In ru, this message translates to:
  /// **'Один раз · {times}'**
  String scheduleOnceSummary(String times);

  /// healthRecordsSection
  ///
  /// In ru, this message translates to:
  /// **'Прививки и обработки'**
  String get healthRecordsSection;

  /// healthRecordsEmpty
  ///
  /// In ru, this message translates to:
  /// **'Записей о прививках и обработках пока нет'**
  String get healthRecordsEmpty;

  /// healthKindEmpty
  ///
  /// In ru, this message translates to:
  /// **'Записей нет'**
  String get healthKindEmpty;

  /// procedureHealthKindLabel
  ///
  /// In ru, this message translates to:
  /// **'Подкатегория'**
  String get procedureHealthKindLabel;

  /// procedureHealthKindNone
  ///
  /// In ru, this message translates to:
  /// **'Не указано'**
  String get procedureHealthKindNone;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
