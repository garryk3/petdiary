import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/documents/domain/document.dart';
import 'package:petdiary/core/features/documents/domain/document_repository.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel главного экрана: сводка дня, процедуры, забота и напоминания.
class HomeViewModel {
  HomeViewModel({
    required this.diaryRepository,
    required this.petRepository,
    required this.healthRepository,
    required this.weightRepository,
    required this.feedingRepository,
    required this.documentRepository,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DiaryEntryRepository diaryRepository;
  final PetRepository petRepository;
  final HealthRecordRepository healthRepository;
  final WeightRepository weightRepository;
  final FeedingRepository feedingRepository;
  final DocumentRepository documentRepository;
  final DateTime Function() _clock;

  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<List<Pet>> pets = signal(const []);
  final Signal<List<HealthRecord>> healthRecords = signal(const []);
  final Signal<List<WeightEntry>> weights = signal(const []);
  final Signal<List<FeedingPlan>> feedingPlans = signal(const []);
  final Signal<List<Document>> documents = signal(const []);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  StreamSubscription<List<HealthRecord>>? _healthSub;
  StreamSubscription<List<WeightEntry>>? _weightsSub;
  StreamSubscription<List<FeedingPlan>>? _plansSub;
  StreamSubscription<List<Document>>? _documentsSub;
  int _initialPending = 6;
  bool _disposed = false;

  void init() {
    _cancelSubs();
    _initialPending = 6;
    loading.value = true;
    failed.value = false;
    _petsSub = petRepository.watchAll().listen((list) {
      if (_disposed) return;
      pets.value = list;
      _markLoaded();
    }, onError: _onError);
    _entriesSub = diaryRepository.watchAll().listen((list) {
      if (_disposed) return;
      entries.value = list;
      _markLoaded();
    }, onError: _onError);
    _healthSub = healthRepository.watchAll().listen((list) {
      if (_disposed) return;
      healthRecords.value = list;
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
    _documentsSub = documentRepository.watchAll().listen((list) {
      if (_disposed) return;
      documents.value = list;
      _markLoaded();
    }, onError: _onError);
  }

  void _cancelSubs() {
    unawaited(_entriesSub?.cancel());
    unawaited(_petsSub?.cancel());
    unawaited(_healthSub?.cancel());
    unawaited(_weightsSub?.cancel());
    unawaited(_plansSub?.cancel());
    unawaited(_documentsSub?.cancel());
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

  LocalDate get today => LocalDate.fromDateTime(_clock());

  List<DiaryEntry> get todayEntries => [
    for (final entry in entries.value)
      if (LocalDate.fromDateTime(entry.occurredAt.toLocal()) == today) entry,
  ];

  int get walksToday =>
      todayEntries.where((entry) => entry.kind == DiaryEntryKind.walk).length;

  List<DiaryEntry> get recentEntries => entries.value.take(5).toList();

  Pet? get primaryPet => pets.value.isEmpty ? null : pets.value.first;

  int get overdueHealthCount => healthRecords.value
      .where((r) => r.statusOn(today) == HealthStatus.overdue)
      .length;

  int get dueSoonHealthCount => healthRecords.value
      .where((r) => r.statusOn(today) == HealthStatus.dueSoon)
      .length;

  List<HealthRecord> get upcomingProcedures {
    final list = [
      for (final record in healthRecords.value)
        if (record.nextDate != null &&
            record.statusOn(today) != HealthStatus.done)
          record,
    ];
    list.sort((a, b) => a.nextDate!.compareTo(b.nextDate!));
    return list.take(3).toList();
  }

  int? get latestWeightGramsForPrimary {
    final pet = primaryPet;
    if (pet == null) return null;
    final list = [
      for (final entry in weights.value)
        if (entry.petId == pet.id) entry,
    ];
    if (list.isEmpty) return pet.weightGrams;
    list.sort((a, b) {
      final byDate = a.measuredOn.compareTo(b.measuredOn);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });
    return list.last.weightGrams;
  }

  FeedingPlan? get feedingPlanForPrimary {
    final pet = primaryPet;
    if (pet == null) return null;
    for (final plan in feedingPlans.value) {
      if (plan.petId == pet.id) return plan;
    }
    return null;
  }

  FeedingNorm? get feedingNormForPrimary {
    final pet = primaryPet;
    final plan = feedingPlanForPrimary;
    final weightGrams = latestWeightGramsForPrimary;
    if (pet == null || plan == null || weightGrams == null) return null;
    final birth = pet.birthDate;
    return FeedingCalculator.calculate(
      weightKg: weightGrams / 1000,
      ageMonths: birth == null
          ? null
          : ageInMonths(DateTime(birth.year, birth.month, birth.day), _clock()),
      sterilized: pet.sterilized,
      activity: plan.activityLevel,
      caloriesPer100g: plan.caloriesPer100g,
      manualNormGramsPerDay: plan.manualNormGramsPerDay,
    );
  }

  int get documentsCountForPrimary {
    final pet = primaryPet;
    if (pet == null) return 0;
    return documents.value.where((d) => d.petId == pet.id).length;
  }

  bool isBirthdayToday(Pet pet) {
    final birth = pet.birthDate;
    if (birth == null) return false;
    final now = _clock();
    return birth.month == now.month && birth.day == now.day;
  }

  void dispose() {
    _disposed = true;
    _cancelSubs();
    _entriesSub = null;
    _petsSub = null;
    _healthSub = null;
    _weightsSub = null;
    _plansSub = null;
    _documentsSub = null;
  }
}
