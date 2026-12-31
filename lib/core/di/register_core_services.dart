import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/database/app_database_path.dart';
import 'package:petdiary/core/database/daos/attachments_dao.dart';
import 'package:petdiary/core/database/daos/diary_dao.dart';
import 'package:petdiary/core/database/daos/documents_dao.dart';
import 'package:petdiary/core/database/daos/feeding_dao.dart';
import 'package:petdiary/core/database/daos/health_dao.dart';
import 'package:petdiary/core/database/daos/medicines_dao.dart';
import 'package:petdiary/core/database/daos/notifications_dao.dart';
import 'package:petdiary/core/database/daos/pets_dao.dart';
import 'package:petdiary/core/database/daos/procedure_categories_dao.dart';
import 'package:petdiary/core/database/daos/procedure_occurrences_dao.dart';
import 'package:petdiary/core/database/daos/procedures_dao.dart';
import 'package:petdiary/core/database/daos/settings_dao.dart';
import 'package:petdiary/core/database/daos/weight_dao.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/features/analytics/ui/analytics_view_model.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/diary/ui/diary_view_model.dart';
import 'package:petdiary/core/features/documents/data/document_repository_impl.dart';
import 'package:petdiary/core/features/documents/domain/document_repository.dart';
import 'package:petdiary/core/features/documents/ui/documents_view_model.dart';
import 'package:petdiary/core/features/feeding/data/feeding_repository_impl.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_history_view_model.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_view_model.dart';
import 'package:petdiary/core/features/health/data/health_record_repository_impl.dart';
import 'package:petdiary/core/features/health/data/medicine_repository_impl.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/health/logic/health_reminder_scheduler.dart';
import 'package:petdiary/core/features/health/ui/health_view_model.dart';
import 'package:petdiary/core/features/health/ui/medication_history_view_model.dart';
import 'package:petdiary/core/features/health/ui/medicines_view_model.dart';
import 'package:petdiary/core/features/home/ui/home_view_model.dart';
import 'package:petdiary/core/features/notifications/data/notification_repository_impl.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/pets/ui/pets_view_model.dart';
import 'package:petdiary/core/features/procedures/data/procedure_category_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_occurrence_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_repository_impl.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_categories_view_model.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_view_model.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_view_model.dart';
import 'package:petdiary/core/features/settings/data/settings_repository_impl.dart';
import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';
import 'package:petdiary/core/features/weight/data/weight_repository_impl.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';

