import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/local_date_converter.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
import 'package:petdiary/core/database/daos/diary_dao.dart';
import 'package:petdiary/core/database/daos/documents_dao.dart';
import 'package:petdiary/core/database/daos/feeding_dao.dart';
import 'package:petdiary/core/database/daos/health_dao.dart';
import 'package:petdiary/core/database/daos/notifications_dao.dart';
import 'package:petdiary/core/database/daos/pets_dao.dart';
import 'package:petdiary/core/database/daos/procedure_categories_dao.dart';
import 'package:petdiary/core/database/daos/procedure_occurrences_dao.dart';
import 'package:petdiary/core/database/daos/procedures_dao.dart';
import 'package:petdiary/core/database/daos/settings_dao.dart';
import 'package:petdiary/core/database/daos/weight_dao.dart';
import 'package:petdiary/core/database/tables/app_settings.dart';
import 'package:petdiary/core/database/tables/diary_entries.dart';
import 'package:petdiary/core/database/tables/documents.dart';
import 'package:petdiary/core/database/tables/feeding_plans.dart';
import 'package:petdiary/core/database/tables/health_records.dart';
import 'package:petdiary/core/database/tables/notifications.dart';
import 'package:petdiary/core/database/tables/pets.dart';
import 'package:petdiary/core/database/tables/procedure_categories.dart';
import 'package:petdiary/core/database/tables/procedure_occurrences.dart';
import 'package:petdiary/core/database/tables/procedures.dart';
import 'package:petdiary/core/database/tables/weight_entries.dart';
import 'package:petdiary/core/domain/local_date.dart';

part 'app_database.g.dart';

/// Идентификатор формата файла PetDiary (`PDRY`) для `PRAGMA application_id`.
const appDatabaseApplicationId = 0x50445259;

/// Текущая версия схемы БД; используется backup-валидацией.
const appDatabaseSchemaVersion = 4;

/// Локальная SQLite-база дневника питомца (Drift).
@DriftDatabase(
  tables: [
    Pets,
    DiaryEntries,
    Notifications,
    AppSettings,
    HealthRecords,
    WeightEntries,
    FeedingPlans,
    Documents,
    ProcedureCategories,
    Procedures,
    ProcedureOccurrences,
  ],
  daos: [
    PetsDao,
    DiaryDao,
    NotificationsDao,
    SettingsDao,
    HealthDao,
    WeightDao,
    FeedingDao,
    DocumentsDao,
    ProcedureCategoriesDao,
    ProceduresDao,
    ProcedureOccurrencesDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase({required QueryExecutor executor, DateTime Function()? now})
    : _now = now ?? _utcNow,
      super(executor);

  final DateTime Function() _now;

  /// Текущий UTC-момент для timestamps записи.
  DateTime clock() => _now().toUtc();

  @override
  int get schemaVersion => appDatabaseSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement(
        'PRAGMA application_id = $appDatabaseApplicationId',
      );
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // v2: расширенный профиль, ветпаспорт, вес, кормление, документы.
        await m.addColumn(pets, pets.sex);
        await m.addColumn(pets, pets.chipNumber);
        await m.addColumn(pets, pets.vetPassportNumber);
        await m.addColumn(pets, pets.color);
        await m.addColumn(pets, pets.sterilized);
        await m.addColumn(pets, pets.allergies);
        await m.addColumn(pets, pets.chronicDiseases);
        await m.addColumn(pets, pets.feedingNotes);
        await m.addColumn(pets, pets.ownerContact);
        await m.addColumn(pets, pets.vetContact);
        await m.addColumn(pets, pets.birthWeightGrams);
        await m.addColumn(pets, pets.targetWeightGrams);
        await m.addColumn(pets, pets.photoPath);
        await m.createTable(healthRecords);
        await m.create(healthRecordsPetNext);
        await m.createTable(weightEntries);
        await m.create(weightEntriesPetDate);
        await m.createTable(feedingPlans);
        await m.create(feedingPlansPet);
        await m.createTable(documents);
        await m.create(documentsPetDate);
      }
      if (from < 3) {
        // v3: периодические процедуры заменяют старые напоминания.
        await customStatement('DROP TABLE IF EXISTS reminders');
        await m.createTable(procedureCategories);
        await m.createTable(procedures);
        await m.create(proceduresCategory);
        await m.create(proceduresPet);
        await m.createTable(procedureOccurrences);
        await m.create(procedureOccurrencesUnique);
        await m.create(procedureOccurrencesScheduled);
      }
      if (from < 4) {
        // v4: промеры питомца (рост, грудь, шея, длина спины).
        await m.addColumn(pets, pets.heightCm);
        await m.addColumn(pets, pets.chestCm);
        await m.addColumn(pets, pets.neckCm);
        await m.addColumn(pets, pets.backLengthCm);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  static DateTime _utcNow() => DateTime.now().toUtc();
}
