import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/documents/data/document_repository_impl.dart';
import 'package:petdiary/core/features/documents/domain/document.dart';
import 'package:petdiary/core/features/feeding/data/feeding_repository_impl.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/health/data/health_record_repository_impl.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_category_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_repository_impl.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/weight/data/weight_repository_impl.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(executor: NativeDatabase.memory());
  });

  tearDown(() => db.close());

  test(
    'application_id и версия схемы соответствуют контракту backup',
    () async {
      await db.customSelect('SELECT 1').get();
      final appId = await db.customSelect('PRAGMA application_id').getSingle();
      final version = await db.customSelect('PRAGMA user_version').getSingle();
      expect(appId.data.values.first, appDatabaseApplicationId);
      expect(version.data.values.first, appDatabaseSchemaVersion);
      expect(appDatabaseApplicationId, 0x50445259);
    },
  );

  test('удаление питомца каскадно удаляет связанные данные', () async {
    final pets = PetRepositoryImpl(
      pets: db.petsDao,
      diary: db.diaryDao,
      health: db.healthDao,
      weights: db.weightDao,
      feeding: db.feedingDao,
      documents: db.documentsDao,
      db: db,
    );
    final diary = DiaryEntryRepositoryImpl(dao: db.diaryDao, db: db);
    final health = HealthRecordRepositoryImpl(dao: db.healthDao, db: db);
    final weights = WeightRepositoryImpl(dao: db.weightDao, db: db);
    final feeding = FeedingRepositoryImpl(dao: db.feedingDao, db: db);
    final documents = DocumentRepositoryImpl(dao: db.documentsDao, db: db);

    final petId = await pets.create(
      name: 'Рекс',
      breed: 'Корги',
      birthDate: const LocalDate(2024, 5, 1),
      weightGrams: 12000,
      notes: '',
      emoji: '🐶',
    );
    await diary.create(
      petId: petId,
      kind: DiaryEntryKind.walk,
      title: 'Утро',
      notes: '',
      durationMinutes: 30,
      occurredAt: DateTime.utc(2026, 12, 29, 8),
    );
    await health.create(
      petId: petId,
      kind: HealthRecordKind.vaccination,
      title: 'Вакцинация',
      performedOn: const LocalDate(2026, 12, 29),
    );
    await weights.create(
      petId: petId,
      measuredOn: const LocalDate(2026, 12, 29),
      weightGrams: 12000,
      note: '',
    );
    await feeding.save(
      petId: petId,
      foodKind: FeedingFoodKind.dry,
      brand: 'Корм',
      caloriesPer100g: 400,
      activityLevel: FeedingActivityLevel.normal,
      notes: '',
    );
    await documents.create(
      petId: petId,
      title: 'Ветпаспорт',
      kind: DocumentKind.passport,
      documentDate: const LocalDate(2026, 12, 29),
      notes: '',
    );
    final categories = ProcedureCategoryRepositoryImpl(
      categories: db.procedureCategoriesDao,
      procedures: db.proceduresDao,
      db: db,
    );
    final procedures = ProcedureRepositoryImpl(
      dao: db.proceduresDao,
      occurrences: db.procedureOccurrencesDao,
      db: db,
    );
    final categoryId = (await categories.getAll()).first.id;
    final procedureId = await procedures.create(
      ProcedureDraft(
        categoryId: categoryId,
        petId: petId,
        title: 'Прогулка',
        scheduleType: ProcedureScheduleType.daily,
        times: const [ClockTime(8, 0)],
        startDate: const LocalDate(2026, 12, 29),
      ),
    );
    await db.procedureOccurrencesDao.insertIfAbsent(
      ProcedureOccurrencesCompanion.insert(
        procedureId: procedureId,
        scheduledAt: DateTime.utc(2026, 12, 29, 8),
        dueDate: const LocalDate(2026, 12, 29),
        slotIndex: 0,
        createdAt: DateTime.utc(2026, 12, 29, 8),
      ),
    );

    await pets.delete(petId);
    expect(await pets.getAll(), isEmpty);
    expect(await diary.watchAll().first, isEmpty);
    expect(await health.getAll(), isEmpty);
    expect(await weights.getAll(), isEmpty);
    expect(await db.feedingDao.all(), isEmpty);
    expect(await documents.getAll(), isEmpty);
    expect(await procedures.getAll(), isEmpty);
    final occurrences = await db
        .customSelect('SELECT COUNT(*) AS c FROM procedure_occurrences')
        .getSingle();
    expect(occurrences.read<int>('c'), 0);
  });
}