/// Регистрирует БД, DAO, репозитории и ViewModel-фабрики.
Future<ServiceLocator> registerCoreServices(
  ServiceLocator locator, {
  AppDatabase? database,
  SystemNotificationService? notificationService,
}) async {
  final db = database ?? openAppDatabase();

  locator.register<AppDatabase>(db, dispose: (value) => value.close());
  locator.register<PetsDao>(db.petsDao);
  locator.register<DiaryDao>(db.diaryDao);
  locator.register<NotificationsDao>(db.notificationsDao);
  locator.register<SettingsDao>(db.settingsDao);
  locator.register<AttachmentsDao>(db.attachmentsDao);
  locator.register<HealthDao>(db.healthDao);
  locator.register<MedicinesDao>(db.medicinesDao);
  locator.register<WeightDao>(db.weightDao);
  locator.register<FeedingDao>(db.feedingDao);
  locator.register<DocumentsDao>(db.documentsDao);
  locator.register<ProcedureCategoriesDao>(db.procedureCategoriesDao);
  locator.register<ProceduresDao>(db.proceduresDao);
  locator.register<ProcedureOccurrencesDao>(db.procedureOccurrencesDao);
  locator.register<AttachmentGateway>(
    AttachmentService(dao: db.attachmentsDao),
  );

  final settingsRepository = SettingsRepositoryImpl(db.settingsDao);
  locator.register<SystemNotificationService>(
    notificationService ??
        SystemNotificationService(
          silentReminders: settingsRepository.getSilentReminders,
        ),
  );
  locator.register<HealthReminderScheduler>(
    HealthReminderScheduler(locator.get<SystemNotificationService>()),
  );
  locator.register<ProcedureScheduler>(
    ProcedureScheduler(
      occurrences: ProcedureOccurrenceRepositoryImpl(
        dao: db.procedureOccurrencesDao,
        db: db,
      ),
      notifications: locator.get<SystemNotificationService>(),
    ),
  );

  locator.register<NotificationRepository>(
    NotificationRepositoryImpl(db.notificationsDao),
  );
  locator.register<PetRepository>(
    PetRepositoryImpl(
      pets: db.petsDao,
      diary: db.diaryDao,
      health: db.healthDao,
      weights: db.weightDao,
      feeding: db.feedingDao,
      documents: db.documentsDao,
      db: db,
    ),
  );
  final activePetController = ActivePetController(
    repository: locator.get<PetRepository>(),
  )..init();
  locator.register<ActivePetController>(
    activePetController,
    dispose: (value) => value.dispose(),
  );
  locator.register<HealthRecordRepository>(
    HealthRecordRepositoryImpl(dao: db.healthDao, db: db),
  );
  locator.register<MedicineRepository>(
    MedicineRepositoryImpl(
      medicines: db.medicinesDao,
      diary: db.diaryDao,
      db: db,
    ),
  );
  locator.register<WeightRepository>(
    WeightRepositoryImpl(dao: db.weightDao, db: db),
  );
  locator.register<FeedingRepository>(
    FeedingRepositoryImpl(dao: db.feedingDao, db: db),
  );
  locator.register<DocumentRepository>(
    DocumentRepositoryImpl(dao: db.documentsDao, db: db),
  );
  locator.register<DiaryEntryRepository>(
    DiaryEntryRepositoryImpl(dao: db.diaryDao, db: db),
  );
  locator.register<ProcedureCategoryRepository>(
    ProcedureCategoryRepositoryImpl(
      categories: db.procedureCategoriesDao,
      procedures: db.proceduresDao,
      db: db,
    ),
  );
  locator.register<ProcedureRepository>(
    ProcedureRepositoryImpl(
      dao: db.proceduresDao,
      occurrences: db.procedureOccurrencesDao,
      db: db,
    ),
  );
  locator.register<ProcedureOccurrenceRepository>(
    ProcedureOccurrenceRepositoryImpl(dao: db.procedureOccurrencesDao, db: db),
  );

  locator.register<DisplaySettingsRepository>(settingsRepository);

  locator.registerFactory<HomeViewModel>(
    () => HomeViewModel(
      diaryRepository: locator.get<DiaryEntryRepository>(),
      petRepository: locator.get<PetRepository>(),
      healthRepository: locator.get<HealthRecordRepository>(),
      weightRepository: locator.get<WeightRepository>(),
      feedingRepository: locator.get<FeedingRepository>(),
      documentRepository: locator.get<DocumentRepository>(),
      activePet: locator.get<ActivePetController>(),
    ),
  );
  locator.registerFactory<ProceduresTodayViewModel>(
    () => ProceduresTodayViewModel(
      occurrenceRepository: locator.get<ProcedureOccurrenceRepository>(),
      procedureRepository: locator.get<ProcedureRepository>(),
      categoryRepository: locator.get<ProcedureCategoryRepository>(),
      petRepository: locator.get<PetRepository>(),
      diaryRepository: locator.get<DiaryEntryRepository>(),
      feedingRepository: locator.get<FeedingRepository>(),
      weightRepository: locator.get<WeightRepository>(),
      activePet: locator.get<ActivePetController>(),
      scheduler: locator.get<ProcedureScheduler>(),
    ),
  );
  locator.registerFactory<ProcedureCategoriesViewModel>(
    () => ProcedureCategoriesViewModel(
      repository: locator.get<ProcedureCategoryRepository>(),
    ),
  );
  locator.registerFactory<ProceduresViewModel>(
    () => ProceduresViewModel(
      repository: locator.get<ProcedureRepository>(),
      categoryRepository: locator.get<ProcedureCategoryRepository>(),
      petRepository: locator.get<PetRepository>(),
      activePet: locator.get<ActivePetController>(),
      scheduler: locator.get<ProcedureScheduler>(),
    ),
  );
  locator.registerFactory<DiaryViewModel>(
    () => DiaryViewModel(
      repository: locator.get<DiaryEntryRepository>(),
      petRepository: locator.get<PetRepository>(),
      medicineRepository: locator.get<MedicineRepository>(),
      activePet: locator.get<ActivePetController>(),
    ),
  );
  locator.registerFactory<PetsViewModel>(
    () => PetsViewModel(repository: locator.get<PetRepository>()),
  );
  locator.registerFactory<AnalyticsViewModel>(
    () => AnalyticsViewModel(
      diaryRepository: locator.get<DiaryEntryRepository>(),
      activePet: locator.get<ActivePetController>(),
      healthRepository: locator.get<HealthRecordRepository>(),
      weightRepository: locator.get<WeightRepository>(),
      feedingRepository: locator.get<FeedingRepository>(),
      occurrenceRepository: locator.get<ProcedureOccurrenceRepository>(),
      procedureRepository: locator.get<ProcedureRepository>(),
    ),
  );
  locator.registerFactory<FeedingViewModel>(
    () => FeedingViewModel(
      feedingRepository: locator.get<FeedingRepository>(),
      diaryRepository: locator.get<DiaryEntryRepository>(),
      activePet: locator.get<ActivePetController>(),
    ),
  );
  locator.registerFactory<FeedingHistoryViewModel>(
    () => FeedingHistoryViewModel(
      diaryRepository: locator.get<DiaryEntryRepository>(),
      activePet: locator.get<ActivePetController>(),
    ),
  );
  locator.registerFactory<DocumentsViewModel>(
    () => DocumentsViewModel(
      repository: locator.get<DocumentRepository>(),
      petRepository: locator.get<PetRepository>(),
      attachments: locator.get<AttachmentGateway>(),
      activePet: locator.get<ActivePetController>(),
    ),
  );
  locator.registerFactory<MedicinesViewModel>(
    () => MedicinesViewModel(repository: locator.get<MedicineRepository>()),
  );
  locator.registerFactory<HealthViewModel>(
    () => HealthViewModel(
      occurrenceRepository: locator.get<ProcedureOccurrenceRepository>(),
      procedureRepository: locator.get<ProcedureRepository>(),
      categoryRepository: locator.get<ProcedureCategoryRepository>(),
      diaryRepository: locator.get<DiaryEntryRepository>(),
      healthRepository: locator.get<HealthRecordRepository>(),
      weightRepository: locator.get<WeightRepository>(),
      petRepository: locator.get<PetRepository>(),
      activePet: locator.get<ActivePetController>(),
    ),
  );
  locator.registerFactory<MedicationHistoryViewModel>(
    () => MedicationHistoryViewModel(
      diaryRepository: locator.get<DiaryEntryRepository>(),
      medicineRepository: locator.get<MedicineRepository>(),
      activePet: locator.get<ActivePetController>(),
    ),
  );

  return locator;
}
