import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/data/diary_entry_repository_impl.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/feeding/data/feeding_repository_impl.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_view_model.dart';
import 'package:petdiary/core/features/pets/data/pet_repository_impl.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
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
  late FeedingRepository feedingRepository;
  late WeightRepository weightRepository;
  late DiaryEntryRepository diaryRepository;
  late PetRepository petRepository;
  late ActivePetController activePet;
  final now = DateTime(2026, 12, 30, 12);

  setUp(() {
    db = AppDatabase(executor: NativeDatabase.memory());
    feedingRepository = FeedingRepositoryImpl(dao: db.feedingDao, db: db);
    weightRepository = WeightRepositoryImpl(dao: db.weightDao, db: db);
    diaryRepository = DiaryEntryRepositoryImpl(dao: db.diaryDao, db: db);
    petRepository = PetRepositoryImpl(
      pets: db.petsDao,
      diary: db.diaryDao,
      health: db.healthDao,
      weights: db.weightDao,
      feeding: db.feedingDao,
      documents: db.documentsDao,
      db: db,
    );
    activePet = ActivePetController(repository: petRepository);
  });

  tearDown(() async {
    activePet.dispose();
    await db.close();
  });

  FeedingViewModel buildViewModel() => FeedingViewModel(
    feedingRepository: feedingRepository,
    weightRepository: weightRepository,
    diaryRepository: diaryRepository,
    activePet: activePet,
    clock: () => now,
  );

  Future<int> createPet(
    String name, {
    int? weightGrams,
    LocalDate? birthDate,
  }) => petRepository.create(
    name: name,
    breed: '',
    birthDate: birthDate,
    weightGrams: weightGrams,
    notes: '',
    emoji: '🐶',
  );

  test('сохраняет число приёмов и разные размеры порций', () async {
    final petId = await createPet('Рекс');
    final vm = buildViewModel();
    vm.init();
    await _waitFor(() => !vm.loading.value && vm.selectedPetId == petId);

    final ok = await vm.save(
      foodKind: FeedingFoodKind.dry,
      brand: '  Royal Canin  ',
      caloriesRaw: '400',
      packageRaw: '2.5',
      activityLevel: FeedingActivityLevel.high,
      manualRaw: '',
      mealsRaw: '3',
      portionsRaw: const ['120', '80', '100'],
      notes: '  утро/день/вечер ',
    );
    expect(ok, isTrue);

    final plan = await feedingRepository.findByPet(petId);
    expect(plan, isNotNull);
    expect(plan!.brand, 'Royal Canin');
    expect(plan.caloriesPer100g, 400);
    expect(plan.packageWeightGrams, 2500);
    expect(plan.activityLevel, FeedingActivityLevel.high);
    expect(plan.manualNormGramsPerDay, isNull);
    expect(plan.mealsPerDay, 3);
    expect(plan.portionGrams, [120, 80, 100]);
    expect(plan.totalPortionGrams, 300);
    expect(plan.filledPortions, 3);
    expect(plan.notes, 'утро/день/вечер');

    final updated = await vm.save(
      foodKind: FeedingFoodKind.mixed,
      brand: 'Новый',
      caloriesRaw: '350',
      packageRaw: '',
      activityLevel: FeedingActivityLevel.low,
      manualRaw: '250',
      mealsRaw: '2',
      portionsRaw: const ['50', ''],
      notes: '',
    );
    expect(updated, isTrue);
    final changed = await feedingRepository.findByPet(petId);
    expect(changed!.foodKind, FeedingFoodKind.mixed);
    expect(changed.manualNormGramsPerDay, 250);
    expect(changed.mealsPerDay, 2);
    expect(changed.portionGrams, [50, 0]);
    expect(changed.totalPortionGrams, 50);
    expect(changed.filledPortions, 1);
    vm.dispose();
  });

  test('валидация числа приёмов, порций, калорий, упаковки и нормы', () async {
    await createPet('Рекс');
    final vm = buildViewModel();
    vm.init();
    await _waitFor(() => !vm.loading.value && vm.selectedPetId != null);

    Future<bool> trySave({
      String calories = '',
      String package = '',
      String manual = '',
      String meals = '2',
      List<String> portions = const ['100', '100'],
    }) => vm.save(
      foodKind: FeedingFoodKind.dry,
      brand: 'Корм',
      caloriesRaw: calories,
      packageRaw: package,
      activityLevel: FeedingActivityLevel.normal,
      manualRaw: manual,
      mealsRaw: meals,
      portionsRaw: portions,
      notes: '',
    );

    expect(await trySave(meals: '0'), isFalse);
    expect(vm.mealsInvalid.value, isTrue);
    vm.clearValidation();

    expect(await trySave(meals: '11'), isFalse);
    expect(vm.mealsInvalid.value, isTrue);
    vm.clearValidation();

    expect(await trySave(portions: const ['abc', '']), isFalse);
    expect(vm.portionInvalid.value, isTrue);
    expect(vm.mealsInvalid.value, isFalse);
    vm.clearValidation();

    expect(await trySave(portions: const ['-10', '20']), isFalse);
    expect(vm.portionInvalid.value, isTrue);
    vm.clearValidation();

    expect(await trySave(calories: 'abc'), isFalse);
    expect(vm.caloriesInvalid.value, isTrue);
    vm.clearValidation();

    expect(await trySave(package: 'xyz'), isFalse);
    expect(vm.packageInvalid.value, isTrue);
    vm.clearValidation();

    expect(await trySave(manual: '-5'), isFalse);
    expect(vm.manualInvalid.value, isTrue);
    vm.clearValidation();

    expect(await feedingRepository.findByPet(1), isNull);
    expect(await trySave(calories: '400,0', manual: '250'), isTrue);
    expect(await feedingRepository.findByPet(1), isNotNull);
    vm.dispose();
  });

  test('история фильтруется по дате, листается и суммирует граммы', () async {
    final petId = await createPet(
      'Рекс',
      weightGrams: 12000,
      birthDate: const LocalDate(2025, 12, 30),
    );
    final otherId = await createPet('Бим', weightGrams: 8000);
    await weightRepository.create(
      petId: petId,
      measuredOn: const LocalDate(2026, 12, 29),
      weightGrams: 12500,
      note: '',
    );

    for (var i = 0; i < 7; i++) {
      await diaryRepository.create(
        petId: petId,
        kind: DiaryEntryKind.feeding,
        title: 'Кормление',
        notes: '',
        amountGrams: (i + 1) * 10,
        occurredAt: DateTime(2026, 12, 30, 8 + i),
      );
    }
    await diaryRepository.create(
      petId: petId,
      kind: DiaryEntryKind.feeding,
      title: 'Вчера',
      notes: '',
      amountGrams: 100,
      occurredAt: DateTime(2026, 12, 29, 12),
    );
    await diaryRepository.create(
      petId: petId,
      kind: DiaryEntryKind.walk,
      title: 'Прогулка',
      notes: '',
      durationMinutes: 30,
      occurredAt: DateTime(2026, 12, 30, 10),
    );
    await diaryRepository.create(
      petId: otherId,
      kind: DiaryEntryKind.feeding,
      title: 'Чужое кормление',
      notes: '',
      amountGrams: 500,
      occurredAt: DateTime(2026, 12, 29, 13),
    );

    final vm = buildViewModel();
    vm.init();
    await _waitFor(() => !vm.loading.value && vm.filteredHistory.length == 7);

    expect(vm.selectedPet?.name, 'Рекс');
    expect(vm.weightKgForSelected, 12.5);
    expect(vm.ageMonthsForSelected, 12);

    expect(vm.filteredHistory, hasLength(7));
    expect(vm.gramsTotal, 280);
    expect(vm.history, hasLength(5));
    expect(vm.hasMoreHistory, isTrue);
    expect(vm.history.first.amountGrams, 70);
    expect(vm.history.last.amountGrams, 30);

    vm.loadMoreHistory();
    expect(vm.history, hasLength(7));
    expect(vm.hasMoreHistory, isFalse);
    expect(vm.gramsTotal, 280);

    vm.setHistoryAllDates(true);
    expect(vm.filteredHistory, hasLength(8));
    expect(vm.gramsTotal, 380);
    expect(vm.history, hasLength(5));
    expect(vm.hasMoreHistory, isTrue);

    vm.setHistoryDate(DateTime(2026, 12, 29, 9));
    expect(vm.historyAllDates.value, isFalse);
    expect(vm.filteredHistory, hasLength(1));
    expect(vm.gramsTotal, 100);
    expect(vm.hasMoreHistory, isFalse);

    activePet.select(otherId);
    await _waitFor(() => vm.selectedPetId == otherId);
    expect(vm.selectedPet?.name, 'Бим');
    expect(vm.weightKgForSelected, 8);
    expect(vm.filteredHistory, hasLength(1));
    expect(vm.gramsTotal, 500);

    vm.setHistoryDate(DateTime(2026, 12, 30, 9));
    expect(vm.filteredHistory, isEmpty);
    expect(vm.gramsTotal, 0);

    vm.setHistoryAllDates(true);
    expect(vm.filteredHistory, hasLength(1));
    expect(vm.gramsTotal, 500);
    vm.dispose();
  });
}
