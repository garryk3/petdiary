import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/health/data/medicine_repository_impl.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_category_repository_impl.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';

void main() {
  late AppDatabase db;
  late MedicineRepository medicines;
  late ProcedureCategoryRepository categories;

  setUp(() {
    db = AppDatabase(executor: NativeDatabase.memory());
    medicines = MedicineRepositoryImpl(
      medicines: db.medicinesDao,
      diary: db.diaryDao,
      db: db,
    );
    categories = ProcedureCategoryRepositoryImpl(
      categories: db.procedureCategoriesDao,
      procedures: db.proceduresDao,
      db: db,
    );
  });

  tearDown(() => db.close());

  test('CRUD справочника лекарств и запрет удаления используемого', () async {
    final id = await medicines.create(
      name: 'Антигельминтик',
      description: '1 раз в 3 месяца',
    );
    final created = await medicines.findById(id);
    expect(created?.name, 'Антигельминтик');
    expect(created?.description, '1 раз в 3 месяца');
    expect((await medicines.getAll()).map((m) => m.name), ['Антигельминтик']);

    await medicines.update(
      created!.copyWith(name: 'Антигельминтик плюс', description: 'новая'),
    );
    final updated = await medicines.findById(id);
    expect(updated?.name, 'Антигельминтик плюс');
    expect(updated?.description, 'новая');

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
    final petId = await pets.create(
      name: 'Рекс',
      breed: '',
      weightGrams: 12000,
      notes: '',
      emoji: '🐶',
    );
    final entryId = await diary.create(
      petId: petId,
      kind: DiaryEntryKind.medication,
      title: 'Таблетка',
      notes: '',
      medicineId: id,
      occurredAt: DateTime.utc(2026, 12, 30, 9),
    );
    final entry = (await diary.watchAll().first).single;
    expect(entry.medicineId, id);

    await expectLater(
      medicines.delete(id),
      throwsA(isA<MedicineInUseException>()),
    );
    await diary.delete(entryId);
    await medicines.delete(id);
    expect(await medicines.getAll(), isEmpty);

    // Лекарство, указанное в процедуре, тоже нельзя удалить.
    final usedId = await medicines.create(name: 'Вакцина', description: '');
    final healthCategory = (await categories.getAll()).firstWhere(
      (category) => category.isHealth,
    );
    await db.proceduresDao.insertOne(
      ProceduresCompanion.insert(
        categoryId: healthCategory.id,
        petId: Value(petId),
        medicineId: Value(usedId),
        title: 'Вакцинация',
        scheduleType: 'daily',
        timesJson: const Value('["09:00"]'),
        startDate: LocalDate.fromDateTime(DateTime(2026, 12, 30)),
        createdAt: DateTime.utc(2026, 12, 30),
        updatedAt: DateTime.utc(2026, 12, 30),
      ),
    );
    await expectLater(
      medicines.delete(usedId),
      throwsA(isA<MedicineInUseException>()),
    );
  });

  test(
    'системная категория «Здоровье» создана и защищена от удаления',
    () async {
      final all = await categories.getAll();
      final health = all.firstWhere(
        (category) => category.systemKey == 'health',
      );
      expect(health.name, 'Здоровье');
      expect(health.iconKey, 'stethoscope');
      expect(health.kind, ProcedureCategoryKind.other);
      expect(health.isHealth, isTrue);
      expect(health.isSystem, isTrue);
      expect(
        all.map((category) => category.systemKey),
        containsAll(['walk', 'feeding', 'health']),
      );
      await expectLater(
        categories.delete(health.id),
        throwsA(isA<ProcedureCategorySystemException>()),
      );
    },
  );
}
