import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_statistics.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:signals/signals.dart';

/// ViewModel экрана кормления активного питомца: ручной план и статистика.
class FeedingViewModel {
  FeedingViewModel({
    required this.feedingRepository,
    required this.diaryRepository,
    required this.activePet,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final FeedingRepository feedingRepository;
  final DiaryEntryRepository diaryRepository;
  final ActivePetController activePet;
  final DateTime Function() _clock;

  final Signal<List<FeedingPlan>> plans = signal(const []);
  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> saveFailed = signal(false);
  final Signal<bool> manualInvalid = signal(false);
  final Signal<bool> mealsInvalid = signal(false);
  final Signal<bool> portionInvalid = signal(false);
  final Signal<List<bool>> portionInvalidFlags = signal(const []);

  StreamSubscription<List<FeedingPlan>>? _plansSub;
  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  int _initialPending = 2;
  bool _disposed = false;

  void init() {
    _disposed = false;
    _plansSub?.cancel();
    _entriesSub?.cancel();
    activePet.init();
    _initialPending = 2;
    loading.value = true;
    failed.value = false;
    _plansSub = feedingRepository.watchAll().listen((list) {
      if (_disposed) return;
      plans.value = list;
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

  LocalDate get today => LocalDate.fromDateTime(_clock());

  List<DiaryEntry> get _activeFeedingEntries {
    final id = selectedPetId;
    if (id == null) return const [];
    return [
      for (final entry in entries.value)
        if (entry.petId == id && entry.kind == DiaryEntryKind.feeding) entry,
    ];
  }

  /// Статистика за последние 3 месяца и тенденция по активному питомцу.
  FeedingStatistics get statistics =>
      calculateFeedingStatistics(entries: _activeFeedingEntries, today: today);

  Future<bool> save({
    required FeedingFoodKind foodKind,
    required String brand,
    required String manualRaw,
    required String mealsRaw,
    required List<String> portionsRaw,
    required String notes,
  }) async {
    final petId = selectedPetId;
    if (_disposed || saving.value || petId == null) return false;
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
    if (manualInvalid.value || mealsInvalid.value || portionInvalid.value) {
      return false;
    }
    saving.value = true;
    saveFailed.value = false;
    final existing = planForSelected;
    try {
      await feedingRepository.save(
        petId: petId,
        foodKind: foodKind,
        brand: brand.trim(),
        caloriesPer100g: existing?.caloriesPer100g,
        packageWeightGrams: existing?.packageWeightGrams,
        activityLevel: existing?.activityLevel ?? FeedingActivityLevel.normal,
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

  void dispose() {
    _disposed = true;
    unawaited(_plansSub?.cancel());
    unawaited(_entriesSub?.cancel());
    _plansSub = null;
    _entriesSub = null;
  }
}
