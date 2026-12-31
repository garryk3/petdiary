import 'dart:async';
import 'dart:developer';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:signals/signals.dart';

/// Запись «процедура на сегодня» с раскрытыми связями.
final class TodayProcedureItem {
  const TodayProcedureItem({
    required this.occurrence,
    required this.procedure,
    required this.category,
    this.pet,
  });

  final ProcedureOccurrence occurrence;
  final Procedure procedure;
  final ProcedureCategory category;
  final Pet? pet;
}

/// ViewModel блоков «Процедуры на сегодня» и «Ближайшие процедуры» на Главной.
class ProceduresTodayViewModel {
  ProceduresTodayViewModel({
    required this.occurrenceRepository,
    required this.procedureRepository,
    required this.categoryRepository,
    required this.petRepository,
    required this.diaryRepository,
    required this.feedingRepository,
    required this.weightRepository,
    required this.activePet,
    required this.scheduler,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final ProcedureOccurrenceRepository occurrenceRepository;
  final ProcedureRepository procedureRepository;
  final ProcedureCategoryRepository categoryRepository;
  final PetRepository petRepository;
  final DiaryEntryRepository diaryRepository;
  final FeedingRepository feedingRepository;
  final WeightRepository weightRepository;
  final ActivePetController activePet;
  final ProcedureScheduler scheduler;
  final DateTime Function() _clock;

  final Signal<List<ProcedureOccurrence>> occurrences = signal(const []);
  final Signal<List<ProcedureOccurrence>> overdueOccurrences = signal(const []);
  final Signal<int> missedLimit = signal(missedPageSize);
  final Signal<Map<int, Procedure>> procedures = signal(const {});
  final Signal<Map<int, ProcedureCategory>> categories = signal(const {});
  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<List<WeightEntry>> weights = signal(const []);
  final Signal<List<FeedingPlan>> feedingPlans = signal(const []);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<ProcedureOccurrence>>? _occurrencesSub;
  StreamSubscription<List<ProcedureOccurrence>>? _overdueSub;
  StreamSubscription<List<Procedure>>? _proceduresSub;
  StreamSubscription<List<ProcedureCategory>>? _categoriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  StreamSubscription<List<WeightEntry>>? _weightsSub;
  StreamSubscription<List<FeedingPlan>>? _plansSub;
  static const int missedPageSize = 5;
  int _initialPending = 7;
  bool _disposed = false;

  LocalDate get today => LocalDate.fromDateTime(_clock());

  void init() {
    _disposed = false;
    _occurrencesSub?.cancel();
    _overdueSub?.cancel();
    _proceduresSub?.cancel();
    _categoriesSub?.cancel();
    _petsSub?.cancel();
    _weightsSub?.cancel();
    _plansSub?.cancel();
    _initialPending = 7;
    missedLimit.value = missedPageSize;
    loading.value = true;
    failed.value = false;
    final now = _clock();
    final dayStart = DateTime(now.year, now.month, now.day).toUtc();
    // Сегодня для блока «Сегодня» и ещё три дня (завтра…+3) для «Ближайших».
    final dayEnd = DateTime(now.year, now.month, now.day + 4).toUtc();
    _occurrencesSub = occurrenceRepository
        .watchBetween(dayStart, dayEnd)
        .listen((list) {
          if (_disposed) return;
          occurrences.value = list;
          _markLoaded();
        }, onError: _onError);
    _overdueSub = occurrenceRepository.watchOverduePlanned(dayStart).listen((
      list,
    ) {
      if (_disposed) return;
      overdueOccurrences.value = list;
      _markLoaded();
    }, onError: _onError);
    _proceduresSub = procedureRepository.watchAll().listen((list) {
      if (_disposed) return;
      procedures.value = {for (final p in list) p.id: p};
      _markLoaded();
    }, onError: _onError);
    _categoriesSub = categoryRepository.watchAll().listen((list) {
      if (_disposed) return;
      categories.value = {for (final c in list) c.id: c};
      _markLoaded();
    }, onError: _onError);
    _petsSub = petRepository.watchAll().listen((list) {
      if (_disposed) return;
      pets.value = {for (final p in list) p.id: p};
      _markLoaded();
    }, onError: _onError);
    _weightsSub = weightRepository.watchAll().listen((list) {
      if (_disposed) return;
      weights.value = list;
      _markLoaded();
    }, onError: _onError);
    _plansSub = feedingRepository.watchAll().listen((list) {
      if (_disposed) return;
      feedingPlans.value = list;
      _markLoaded();
    }, onError: _onError);
  }

  void _markLoaded() {
    if (_initialPending > 0) _initialPending--;
    if (_initialPending <= 0) loading.value = false;
  }

  void _onError(Object _) {
    if (_disposed) return;
    failed.value = true;
    loading.value = false;
  }

  int? get activePetId => activePet.activePetId.value;

  bool _belongsToActivePet(Procedure procedure) {
    final id = activePetId;
    if (id == null) return false;
    return procedure.petId == id;
  }

  List<TodayProcedureItem> _items([bool Function(Procedure)? filter]) =>
      _itemsFrom(occurrences.value, filter);

  List<TodayProcedureItem> _itemsFrom(
    List<ProcedureOccurrence> source, [
    bool Function(Procedure)? filter,
  ]) {
    final result = <TodayProcedureItem>[];
    for (final occ in source) {
      final procedure = procedures.value[occ.procedureId];
      if (procedure == null) continue;
      if (!procedure.active && occ.isPlanned) continue;
      if (!_belongsToActivePet(procedure)) continue;
      if (filter != null && !filter(procedure)) continue;
      final category = categories.value[procedure.categoryId];
      if (category == null) continue;
      final pet = procedure.petId == null ? null : pets.value[procedure.petId];
      result.add(
        TodayProcedureItem(
          occurrence: occ,
          procedure: procedure,
          category: category,
          pet: pet,
        ),
      );
    }
    result.sort(
      (a, b) => a.occurrence.scheduledAt.compareTo(b.occurrence.scheduledAt),
    );
    return result;
  }

  /// Процедуры на сегодня по активному питомцу.
  List<TodayProcedureItem> get items {
    final current = today;
    return _items((_) => true).where((item) {
      return LocalDate.fromDateTime(item.occurrence.scheduledAt.toLocal()) ==
          current;
    }).toList();
  }

  /// Ближайшие процедуры на 3 дня с завтрашнего дня (завтра…+3, без сегодня):
  /// только запланированные, с включённым «Показывать на главной» и без
  /// прогулок/кормлений.
  List<TodayProcedureItem> get upcomingItems {
    final current = today;
    final last = current.addDays(3);
    return _items((procedure) {
      final category = categories.value[procedure.categoryId];
      return category != null &&
          category.kind == ProcedureCategoryKind.other &&
          procedure.showOnHome;
    }).where((item) {
      if (!item.occurrence.isPlanned) return false;
      final date = LocalDate.fromDateTime(
        item.occurrence.scheduledAt.toLocal(),
      );
      return date.compareTo(current) > 0 && date.compareTo(last) <= 0;
    }).toList();
  }

  /// Просроченные запланированные вхождения активного питомца (дата строго
  /// раньше сегодня), свежие сверху; для повторяющихся процедур — каждая
  /// пропущенная дата отдельно.
  List<TodayProcedureItem> get missedItems {
    final current = today;
    final result = _itemsFrom(overdueOccurrences.value).where((item) {
      if (!item.occurrence.isPlanned) return false;
      final date = LocalDate.fromDateTime(
        item.occurrence.scheduledAt.toLocal(),
      );
      return date.compareTo(current) < 0;
    }).toList();
    result.sort((a, b) {
      final byDate = b.occurrence.scheduledAt.compareTo(
        a.occurrence.scheduledAt,
      );
      return byDate != 0 ? byDate : b.occurrence.id.compareTo(a.occurrence.id);
    });
    return result;
  }

  /// Видимая страница пропущенных процедур (по 5, «Показать ещё»).
  List<TodayProcedureItem> get visibleMissedItems {
    final items = missedItems;
    final limit = missedLimit.value;
    return items.length <= limit ? items : items.sublist(0, limit);
  }

  bool get hasMoreMissed => missedItems.length > missedLimit.value;

  void loadMoreMissed() {
    if (!hasMoreMissed) return;
    missedLimit.value = missedLimit.value + missedPageSize;
  }

  /// Предлагаемое количество грамм для кормления из плана/нормы.
  int? suggestedPortionGrams(TodayProcedureItem item) {
    final petId = item.procedure.petId;
    if (petId == null) return null;
    FeedingPlan? plan;
    for (final candidate in feedingPlans.value) {
      if (candidate.petId == petId) {
        plan = candidate;
        break;
      }
    }
    if (plan == null) return null;
    final pet = pets.value[petId];
    final weightGrams = _latestWeightGrams(petId) ?? pet?.weightGrams;
    if (pet == null || weightGrams == null || weightGrams <= 0) {
      return plan.portionForSlot(item.occurrence.slotIndex, null);
    }
    final birth = pet.birthDate;
    final norm = FeedingCalculator.calculate(
      weightKg: weightGrams / 1000,
      ageMonths: birth == null
          ? null
          : ageInMonths(DateTime(birth.year, birth.month, birth.day), _clock()),
      sterilized: pet.sterilized,
      activity: plan.activityLevel,
      caloriesPer100g: plan.caloriesPer100g,
      manualNormGramsPerDay: plan.manualNormGramsPerDay,
    );
    return plan.portionForSlot(
      item.occurrence.slotIndex,
      norm.gramsPerDay?.round(),
    );
  }

  int? _latestWeightGrams(int petId) {
    final list = [
      for (final entry in weights.value)
        if (entry.petId == petId) entry,
    ];
    if (list.isEmpty) return null;
    list.sort((a, b) {
      final byDate = a.measuredOn.compareTo(b.measuredOn);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });
    return list.last.weightGrams;
  }

  Future<void> markDone(
    TodayProcedureItem item, {
    String? note,
    int? durationMinutes,
    int? amountGrams,
    required String notificationBody,
  }) async {
    await scheduler.resolveOccurrence(
      procedure: item.procedure,
      occurrence: item.occurrence,
      status: ProcedureOccurrenceStatus.done,
      notificationBody: notificationBody,
      note: note,
      durationMinutes: durationMinutes,
      amountGrams: amountGrams,
    );
    final isHealth = item.category.isHealth;
    final kind = switch (item.category.kind) {
      ProcedureCategoryKind.walk => DiaryEntryKind.walk,
      ProcedureCategoryKind.feeding => DiaryEntryKind.feeding,
      ProcedureCategoryKind.other =>
        isHealth
            ? (item.procedure.medicineId != null
                  ? DiaryEntryKind.medication
                  : DiaryEntryKind.vet)
            : null,
    };
    if (kind == null) return;
    final petId = item.procedure.petId;
    if (petId == null) return;
    try {
      await diaryRepository.create(
        petId: petId,
        kind: kind,
        title: item.procedure.title.trim().isEmpty
            ? item.category.name
            : item.procedure.title.trim(),
        notes: note?.trim() ?? '',
        durationMinutes: durationMinutes,
        amountGrams: amountGrams,
        medicineId: isHealth ? item.procedure.medicineId : null,
        procedureId: isHealth ? item.procedure.id : null,
        occurredAt: _clock(),
      );
    } catch (error, stackTrace) {
      // Вхождение уже отмечено; запись дневника — вспомогательная.
      log(
        'Не удалось создать запись дневника для выполненной процедуры',
        name: 'procedures',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> markSkipped(
    TodayProcedureItem item, {
    required String notificationBody,
  }) => scheduler.resolveOccurrence(
    procedure: item.procedure,
    occurrence: item.occurrence,
    status: ProcedureOccurrenceStatus.skipped,
    notificationBody: notificationBody,
  );

  void dispose() {
    _disposed = true;
    unawaited(_occurrencesSub?.cancel());
    unawaited(_overdueSub?.cancel());
    unawaited(_proceduresSub?.cancel());
    unawaited(_categoriesSub?.cancel());
    unawaited(_petsSub?.cancel());
    unawaited(_weightsSub?.cancel());
    unawaited(_plansSub?.cancel());
    _occurrencesSub = null;
    _overdueSub = null;
    _proceduresSub = null;
    _categoriesSub = null;
    _petsSub = null;
    _weightsSub = null;
    _plansSub = null;
  }
}
