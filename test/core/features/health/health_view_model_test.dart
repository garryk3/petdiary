import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/data/health_record_repository_impl.dart';
import 'package:petdiary/core/features/health/data/medicine_repository_impl.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/health/ui/health_view_model.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/procedures/data/procedure_category_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_occurrence_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_repository_impl.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';

Future<void> _waitFor(bool Function() predicate) async {
  final deadline = DateTime.now().add(const Duration(seconds: 2));
  while (!predicate()) {
    if (DateTime.now().isAfter(deadline)) {
      fail('Условие не выполнилось за отведённое время');
    }
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

void main() {
  late AppDatabase db;
  late PetRepository petRepository;
  late DiaryEntryRepository diaryRepository;
  late HealthRecordRepository healthRepository;
  late MedicineRepository medicineRepository;
  late ProcedureCategoryRepository categoryRepository;
  late ProcedureRepository procedureRepository;
  late ProcedureOccurrenceRepository occurrenceRepository;
  late ActivePetController activePet;
  late HealthViewModel vm;
  final now = DateTime(2026, 12, 30, 12);

  setUp(() {
    db = AppDatabase(executor: NativeDatabase.memory());
    petRepository = PetRepositoryImpl(
      pets: db.petsDao,
      diary: db.diaryDao,
      health: db.healthDao,
      weights: db.weightDao,
      feeding: db.feedingDao,
      documents: db.documentsDao,
      db: db,
    );
    diaryRepository = DiaryEntryRepositoryImpl(dao: db.diaryDao, db: db);
    healthRepository = HealthRecordRepositoryImpl(dao: db.healthDao, db: db);
    medicineRepository = MedicineRepositoryImpl(
      medicines: db.medicinesDao,
      diary: db.diaryDao,
      db: db,
    );
    categoryRepository = ProcedureCategoryRepositoryImpl(
      categories: db.procedureCategoriesDao,
      procedures: db.proceduresDao,
      db: db,
    );
    procedureRepository = ProcedureRepositoryImpl(
      dao: db.proceduresDao,
      occurrences: db.procedureOccurrencesDao,
      db: db,
    );
    occurrenceRepository = ProcedureOccurrenceRepositoryImpl(
      dao: db.procedureOccurrencesDao,
      db: db,
    );
    activePet = ActivePetController(repository: petRepository);
    vm = HealthViewModel(
      occurrenceRepository: occurrenceRepository,
      procedureRepository: procedureRepository,
      categoryRepository: categoryRepository,
      healthRepository: healthRepository,
      diaryRepository: diaryRepository,
      medicineRepository: medicineRepository,
      activePet: activePet,
      clock: () => now,
    );
  });

  tearDown(() async {
    vm.dispose();
    activePet.dispose();
    await db.close();
  });

  test('здоровье: процедуры без дублей, ветпаспорт, лекарства, симптомы и визиты активного питомца', () async {
    final petA = await petRepository.create(
      name: 'Рекс',
      breed: '',
      weightGrams: 12000,
      notes: '',
      emoji: '🐶',
      allergies: 'Курица',
      chronicDiseases: 'Диабет',
    );
    final petB = await petRepository.create(
      name: 'Бим',
      breed: '',
      weightGrams: 8000,
      notes: '',
      emoji: '🐕',
    );
    final categories = await categoryRepository.getAll();
    final healthCategory = categories.firstWhere((c) => c.isHealth);
    final otherCategory = categories.firstWhere((c) => c.systemKey == 'walk');
    final healthProcedureId = await procedureRepository.create(
      ProcedureDraft(
        categoryId: healthCategory.id,
        petId: petA,
        title: 'Витамины',
        scheduleType: ProcedureScheduleType.daily,
        times: const [ClockTime(10, 0)],
        startDate: const LocalDate(2026, 12, 30),
      ),
    );
    final walkProcedureId = await procedureRepository.create(
      ProcedureDraft(
        categoryId: otherCategory.id,
        petId: petA,
        title: 'Прогулка',
        scheduleType: ProcedureScheduleType.daily,
        times: const [ClockTime(8, 0)],
        startDate: const LocalDate(2026, 12, 30),
      ),
    );
    final otherPetHealthId = await procedureRepository.create(
      ProcedureDraft(
        categoryId: healthCategory.id,
        petId: petB,
        title: 'Витамины B',
        scheduleType: ProcedureScheduleType.daily,
        times: const [ClockTime(9, 0)],
        startDate: const LocalDate(2026, 12, 30),
      ),
    );
    Future<void> addOccurrence(
      int procedureId,
      LocalDate date,
      int hour,
    ) async {
      await occurrenceRepository.insertIfAbsent(
        procedureId: procedureId,
        scheduledAt: DateTime(date.year, date.month, date.day, hour).toUtc(),
        dueDate: date,
        slotIndex: 0,
      );
    }

    // Повторяющаяся процедура: два будущих вхождения — показываем одно.
    await addOccurrence(healthProcedureId, const LocalDate(2026, 12, 30), 15);
    await addOccurrence(healthProcedureId, const LocalDate(2026, 12, 31), 15);
    await addOccurrence(walkProcedureId, const LocalDate(2026, 12, 31), 8);
    await addOccurrence(otherPetHealthId, const LocalDate(2026, 12, 31), 9);
    // Процедура здоровья с интервалом >60 дней (следующий заход далеко за
    // горизонтом планировщика +60) должна оставаться в «Ближайших».
    final longIntervalProcedureId = await procedureRepository.create(
      ProcedureDraft(
        categoryId: healthCategory.id,
        petId: petA,
        title: 'Глистогонка',
        scheduleType: ProcedureScheduleType.interval,
        intervalValue: 3,
        intervalUnit: ProcedureIntervalUnit.months,
        intervalAnchor: ProcedureIntervalAnchor.fixed,
        times: const [ClockTime(10, 0)],
        startDate: const LocalDate(2026, 12, 30),
      ),
    );
    await addOccurrence(
      longIntervalProcedureId,
      const LocalDate(2027, 3, 30),
      10,
    );

    await healthRepository.create(
      petId: petA,
      kind: HealthRecordKind.vaccination,
      title: 'Прививка',
      performedOn: const LocalDate(2026, 12, 1),
      nextDate: const LocalDate(2026, 12, 31),
    );
    await healthRepository.create(
      petId: petA,
      kind: HealthRecordKind.checkup,
      title: 'Осмотр',
      performedOn: const LocalDate(2026, 12, 1),
    );
    await healthRepository.create(
      petId: petA,
      kind: HealthRecordKind.deworming,
      title: 'Обработка',
      performedOn: const LocalDate(2026, 12, 22),
      nextDate: const LocalDate(2027, 1, 10),
    );
    await healthRepository.create(
      petId: petB,
      kind: HealthRecordKind.vaccination,
      title: 'Чужая прививка',
      performedOn: const LocalDate(2026, 12, 1),
    );

    final medicineId = await medicineRepository.create(
      name: 'Антигистамин',
      description: '',
    );
    await diaryRepository.create(
      petId: petA,
      kind: DiaryEntryKind.medication,
      title: 'Приём',
      notes: 'утро',
      medicineId: medicineId,
      occurredAt: DateTime(2026, 12, 30, 9),
    );
    await diaryRepository.create(
      petId: petA,
      kind: DiaryEntryKind.symptom,
      title: 'Кашель',
      notes: '',
      occurredAt: DateTime(2026, 12, 29, 9),
    );
    await diaryRepository.create(
      petId: petA,
      kind: DiaryEntryKind.vet,
      title: 'Клиника',
      notes: '',
      occurredAt: DateTime(2026, 12, 28, 9),
    );
    await diaryRepository.create(
      petId: petA,
      kind: DiaryEntryKind.note,
      title: 'Заметка',
      notes: '',
      occurredAt: DateTime(2026, 12, 27, 9),
    );
    await diaryRepository.create(
      petId: petB,
      kind: DiaryEntryKind.symptom,
      title: 'Чужой симптом',
      notes: '',
      occurredAt: DateTime(2026, 12, 29, 10),
    );

    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.activePetId == petA &&
          vm.occurrences.value.length == 5 &&
          vm.entries.value.length == 5,
    );

    final upcoming = vm.upcomingHealthProcedures;
    expect(upcoming, hasLength(2));
    expect(upcoming.map((item) => item.procedure.title), [
      'Витамины',
      'Глистогонка',
    ]);
    expect(
      upcoming.first.occurrence.scheduledAt.toLocal(),
      DateTime(2026, 12, 30, 15),
    );
    expect(
      upcoming.last.occurrence.scheduledAt.toLocal(),
      DateTime(2027, 3, 30, 10),
    );

    final records = vm.healthRecordsForActivePet;
    expect(records.map((record) => record.title), [
      'Прививка',
      'Обработка',
      'Осмотр',
    ]);
    expect(records.first.statusOn(vm.today), HealthStatus.dueSoon);
    expect(records[1].statusOn(vm.today), HealthStatus.upcoming);
    expect(records.last.statusOn(vm.today), HealthStatus.done);

    expect(vm.activePetValue?.allergies, 'Курица');
    expect(vm.activePetValue?.chronicDiseases, 'Диабет');

    expect(vm.recentMedicationEntries, hasLength(1));
    final medEntry = vm.recentMedicationEntries.single;
    expect(vm.medicineNameFor(medEntry), 'Антигистамин');
    expect(medEntry.notes, 'утро');

    expect(vm.recentSymptomVetEntries.map((entry) => entry.title), [
      'Кашель',
      'Клиника',
    ]);

    // Нет активного питомца — пустые выборки не падают.
    activePet.select(petB);
    await _waitFor(() => vm.activePetId == petB);
    expect(vm.upcomingHealthProcedures, hasLength(1));
    expect(vm.upcomingHealthProcedures.single.procedure.title, 'Витамины B');
    expect(vm.recentSymptomVetEntries.map((entry) => entry.title), [
      'Чужой симптом',
    ]);
    expect(vm.recentMedicationEntries, isEmpty);
  });
}
