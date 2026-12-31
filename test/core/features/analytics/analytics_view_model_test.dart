import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/analytics/ui/analytics_view_model.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/feeding/data/feeding_repository_impl.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/health/data/health_record_repository_impl.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/procedures/data/procedure_category_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_occurrence_repository_impl.dart';
import 'package:petdiary/core/features/procedures/data/procedure_repository_impl.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/weight/data/weight_repository_impl.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';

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
  late WeightRepository weightRepository;
  late FeedingRepository feedingRepository;
  late ProcedureCategoryRepository categoryRepository;
  late ProcedureRepository procedureRepository;
  late ProcedureOccurrenceRepository occurrenceRepository;
  late ActivePetController activePet;
  late AnalyticsViewModel vm;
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
    weightRepository = WeightRepositoryImpl(dao: db.weightDao, db: db);
    feedingRepository = FeedingRepositoryImpl(dao: db.feedingDao, db: db);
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
    vm = AnalyticsViewModel(
      diaryRepository: diaryRepository,
      activePet: activePet,
      healthRepository: healthRepository,
      weightRepository: weightRepository,
      feedingRepository: feedingRepository,
      occurrenceRepository: occurrenceRepository,
      procedureRepository: procedureRepository,
      clock: () => now,
    );
  });

  tearDown(() async {
    vm.dispose();
    activePet.dispose();
    await db.close();
  });

  Future<int> createPet(
    String name, {
    int? weightGrams,
    int? targetWeightGrams,
  }) => petRepository.create(
    name: name,
    breed: '',
    weightGrams: weightGrams,
    targetWeightGrams: targetWeightGrams,
    notes: '',
    emoji: '🐶',
  );

  Future<void> addEntry({
    required int petId,
    required DiaryEntryKind kind,
    required DateTime occurredAt,
    int? durationMinutes,
    int? amountGrams,
  }) => diaryRepository.create(
    petId: petId,
    kind: kind,
    title: kind.name,
    notes: '',
    durationMinutes: durationMinutes,
    amountGrams: amountGrams,
    occurredAt: occurredAt,
  );

  test('метрики считаются по активному питомцу и периоду', () async {
    final petA = await createPet('Рекс');
    final petB = await createPet('Бим');

    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.walk,
      occurredAt: DateTime(2026, 12, 30, 9),
      durationMinutes: 30,
    );
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.walk,
      occurredAt: DateTime(2026, 12, 29, 8),
      durationMinutes: 50,
    );
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.walk,
      occurredAt: DateTime(2026, 12, 29, 19),
      durationMinutes: 40,
    );
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.feeding,
      occurredAt: DateTime(2026, 12, 28, 9),
      amountGrams: 120,
    );
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.feeding,
      occurredAt: DateTime(2026, 12, 27, 9),
      amountGrams: 180,
    );
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.walk,
      occurredAt: DateTime(2026, 12, 15, 9),
      durationMinutes: 20,
    );
    await addEntry(
      petId: petA,
      kind: DiaryEntryKind.feeding,
      occurredAt: DateTime(2026, 12, 15, 10),
      amountGrams: 300,
    );
    await addEntry(
      petId: petB,
      kind: DiaryEntryKind.walk,
      occurredAt: DateTime(2026, 12, 30, 9),
      durationMinutes: 999,
    );
    await addEntry(
      petId: petB,
      kind: DiaryEntryKind.feeding,
      occurredAt: DateTime(2026, 12, 30, 10),
      amountGrams: 999,
    );

    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.activePetId == petA &&
          vm.entries.value.length == 9,
    );

    // Неделя: 24–30 декабря.
    expect(vm.filteredEntries, hasLength(5));
    expect(vm.countKind(DiaryEntryKind.walk), 3);
    expect(vm.countKind(DiaryEntryKind.feeding), 2);
    expect(vm.byKind, {DiaryEntryKind.walk: 3, DiaryEntryKind.feeding: 2});
    expect(vm.avgWalksPerDay, closeTo(3 / 7, 0.0001));
    expect(vm.avgWalkDuration, closeTo(40, 0.0001));
    expect(vm.avgFoodPerDay, closeTo(300 / 2, 0.0001));
    expect(vm.avgFeedingsPerDay, closeTo(2 / 2, 0.0001));
    expect(vm.bestWeekday, DateTime.tuesday);
    expect(vm.diaryRegularityPercent, 57);
    expect(vm.periodDays, 7);

    // Месяц: 1–30 декабря.
    vm.setPeriod(AnalyticsPeriod.month);
    expect(vm.filteredEntries, hasLength(7));
    expect(vm.avgWalksPerDay, closeTo(4 / 30, 0.0001));
    expect(vm.avgWalkDuration, closeTo(35, 0.0001));
    expect(vm.avgFoodPerDay, closeTo(600 / 3, 0.0001));
    expect(vm.avgFeedingsPerDay, closeTo(3 / 3, 0.0001));
    expect(vm.diaryRegularityPercent, 17);
    expect(vm.periodDays, 30);

    // Всё время: с 15 по 30 декабря = 16 дней.
    vm.setPeriod(AnalyticsPeriod.all);
    expect(vm.filteredEntries, hasLength(7));
    expect(vm.periodDays, 16);
    expect(vm.avgWalksPerDay, closeTo(4 / 16, 0.0001));
    expect(vm.avgFoodPerDay, closeTo(600 / 3, 0.0001));
    expect(vm.diaryRegularityPercent, 31);

    // Переключение на второго питомца полностью меняет метрики.
    activePet.select(petB);
    await _waitFor(() => vm.activePetId == petB);
    vm.setPeriod(AnalyticsPeriod.week);
    expect(vm.filteredEntries, hasLength(2));
    expect(vm.avgWalksPerDay, closeTo(1 / 7, 0.0001));
    expect(vm.avgWalkDuration, 999);
    expect(vm.avgFoodPerDay, 999);
    expect(vm.avgFeedingsPerDay, 1);
    expect(vm.diaryRegularityPercent, 14);
  });

  test(
    '50 г за один день недельного периода — это 50 г/день, а не 7',
    () async {
      final petId = await createPet('Рекс');
      await addEntry(
        petId: petId,
        kind: DiaryEntryKind.feeding,
        occurredAt: DateTime(2026, 12, 30, 9),
        amountGrams: 50,
      );
      vm.init();
      await _waitFor(
        () =>
            !vm.loading.value &&
            vm.activePetId == petId &&
            vm.entries.value.length == 1,
      );

      expect(vm.avgFoodPerDay, 50);
      expect(vm.avgFeedingsPerDay, 1);
      expect(vm.periodDays, 7);
    },
  );

  test('график веса использует всю историю независимо от периода', () async {
    final petId = await createPet('Рекс');
    await weightRepository.create(
      petId: petId,
      measuredOn: const LocalDate(2026, 12, 1),
      weightGrams: 12000,
      note: '',
    );
    await weightRepository.create(
      petId: petId,
      measuredOn: const LocalDate(2026, 12, 10),
      weightGrams: 12100,
      note: '',
    );
    await weightRepository.create(
      petId: petId,
      measuredOn: const LocalDate(2026, 12, 20),
      weightGrams: 12200,
      note: '',
    );

    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.activePetId == petId &&
          vm.allWeights.length == 3,
    );

    expect(vm.allWeights.map((entry) => entry.weightGrams), [
      12000,
      12100,
      12200,
    ]);
    vm.setPeriod(AnalyticsPeriod.week);
    expect(vm.filteredWeights, isEmpty);
    expect(vm.allWeights, hasLength(3));
    vm.setPeriod(AnalyticsPeriod.month);
    expect(vm.filteredWeights, hasLength(3));
  });

  test(
    'график веса агрегирует по дням/месяцам/годам и имеет fallback',
    () async {
      final petId = await createPet('Рекс');
      await weightRepository.create(
        petId: petId,
        measuredOn: const LocalDate(2024, 3, 1),
        weightGrams: 10000,
        note: '',
      );
      await weightRepository.create(
        petId: petId,
        measuredOn: const LocalDate(2024, 9, 1),
        weightGrams: 11000,
        note: '',
      );
      await weightRepository.create(
        petId: petId,
        measuredOn: const LocalDate(2026, 12, 1),
        weightGrams: 12000,
        note: '',
      );
      vm.init();
      await _waitFor(
        () =>
            !vm.loading.value &&
            vm.activePetId == petId &&
            vm.allWeights.length == 3,
      );

      // Неделя: взвешиваний в периоде нет — fallback на всю историю по годам.
      vm.setPeriod(AnalyticsPeriod.week);
      expect(vm.weightChartUsesFullHistoryFallback, isTrue);
      expect(vm.weightChartHasEnoughData, isTrue);
      expect(vm.weightChartData.granularity.name, 'year');
      expect(vm.weightChartData.points, hasLength(2));
      expect(vm.weightChartData.measurementCount, 3);

      // Всё время: история охватывает больше 730 дней — по годам.
      vm.setPeriod(AnalyticsPeriod.all);
      expect(vm.weightChartUsesFullHistoryFallback, isFalse);
      expect(vm.weightChartData.granularity.name, 'year');
      expect(vm.weightChartData.points.map((point) => point.bucketStart), [
        const LocalDate(2024, 1, 1),
        const LocalDate(2026, 1, 1),
      ]);

      // Два взвешивания в одном месяце — одна корзина месяца.
      await weightRepository.create(
        petId: petId,
        measuredOn: const LocalDate(2026, 12, 20),
        weightGrams: 12100,
        note: '',
      );
      vm.setPeriod(AnalyticsPeriod.month);
      await _waitFor(() => vm.filteredWeights.length == 2);
      expect(vm.weightChartData.granularity.name, 'day');
      expect(
        vm.weightChartData.points.map((point) => point.entry.weightGrams),
        [12000, 12100],
      );
    },
  );

  test('динамика прогулок и кормления считается по реальным дням', () async {
    final petId = await createPet('Рекс');
    await addEntry(
      petId: petId,
      kind: DiaryEntryKind.walk,
      occurredAt: DateTime(2026, 12, 29, 8),
      durationMinutes: 20,
    );
    await addEntry(
      petId: petId,
      kind: DiaryEntryKind.walk,
      occurredAt: DateTime(2026, 12, 29, 19),
      durationMinutes: 30,
    );
    await addEntry(
      petId: petId,
      kind: DiaryEntryKind.walk,
      occurredAt: DateTime(2026, 12, 30, 9),
      durationMinutes: 45,
    );
    await addEntry(
      petId: petId,
      kind: DiaryEntryKind.walk,
      occurredAt: DateTime(2026, 12, 28, 9),
      durationMinutes: 0,
    );
    await addEntry(
      petId: petId,
      kind: DiaryEntryKind.feeding,
      occurredAt: DateTime(2026, 12, 28, 9),
      amountGrams: 120,
    );
    await addEntry(
      petId: petId,
      kind: DiaryEntryKind.feeding,
      occurredAt: DateTime(2026, 12, 30, 18),
      amountGrams: 80,
    );
    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.activePetId == petId &&
          vm.entries.value.length == 6,
    );
    vm.setPeriod(AnalyticsPeriod.week);

    final walks = vm.walkDurationTrend;
    expect(walks.granularity.name, 'day');
    expect(walks.hasEnoughData, isTrue);
    expect(
      walks.points.map((point) => (point.bucketStart, point.value)).toList(),
      [
        (const LocalDate(2026, 12, 29), 50),
        (const LocalDate(2026, 12, 30), 45),
      ],
    );
    final food = vm.foodAmountTrend;
    expect(food.hasEnoughData, isTrue);
    expect(
      food.points.map((point) => (point.bucketStart, point.value)).toList(),
      [
        (const LocalDate(2026, 12, 28), 120),
        (const LocalDate(2026, 12, 30), 80),
      ],
    );
  });

  test('вес берётся из профиля, если взвешиваний ещё нет', () async {
    final petId = await createPet(
      'Рекс',
      weightGrams: 12000,
      targetWeightGrams: 10000,
    );
    vm.init();
    await _waitFor(() => !vm.loading.value && vm.activePetId == petId);

    expect(vm.filteredWeights, isEmpty);
    expect(vm.latestWeightGrams, 12000);
    expect(vm.weightDiffGrams, 2000);
    expect(vm.weightGoalStatus, WeightGoalStatus.above);

    await petRepository.update(
      (await petRepository.findById(petId))!
          .copyWith(clearWeight: true, clearTargetWeight: true),
    );
    await _waitFor(() => vm.latestWeightGrams == null);
    expect(vm.weightGoalStatus, WeightGoalStatus.unknown);
    expect(vm.weightDiffGrams, isNull);
  });

  test('вес, цель, вакцинации, пропущенные и ближайшие процедуры', () async {
    final petA = await createPet(
      'Рекс',
      weightGrams: 13000,
      targetWeightGrams: 10000,
    );
    final petB = await createPet(
      'Бим',
      weightGrams: 8000,
      targetWeightGrams: 10000,
    );

    await weightRepository.create(
      petId: petA,
      measuredOn: const LocalDate(2026, 12, 25),
      weightGrams: 12000,
      note: '',
    );
    await weightRepository.create(
      petId: petA,
      measuredOn: const LocalDate(2026, 12, 29),
      weightGrams: 13000,
      note: '',
    );
    await weightRepository.create(
      petId: petB,
      measuredOn: const LocalDate(2026, 12, 29),
      weightGrams: 8000,
      note: '',
    );

    await healthRepository.create(
      petId: petA,
      kind: HealthRecordKind.vaccination,
      title: 'Старая вакцинация',
      performedOn: const LocalDate(2026, 1, 1),
      nextDate: const LocalDate(2026, 12, 20),
    );
    await healthRepository.create(
      petId: petA,
      kind: HealthRecordKind.vaccination,
      title: 'Вакцинация',
      performedOn: const LocalDate(2026, 6, 1),
      nextDate: const LocalDate(2027, 1, 15),
    );
    await healthRepository.create(
      petId: petA,
      kind: HealthRecordKind.checkup,
      title: 'Осмотр',
      performedOn: const LocalDate(2026, 6, 1),
      nextDate: const LocalDate(2026, 12, 31),
    );
    await healthRepository.create(
      petId: petB,
      kind: HealthRecordKind.vaccination,
      title: 'Вакцинация',
      performedOn: const LocalDate(2026, 6, 1),
      nextDate: const LocalDate(2026, 12, 31),
    );

    await feedingRepository.save(
      petId: petA,
      foodKind: FeedingFoodKind.dry,
      brand: 'Корм A',
      activityLevel: FeedingActivityLevel.normal,
      mealsPerDay: 3,
      portionGrams: const [120, 80, 100],
      notes: '',
    );
    await feedingRepository.save(
      petId: petB,
      foodKind: FeedingFoodKind.dry,
      brand: 'Корм B',
      activityLevel: FeedingActivityLevel.normal,
      mealsPerDay: 5,
      notes: '',
    );

    final categoryId = await categoryRepository.create(
      name: 'Груминг',
      iconKey: 'scissors',
      kind: ProcedureCategoryKind.other,
    );

    Future<int> createProcedure({
      required int petId,
      required String title,
      required ClockTime time,
    }) => procedureRepository.create(
      ProcedureDraft(
        categoryId: categoryId,
        petId: petId,
        title: title,
        scheduleType: ProcedureScheduleType.daily,
        times: [time],
        startDate: const LocalDate(2026, 12, 30),
      ),
    );

    Future<void> addOccurrence({
      required int procedureId,
      required DateTime local,
      int slotIndex = 0,
    }) => occurrenceRepository.insertIfAbsent(
      procedureId: procedureId,
      scheduledAt: local.toUtc(),
      dueDate: LocalDate.fromDateTime(local),
      slotIndex: slotIndex,
    );

    final groomA = await createProcedure(
      petId: petA,
      title: 'Груминг A',
      time: const ClockTime(14, 0),
    );
    await addOccurrence(procedureId: groomA, local: DateTime(2026, 12, 30, 14));
    await addOccurrence(procedureId: groomA, local: DateTime(2026, 12, 31, 14));

    final washB = await createProcedure(
      petId: petB,
      title: 'Купание B',
      time: const ClockTime(18, 0),
    );
    await addOccurrence(procedureId: washB, local: DateTime(2026, 12, 30, 18));

    final skipA = await createProcedure(
      petId: petA,
      title: 'Чесать A',
      time: const ClockTime(8, 0),
    );
    await addOccurrence(procedureId: skipA, local: DateTime(2026, 12, 30, 8));
    final skipAOcc = (await occurrenceRepository.forProcedure(skipA)).single;
    await occurrenceRepository.markStatus(
      skipAOcc.id,
      ProcedureOccurrenceStatus.skipped,
    );

    final skipB = await createProcedure(
      petId: petB,
      title: 'Чесать B',
      time: const ClockTime(8, 0),
    );
    await addOccurrence(procedureId: skipB, local: DateTime(2026, 12, 30, 8));
    final skipBOcc = (await occurrenceRepository.forProcedure(skipB)).single;
    await occurrenceRepository.markStatus(
      skipBOcc.id,
      ProcedureOccurrenceStatus.skipped,
    );

    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.activePetId == petA &&
          vm.procedures.value.length == 4 &&
          vm.occurrences.value.length == 5,
    );

    expect(vm.latestWeightGrams, 13000);
    expect(vm.targetWeightGrams, 10000);
    expect(vm.weightDiffGrams, 3000);
    expect(vm.weightGoalStatus, WeightGoalStatus.above);
    expect(vm.filteredWeights, hasLength(2));
    expect(vm.weightDynamicsGrams, 1000);
    expect(vm.nearestVaccination, const LocalDate(2027, 1, 15));
    expect(vm.mealsPerDay, 3);
    expect(vm.skippedProcedures, 1);
    expect(vm.nearestProcedure?.title, 'Груминг A');
    expect(vm.nearestProcedure?.scheduledAt, DateTime(2026, 12, 30, 14));

    activePet.select(petB);
    await _waitFor(() => vm.activePetId == petB);
    expect(vm.latestWeightGrams, 8000);
    expect(vm.weightDiffGrams, 2000);
    expect(vm.weightGoalStatus, WeightGoalStatus.below);
    expect(vm.weightDynamicsGrams, isNull);
    expect(vm.nearestVaccination, const LocalDate(2026, 12, 31));
    expect(vm.mealsPerDay, 5);
    expect(vm.skippedProcedures, 1);
    expect(vm.nearestProcedure?.title, 'Купание B');
    expect(vm.nearestProcedure?.scheduledAt, DateTime(2026, 12, 30, 18));

    activePet.select(petA);
    await _waitFor(() => vm.activePetId == petA);
    await weightRepository.create(
      petId: petA,
      measuredOn: const LocalDate(2026, 12, 30),
      weightGrams: 10200,
      note: '',
    );
    await _waitFor(() => vm.latestWeightGrams == 10200);
    expect(vm.weightDiffGrams, 200);
    expect(vm.weightGoalStatus, WeightGoalStatus.normal);
  });
}
