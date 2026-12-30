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
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_view_model.dart';
import 'package:petdiary/core/features/weight/data/weight_repository_impl.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:petdiary/core/notifications/system_notification_service.dart';

final class _RecordingNotifications extends SystemNotificationService {
  @override
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required String payload,
  }) async {}

  @override
  Future<void> scheduleWeekly({
    required int id,
    required String title,
    required String body,
    required int weekday,
    required int hour,
    required int minute,
    required String payload,
  }) async {}

  @override
  Future<void> scheduleOneShot({
    required int id,
    required String title,
    required String body,
    required DateTime date,
    required int hour,
    required int minute,
    required String payload,
  }) async {}

  @override
  Future<void> cancel(int id) async {}
}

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
  late FeedingRepository feedingRepository;
  late WeightRepository weightRepository;
  late ProcedureCategoryRepository categoryRepository;
  late ProcedureRepository procedureRepository;
  late ProcedureOccurrenceRepository occurrenceRepository;
  late ActivePetController activePet;
  late ProcedureScheduler scheduler;
  late ProceduresTodayViewModel vm;
  final now = DateTime(2026, 12, 30, 10);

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
    feedingRepository = FeedingRepositoryImpl(dao: db.feedingDao, db: db);
    weightRepository = WeightRepositoryImpl(dao: db.weightDao, db: db);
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
    activePet = ActivePetController(repository: petRepository)..init();
    scheduler = ProcedureScheduler(
      occurrences: occurrenceRepository,
      notifications: _RecordingNotifications(),
      clock: () => now,
    );
    vm = ProceduresTodayViewModel(
      occurrenceRepository: occurrenceRepository,
      procedureRepository: procedureRepository,
      categoryRepository: categoryRepository,
      petRepository: petRepository,
      diaryRepository: diaryRepository,
      feedingRepository: feedingRepository,
      weightRepository: weightRepository,
      activePet: activePet,
      scheduler: scheduler,
      clock: () => now,
    );
  });

  tearDown(() async {
    vm.dispose();
    activePet.dispose();
    await db.close();
  });

  test(
    'ближайшие на 3 дня без прогулок/кормлений, showOnHome и активный питомец',
    () async {
      final petA = await petRepository.create(
        name: 'Рекс',
        breed: '',
        weightGrams: 12000,
        notes: '',
        emoji: '🐶',
      );
      final petB = await petRepository.create(
        name: 'Бим',
        breed: '',
        weightGrams: 8000,
        notes: '',
        emoji: '🐕',
      );

      final allCategories = await categoryRepository.getAll();
      final walkCategory = allCategories.firstWhere(
        (category) => category.systemKey == 'walk',
      );
      final feedingCategory = allCategories.firstWhere(
        (category) => category.systemKey == 'feeding',
      );
      final customCategoryId = await categoryRepository.create(
        name: 'Груминг',
        iconKey: 'scissors',
        kind: ProcedureCategoryKind.other,
      );

      await feedingRepository.save(
        petId: petA,
        foodKind: FeedingFoodKind.dry,
        brand: 'Корм',
        caloriesPer100g: 400,
        activityLevel: FeedingActivityLevel.normal,
        mealsPerDay: 3,
        portionGrams: const [120, 80, 100],
        notes: '',
      );

      Future<int> addProcedure({
        required int categoryId,
        required int petId,
        required String title,
        required List<ClockTime> times,
        LocalDate startDate = const LocalDate(2026, 12, 30),
        LocalDate? endDate,
        bool showOnHome = true,
      }) async {
        final id = await procedureRepository.create(
          ProcedureDraft(
            categoryId: categoryId,
            petId: petId,
            title: title,
            scheduleType: ProcedureScheduleType.daily,
            times: times,
            startDate: startDate,
            endDate: endDate,
            showOnHome: showOnHome,
          ),
        );
        final procedure = (await procedureRepository.findById(id))!;
        await scheduler.syncProcedure(procedure, notificationBody: 'Пора');
        return id;
      }

      final groomA = await addProcedure(
        categoryId: customCategoryId,
        petId: petA,
        title: 'Груминг A',
        times: const [ClockTime(14, 0)],
        endDate: const LocalDate(2026, 12, 30),
      );
      final vaccineA = await addProcedure(
        categoryId: customCategoryId,
        petId: petA,
        title: 'Прививка',
        times: const [ClockTime(9, 0)],
        showOnHome: false,
      );
      await addProcedure(
        categoryId: customCategoryId,
        petId: petA,
        title: 'Груминг завтра',
        times: const [ClockTime(16, 0)],
        startDate: const LocalDate(2026, 12, 31),
      );
      await addProcedure(
        categoryId: customCategoryId,
        petId: petB,
        title: 'Груминг B',
        times: const [ClockTime(11, 0)],
      );
      await addProcedure(
        categoryId: walkCategory.id,
        petId: petA,
        title: 'Прогулка',
        times: const [ClockTime(7, 0)],
      );
      await addProcedure(
        categoryId: feedingCategory.id,
        petId: petA,
        title: 'Кормление',
        times: const [ClockTime(8, 0), ClockTime(13, 0), ClockTime(19, 0)],
      );

      expect((await procedureRepository.findById(groomA))!.showOnHome, isTrue);
      expect(
        (await procedureRepository.findById(vaccineA))!.showOnHome,
        isFalse,
      );

      vm.init();
      await _waitFor(
        () =>
            !vm.loading.value &&
            vm.activePetId == petA &&
            vm.procedures.value.length == 6 &&
            vm.pets.value.length == 2 &&
            vm.feedingPlans.value.isNotEmpty &&
            vm.occurrences.value.isNotEmpty,
      );

      final todayItems = vm.items;
      expect(todayItems, hasLength(6));
      expect(todayItems.first.procedure.title, 'Прогулка');
      expect(
        todayItems.where((item) => item.procedure.title == 'Кормление'),
        hasLength(3),
      );
      expect(
        todayItems.any((item) => item.procedure.title == 'Груминг B'),
        isFalse,
      );

      final upcoming = vm.upcomingItems;
      expect(upcoming.map((item) => item.procedure.title), [
        'Груминг завтра',
        'Груминг завтра',
        'Груминг завтра',
      ]);
      expect(upcoming.map((item) => item.occurrence.scheduledAt.toLocal()), [
        DateTime(2026, 12, 31, 16),
        DateTime(2027, 1, 1, 16),
        DateTime(2027, 1, 2, 16),
      ]);
      expect(
        upcoming.any((item) => item.procedure.title == 'Груминг A'),
        isFalse,
        reason: 'сегодняшняя процедура не должна попадать в «Ближайшие»',
      );
      expect(
        upcoming.every(
          (item) => item.category.kind == ProcedureCategoryKind.other,
        ),
        isTrue,
      );

      final feedItems =
          todayItems
              .where(
                (item) => item.category.kind == ProcedureCategoryKind.feeding,
              )
              .toList()
            ..sort(
              (a, b) =>
                  a.occurrence.slotIndex.compareTo(b.occurrence.slotIndex),
            );
      expect(feedItems.map(vm.suggestedPortionGrams).toList(), [120, 80, 100]);

      await feedingRepository.save(
        petId: petA,
        foodKind: FeedingFoodKind.dry,
        brand: 'Корм',
        caloriesPer100g: 400,
        activityLevel: FeedingActivityLevel.normal,
        manualNormGramsPerDay: 300,
        mealsPerDay: 3,
        notes: '',
      );
      await _waitFor(() => vm.feedingPlans.value.single.portionGrams.isEmpty);
      expect(feedItems.map(vm.suggestedPortionGrams).toList(), [100, 100, 100]);

      final walkItem = todayItems.firstWhere(
        (item) => item.category.kind == ProcedureCategoryKind.walk,
      );
      await vm.markDone(
        walkItem,
        note: 'Парк',
        durationMinutes: 25,
        notificationBody: 'Пора',
      );
      final entriesAfterWalk = await diaryRepository.watchAll().first;
      expect(entriesAfterWalk.single.kind, DiaryEntryKind.walk);
      expect(entriesAfterWalk.single.petId, petA);
      expect(entriesAfterWalk.single.title, 'Прогулка');
      expect(entriesAfterWalk.single.notes, 'Парк');
      expect(entriesAfterWalk.single.durationMinutes, 25);
      expect(entriesAfterWalk.single.amountGrams, isNull);
      final walkOccurrence = (await occurrenceRepository.forProcedure(
        walkItem.procedure.id,
      )).firstWhere((o) => o.id == walkItem.occurrence.id);
      expect(walkOccurrence.status, ProcedureOccurrenceStatus.done);
      expect(walkOccurrence.durationMinutes, 25);
      expect(walkOccurrence.note, 'Парк');

      await vm.markDone(
        feedItems.first,
        note: 'Утро',
        amountGrams: 120,
        notificationBody: 'Пора',
      );
      await _waitFor(
        () => vm.occurrences.value.any((o) => o.amountGrams == 120),
      );
      final entries = await diaryRepository.watchAll().first;
      expect(entries, hasLength(2));
      final feedingEntry = entries.firstWhere(
        (entry) => entry.kind == DiaryEntryKind.feeding,
      );
      expect(feedingEntry.petId, petA);
      expect(feedingEntry.amountGrams, 120);
      expect(feedingEntry.durationMinutes, isNull);
      expect(feedingEntry.notes, 'Утро');

      final groomItem = upcoming.first;
      await vm.markDone(groomItem, note: 'Готово', notificationBody: 'Пора');
      await _waitFor(
        () =>
            vm.upcomingItems.length == 2 &&
            vm.occurrences.value.any((o) => o.note == 'Готово'),
      );
      expect(await diaryRepository.watchAll().first, hasLength(2));

      final vaccineItem = todayItems.firstWhere(
        (item) => item.procedure.title == 'Прививка',
      );
      await vm.markSkipped(vaccineItem, notificationBody: 'Пора');
      await _waitFor(
        () => vm.occurrences.value.any(
          (o) =>
              o.id == vaccineItem.occurrence.id &&
              o.status == ProcedureOccurrenceStatus.skipped,
        ),
      );
      expect(await diaryRepository.watchAll().first, hasLength(2));

      activePet.select(petB);
      await _waitFor(() => vm.activePetId == petB);
      expect(vm.items.map((item) => item.procedure.title), ['Груминг B']);
      expect(
        vm.upcomingItems.every((item) => item.procedure.title == 'Груминг B'),
        isTrue,
      );
      expect(vm.upcomingItems, hasLength(3));

      // Повторный init после dispose снова загружает данные (не застревает в
      // скелетоне при пересоздании блока).
      vm.dispose();
      vm.init();
      await _waitFor(() => !vm.loading.value && vm.items.isNotEmpty);
      expect(vm.items.map((item) => item.procedure.title), ['Груминг B']);
    },
  );

  test('пропущенные процедуры: просроченные planned активного питомца, действия и пагинация', () async {
    final petA = await petRepository.create(
      name: 'Рекс',
      breed: '',
      weightGrams: 12000,
      notes: '',
      emoji: '🐶',
    );
    final petB = await petRepository.create(
      name: 'Бим',
      breed: '',
      weightGrams: 8000,
      notes: '',
      emoji: '🐕',
    );
    final categories = await categoryRepository.getAll();
    final walkCategory = categories.firstWhere(
      (category) => category.systemKey == 'walk',
    );
    final customCategoryId = await categoryRepository.create(
      name: 'Груминг',
      iconKey: 'scissors',
    );
    Future<int> addProcedure({
      required int categoryId,
      required int petId,
      required String title,
      bool active = true,
    }) => procedureRepository.create(
      ProcedureDraft(
        categoryId: categoryId,
        petId: petId,
        title: title,
        scheduleType: ProcedureScheduleType.daily,
        times: const [ClockTime(10, 0)],
        startDate: const LocalDate(2026, 12, 30),
        active: active,
      ),
    );
    final groomId = await addProcedure(
      categoryId: customCategoryId,
      petId: petA,
      title: 'Груминг A',
    );
    final walkId = await addProcedure(
      categoryId: walkCategory.id,
      petId: petA,
      title: 'Прогулка',
    );
    final inactiveId = await addProcedure(
      categoryId: customCategoryId,
      petId: petA,
      title: 'Неактивная',
      active: false,
    );
    final otherPetId = await addProcedure(
      categoryId: customCategoryId,
      petId: petB,
      title: 'Чужой',
    );
    Future<void> addOccurrence(int procedureId, LocalDate date, int hour) =>
        occurrenceRepository.insertIfAbsent(
          procedureId: procedureId,
          scheduledAt: DateTime(date.year, date.month, date.day, hour).toUtc(),
          dueDate: date,
          slotIndex: 0,
        );

    await addOccurrence(groomId, const LocalDate(2026, 12, 29), 10);
    await addOccurrence(walkId, const LocalDate(2026, 12, 29), 8);
    await addOccurrence(groomId, const LocalDate(2026, 12, 28), 10);
    await addOccurrence(groomId, const LocalDate(2026, 12, 30), 9);
    await addOccurrence(inactiveId, const LocalDate(2026, 12, 29), 11);
    await addOccurrence(otherPetId, const LocalDate(2026, 12, 29), 12);
    // Выполненное вхождение не попадает в пропущенные.
    await addOccurrence(groomId, const LocalDate(2026, 12, 29), 13);
    final doneOccurrence = (await occurrenceRepository.forProcedure(groomId))
        .firstWhere(
          (occ) =>
              occ.dueDate == const LocalDate(2026, 12, 29) &&
              occ.scheduledAt.toLocal().hour == 13,
        );
    await occurrenceRepository.markStatus(
      doneOccurrence.id,
      ProcedureOccurrenceStatus.done,
    );

    vm.init();
    await _waitFor(
      () =>
          !vm.loading.value &&
          vm.activePetId == petA &&
          vm.procedures.value.length == 4 &&
          vm.occurrences.value.length == 1 &&
          vm.overdueOccurrences.value.length == 5,
    );

    final missed = vm.missedItems;
    expect(missed.map((item) => item.procedure.title), [
      'Груминг A',
      'Прогулка',
      'Груминг A',
    ]);
    expect(missed.map((item) => item.occurrence.scheduledAt.toLocal()), [
      DateTime(2026, 12, 29, 10),
      DateTime(2026, 12, 29, 8),
      DateTime(2026, 12, 28, 10),
    ]);
    expect(vm.visibleMissedItems, hasLength(3));
    expect(vm.hasMoreMissed, isFalse);

    await vm.markSkipped(missed.first, notificationBody: 'Пора');
    await _waitFor(() => vm.missedItems.length == 2);

    final walkItem = vm.missedItems.firstWhere(
      (item) => item.procedure.title == 'Прогулка',
    );
    await vm.markDone(walkItem, durationMinutes: 25, notificationBody: 'Пора');
    await _waitFor(() => vm.missedItems.length == 1);
    final entries = await diaryRepository.watchAll().first;
    expect(entries, hasLength(1));
    expect(entries.single.kind, DiaryEntryKind.walk);
    expect(entries.single.durationMinutes, 25);

    for (final hour in [11, 12, 14, 15, 16]) {
      await addOccurrence(groomId, const LocalDate(2026, 12, 29), hour);
    }
    await _waitFor(() => vm.missedItems.length == 6);
    expect(vm.visibleMissedItems, hasLength(5));
    expect(vm.hasMoreMissed, isTrue);
    vm.loadMoreMissed();
    expect(vm.visibleMissedItems, hasLength(6));
    expect(vm.hasMoreMissed, isFalse);
  });
}
