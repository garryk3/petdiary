import 'dart:async';

import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:signals/signals.dart';

/// ViewModel экрана кормления: план, расчёт нормы и история кормлений.
class FeedingViewModel {
  FeedingViewModel({
    required this.feedingRepository,
    required this.petRepository,
    required this.weightRepository,
    required this.diaryRepository,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final FeedingRepository feedingRepository;
  final PetRepository petRepository;
  final WeightRepository weightRepository;
  final DiaryEntryRepository diaryRepository;
  final DateTime Function() _clock;

  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<List<FeedingPlan>> plans = signal(const []);
  final Signal<List<WeightEntry>> weights = signal(const []);
  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<int?> selectedPetId = signal(null);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> saveFailed = signal(false);
  final Signal<bool> caloriesInvalid = signal(false);
  final Signal<bool> packageInvalid = signal(false);
  final Signal<bool> manualInvalid = signal(false);

  StreamSubscription<List<Pet>>? _petsSub;
  StreamSubscription<List<FeedingPlan>>? _plansSub;
  StreamSubscription<List<WeightEntry>>? _weightsSub;
  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  int _initialPending = 4;
  bool _disposed = false;

  void init() {
    _petsSub?.cancel();
    _plansSub?.cancel();
    _weightsSub?.cancel();
    _entriesSub?.cancel();
    _initialPending = 4;
    loading.value = true;
    failed.value = false;
    _petsSub = petRepository.watchAll().listen((list) {
      if (_disposed) return;
      final map = {for (final pet in list) pet.id: pet};
      pets.value = map;
      if (selectedPetId.value == null && list.isNotEmpty) {
        selectedPetId.value = list.first.id;
      } else if (selectedPetId.value != null &&
          !map.containsKey(selectedPetId.value)) {
        selectedPetId.value = list.isEmpty ? null : list.first.id;
      }
      _markLoaded();
    }, onError: _onError);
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

  void selectPet(int? id) => selectedPetId.value = id;

  Pet? get selectedPet {
    final id = selectedPetId.value;
    return id == null ? null : pets.value[id];
  }

  FeedingPlan? get planForSelected {
    final id = selectedPetId.value;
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

  List<DiaryEntry> get feedingHistory {
    final id = selectedPetId.value;
    if (id == null) return const [];
    final list = [
      for (final entry in entries.value)
        if (entry.petId == id && entry.kind == DiaryEntryKind.feeding) entry,
    ];
    list.sort((a, b) => b.occurredAt.compareTo(a.occurredAt));
    return list.take(5).toList();
  }

  Future<bool> save({
    required FeedingFoodKind foodKind,
    required String brand,
    required String caloriesRaw,
    required String packageRaw,
    required FeedingActivityLevel activityLevel,
    required String manualRaw,
    required String notes,
  }) async {
    final petId = selectedPetId.value;
    if (_disposed || saving.value || petId == null) return false;
    final calories = _parseInt(caloriesRaw);
    caloriesInvalid.value = caloriesRaw.trim().isNotEmpty && calories == null;
    final packageKg = _parseDouble(packageRaw);
    packageInvalid.value = packageRaw.trim().isNotEmpty && packageKg == null;
    final manual = _parseInt(manualRaw);
    manualInvalid.value = manualRaw.trim().isNotEmpty && manual == null;
    if (caloriesInvalid.value || packageInvalid.value || manualInvalid.value) {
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
    final petId = selectedPetId.value;
    if (petId == null) return;
    await feedingRepository.deleteByPet(petId);
  }

  void clearValidation() {
    caloriesInvalid.value = false;
    packageInvalid.value = false;
    manualInvalid.value = false;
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
    unawaited(_petsSub?.cancel());
    unawaited(_plansSub?.cancel());
    unawaited(_weightsSub?.cancel());
    unawaited(_entriesSub?.cancel());
    _petsSub = null;
    _plansSub = null;
    _weightsSub = null;
    _entriesSub = null;
  }
}
