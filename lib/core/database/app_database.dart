import 'package:drift/drift.dart';
import 'package:petdiary/core/database/converters/local_date_converter.dart';
import 'package:petdiary/core/database/converters/utc_timestamp_converter.dart';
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
import 'package:petdiary/core/database/tables/app_settings.dart';
import 'package:petdiary/core/database/tables/attachments.dart';
import 'package:petdiary/core/database/tables/diary_entries.dart';
import 'package:petdiary/core/database/tables/documents.dart';
import 'package:petdiary/core/database/tables/feeding_plans.dart';
import 'package:petdiary/core/database/tables/health_records.dart';
import 'package:petdiary/core/database/tables/medicines.dart';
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
const appDatabaseSchemaVersion = 8;

/// Локальная SQLite-база дневника питомца (Drift).
@DriftDatabase(
  tables: [
    Pets,
    DiaryEntries,
    Notifications,
    AppSettings,
    Attachments,
    HealthRecords,
    WeightEntries,
    FeedingPlans,
    Documents,
    ProcedureCategories,
    Procedures,
    ProcedureOccurrences,
    Medicines,
  ],
  daos: [
    PetsDao,
    DiaryDao,
    NotificationsDao,
    AttachmentsDao,
    SettingsDao,
    HealthDao,
    WeightDao,
    FeedingDao,
    DocumentsDao,
    ProcedureCategoriesDao,
    ProceduresDao,
    ProcedureOccurrencesDao,
    MedicinesDao,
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
      await _seedSystemCategories();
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
      if (from < 5) {
        // v5: вложения в БД, предустановленные категории и поля процедур/кормления.
        // Таблицы, созданные шагом from < 3/from < 2, уже имеют актуальную
        // схему v5, поэтому колонки добавляем только при их отсутствии.
        await m.createTable(attachments);
        await _addColumnIfMissing(
          m,
          procedureCategories,
          procedureCategories.kind,
        );
        await _addColumnIfMissing(
          m,
          procedureCategories,
          procedureCategories.systemKey,
        );
        await _addColumnIfMissing(m, procedures, procedures.showOnHome);
        await _addColumnIfMissing(
          m,
          procedureOccurrences,
          procedureOccurrences.durationMinutes,
        );
        await _addColumnIfMissing(
          m,
          procedureOccurrences,
          procedureOccurrences.amountGrams,
        );
        await _addColumnIfMissing(m, diaryEntries, diaryEntries.amountGrams);
        await _addColumnIfMissing(m, feedingPlans, feedingPlans.mealsPerDay);
        await _addColumnIfMissing(
          m,
          feedingPlans,
          feedingPlans.portionGramsJson,
        );
        await customStatement(
          "UPDATE procedure_categories SET kind = 'other' WHERE kind IS NULL",
        );
        await _seedSystemCategories();
      }
      if (from < 6) {
        // v6: справочник лекарств, привязка записи дневника к лекарству и
        // системная категория «Здоровье».
        await m.createTable(medicines);
        await _addColumnIfMissing(m, diaryEntries, diaryEntries.medicineId);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS diary_entries_medicine '
          'ON diary_entries (medicine_id)',
        );
        await _seedSystemCategories();
      }
      if (from < 7) {
        // v7: лекарство в процедуре, привязка записи дневника к процедуре,
        // привязка legacy-процедур без питомца к первому питомцу.
        await _addColumnIfMissing(m, procedures, procedures.medicineId);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS procedures_medicine '
          'ON procedures (medicine_id)',
        );
        await _addColumnIfMissing(m, diaryEntries, diaryEntries.procedureId);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS diary_entries_procedure '
          'ON diary_entries (procedure_id)',
        );
        await customStatement(
          'UPDATE procedures SET pet_id = (SELECT MIN(id) FROM pets) '
          'WHERE pet_id IS NULL AND EXISTS (SELECT 1 FROM pets)',
        );
      }
      if (from < 8) {
        // v8: подкатегория процедуры здоровья (прививка, обработка и т.п.) и
        // очистка процедур без питомца (после перехода экранов на строгий
        // фильтр по активному питомцу они не должны оставаться сиротами).
        await _addColumnIfMissing(m, procedures, procedures.healthKind);
        await customStatement(
          'UPDATE procedures SET pet_id = (SELECT MIN(id) FROM pets) '
          'WHERE pet_id IS NULL AND EXISTS (SELECT 1 FROM pets)',
        );
        await customStatement(
          'DELETE FROM procedure_occurrences WHERE procedure_id IN '
          '(SELECT id FROM procedures WHERE pet_id IS NULL)',
        );
        await customStatement('DELETE FROM procedures WHERE pet_id IS NULL');
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> _addColumnIfMissing(
    Migrator m,
    TableInfo table,
    GeneratedColumn column,
  ) async {
    final info = await customSelect(
      'PRAGMA table_info("${table.actualTableName}")',
    ).get();
    final exists = info.any((row) => row.read<String>('name') == column.name);
    if (!exists) {
      await m.addColumn(table, column);
    }
  }

  /// Предустановленные категории «Прогулка», «Кормление» и «Здоровье».
  Future<void> _seedSystemCategories() async {
    final rows = await select(procedureCategories).get();
    final keys = {
      for (final row in rows)
        if (row.systemKey != null) row.systemKey!,
    };
    final now = clock();
    final defaults = [
      ('walk', 'Прогулка', '🦮', 'walk'),
      ('feeding', 'Кормление', '🍖', 'feeding'),
      ('health', 'Здоровье', 'stethoscope', 'other'),
    ];
    for (final (key, name, emoji, kind) in defaults) {
      if (keys.contains(key)) continue;
      await into(procedureCategories).insert(
        ProcedureCategoriesCompanion.insert(
          name: name,
          emoji: Value(emoji),
          kind: Value(kind),
          systemKey: Value(key),
          createdAt: now,
          updatedAt: now,
        ),
      );
    }
  }

  static DateTime _utcNow() => DateTime.now().toUtc();
}
