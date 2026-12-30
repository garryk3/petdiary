import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel экрана кормления активного питомца: план, норма и история.
class FeedingViewModel {
  FeedingViewModel({
    required this.feedingRepository,
    required this.weightRepository,
    required this.diaryRepository,
    required this.activePet,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final FeedingRepository feedingRepository;
  final WeightRepository weightRepository;
  final DiaryEntryRepository diaryRepository;
  final ActivePetController activePet;
  final DateTime Function() _clock;

  final Signal<List<FeedingPlan>> plans = signal(const []);
  final Signal<List<WeightEntry>> weights = signal(const []);
  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> saveFailed = signal(false);
  final Signal<bool> caloriesInvalid = signal(false);
  final Signal<bool> packageInvalid = signal(false);
  final Signal<bool> manualInvalid = signal(false);
  final Signal<bool> mealsInvalid = signal(false);
  final Signal<bool> portionInvalid = signal(false);
  final Signal<List<bool>> portionInvalidFlags = signal(const []);

  /// Фильтр истории: `true` — все даты, `false` — выбранный день.
  final Signal<bool> historyAllDates = signal(false);
  final Signal<DateTime> historyDate = signal(DateTime.now());
  final Signal<int> historyLimit = signal(5);

  StreamSubscription<List<FeedingPlan>>? _plansSub;
  StreamSubscription<List<WeightEntry>>? _weightsSub;
  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  int _initialPending = 3;
  bool _disposed = false;

  static const int _historyStep = 5;

  void init() {
    _plansSub?.cancel();
    _weightsSub?.cancel();
    _entriesSub?.cancel();
    activePet.init();
    _initialPending = 3;
    loading.value = true;
    failed.value = false;
    historyDate.value = _clock();
    historyAllDates.value = false;
    historyLimit.value = _historyStep;
    _plansSub = feedingRepository.watchAll().listen((list) {
      if (_disposed) return;
      plans.value = list;
      _markLoaded();
    }, onError: _onError);
    _weightsSub = weightRepository.watchAll().listen((list) {
      if (_disposed) return;
      weights.value = list;
      _markLoaded();
    }, onError: _onError);
    _entriesSub = diaryRepository.watchAll().listen((list) {
      if (_disposed) return;
      entries.value = list;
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

  Map<int, Pet> get pets => {
    for (final pet in activePet.pets.value) pet.id: pet,
  };

  int? get selectedPetId => activePet.activePetId.value;

  Pet? get selectedPet => activePet.activePet;

  FeedingPlan? get planForSelected {
    final id = selectedPetId;
    if (id == null) return null;
    for (final plan in plans.value) {
      if (plan.petId == id) return plan;
    }
    return null;
  }

  int? get ageMonthsForSelected {
    final pet = selectedPet;
    final birth = pet?.birthDate;
    if (birth == null) return null;
    return ageInMonths(DateTime(birth.year, birth.month, birth.day), _clock());
  }

  double? get weightKgForSelected {
    final pet = selectedPet;
    if (pet == null) return null;
    final id = pet.id;
    final list = [
      for (final entry in weights.value)
        if (entry.petId == id) entry,
    ];
    if (list.isEmpty) {
      final grams = pet.weightGrams;
      return grams == null || grams <= 0 ? null : grams / 1000;
    }
    list.sort((a, b) {
      final byDate = a.measuredOn.compareTo(b.measuredOn);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });
    return list.last.weightGrams / 1000;
  }

  List<DiaryEntry> get _feedingEntries {
    final id = selectedPetId;
    if (id == null) return const [];
    final list = [
      for (final entry in entries.value)
        if (entry.petId == id && entry.kind == DiaryEntryKind.feeding) entry,
    ];
    list.sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    return list;
  }

  /// История с учётом выбранного фильтра даты (без пагинации).
  List<DiaryEntry> get filteredHistory {
    final all = _feedingEntries;
    if (historyAllDates.value) return all;
    final selected = LocalDate.fromDateTime(historyDate.value);
    return [
      for (final entry in all)
        if (LocalDate.fromDateTime(entry.occurredAt.toLocal()) == selected)
          entry,
    ];
  }

  /// Видимая страница истории.
  List<DiaryEntry> get history {
    final filtered = filteredHistory;
    final limit = historyLimit.value;
    return filtered.length <= limit ? filtered : filtered.sublist(0, limit);
  }

  bool get hasMoreHistory => filteredHistory.length > historyLimit.value;

  /// Сумма грамм за выбранный день или за всё время.
  int get gramsTotal {
    var sum = 0;
    for (final entry in filteredHistory) {
      sum += entry.amountGrams ?? 0;
    }
    return sum;
  }

  void setHistoryAllDates(bool value) {
    historyAllDates.value = value;
    historyLimit.value = _historyStep;
  }

  void setHistoryDate(DateTime value) {
    historyDate.value = value;
    historyAllDates.value = false;
    historyLimit.value = _historyStep;
  }

  void loadMoreHistory() {
    if (!hasMoreHistory) return;
    historyLimit.value = historyLimit.value + _historyStep;
  }

  Future<bool> save({
    required FeedingFoodKind foodKind,
    required String brand,
    required String caloriesRaw,
    required String packageRaw,
    required FeedingActivityLevel activityLevel,
    required String manualRaw,
    required String mealsRaw,
    required List<String> portionsRaw,
    required String notes,
  }) async {
    final petId = selectedPetId;
    if (_disposed || saving.value || petId == null) return false;
    final calories = _parseInt(caloriesRaw);
    caloriesInvalid.value = caloriesRaw.trim().isNotEmpty && calories == null;
    final packageKg = _parseDouble(packageRaw);
    packageInvalid.value = packageRaw.trim().isNotEmpty && packageKg == null;
    final manual = _parseInt(manualRaw);
    manualInvalid.value = manualRaw.trim().isNotEmpty && manual == null;
    final meals = int.tryParse(mealsRaw.trim());
    mealsInvalid.value = meals == null || meals < 1 || meals > 10;
    var portionsInvalid = false;
    final portions = <int>[];
    final flags = <bool>[];
    if (!mealsInvalid.value) {
      for (var i = 0; i < meals!; i++) {
        final raw = i < portionsRaw.length ? portionsRaw[i].trim() : '';
        if (raw.isEmpty) {
          portions.add(0);
          flags.add(false);
          continue;
        }
        final parsed = int.tryParse(raw);
        if (parsed == null || parsed <= 0 || parsed > 10000) {
          portionsInvalid = true;
          flags.add(true);
          portions.add(0);
          continue;
        }
        portions.add(parsed);
        flags.add(false);
      }
    }
    portionInvalid.value = portionsInvalid;
    portionInvalidFlags.value = flags;
    if (caloriesInvalid.value ||
        packageInvalid.value ||
        manualInvalid.value ||
        mealsInvalid.value ||
        portionInvalid.value) {
      return false;
    }
    saving.value = true;
    saveFailed.value = false;
    try {
      await feedingRepository.save(
        petId: petId,
        foodKind: foodKind,
        brand: brand.trim(),
        caloriesPer100g: calories,
        packageWeightGrams: packageKg == null
            ? null
            : (packageKg * 1000).round(),
        activityLevel: activityLevel,
        manualNormGramsPerDay: manual,
        mealsPerDay: meals!,
        portionGrams: portions,
        notes: notes.trim(),
      );
      return true;
    } catch (_) {
      saveFailed.value = true;
      return false;
    } finally {
      saving.value = false;
    }
  }

  Future<void> deletePlan() async {
    final petId = selectedPetId;
    if (petId == null) return;
    await feedingRepository.deleteByPet(petId);
  }

  void clearValidation() {
    caloriesInvalid.value = false;
    packageInvalid.value = false;
    manualInvalid.value = false;
    mealsInvalid.value = false;
    portionInvalid.value = false;
    portionInvalidFlags.value = const [];
  }

  static int? _parseInt(String raw) {
    final text = raw.trim().replaceAll(',', '.');
    if (text.isEmpty) return null;
    final intValue = int.tryParse(text);
    if (intValue != null) return intValue > 0 ? intValue : null;
    final doubleValue = double.tryParse(text);
    if (doubleValue == null || !doubleValue.isFinite || doubleValue <= 0) {
      return null;
    }
    return doubleValue.round();
  }

  static double? _parseDouble(String raw) {
    final text = raw.trim().replaceAll(',', '.');
    if (text.isEmpty) return null;
    final value = double.tryParse(text);
    if (value == null || value <= 0 || value > 1000) return null;
    return value;
  }

  void dispose() {
    _disposed = true;
    unawaited(_plansSub?.cancel());
    unawaited(_weightsSub?.cancel());
    unawaited(_entriesSub?.cancel());
    _plansSub = null;
    _weightsSub = null;
    _entriesSub = null;
  }
}
