import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/weight/domain/weight_entry.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:signals/signals.dart';

/// Ближайшее вхождение процедуры категории «Здоровье».
final class HealthProcedureItem {
  const HealthProcedureItem({
    required this.procedure,
    required this.occurrence,
    required this.category,
  });

  final Procedure procedure;
  final ProcedureOccurrence occurrence;
  final ProcedureCategory category;
}

/// ViewModel страницы «Здоровье» активного питомца.
class HealthViewModel {
  HealthViewModel({
    required this.occurrenceRepository,
    required this.procedureRepository,
    required this.categoryRepository,
    required this.diaryRepository,
    required this.healthRepository,
    required this.weightRepository,
    required this.petRepository,
    required this.activePet,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final ProcedureOccurrenceRepository occurrenceRepository;
  final ProcedureRepository procedureRepository;
  final ProcedureCategoryRepository categoryRepository;
  final DiaryEntryRepository diaryRepository;
  final HealthRecordRepository healthRepository;
  final WeightRepository weightRepository;
  final PetRepository petRepository;
  final ActivePetController activePet;
  final DateTime Function() _clock;

  final Signal<List<ProcedureOccurrence>> occurrences = signal(const []);
  final Signal<Map<int, Procedure>> procedures = signal(const {});
  final Signal<Map<int, ProcedureCategory>> categories = signal(const {});
  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<List<HealthRecord>> healthRecords = signal(const []);
  final Signal<List<WeightEntry>> weights = signal(const []);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);
  final Signal<bool> weightEntryInvalid = signal(false);

  StreamSubscription<List<ProcedureOccurrence>>? _occurrencesSub;
  StreamSubscription<List<Procedure>>? _proceduresSub;
  StreamSubscription<List<ProcedureCategory>>? _categoriesSub;
  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<HealthRecord>>? _healthSub;
  StreamSubscription<List<WeightEntry>>? _weightsSub;
  int _initialPending = 6;
  bool _disposed = false;

  LocalDate get today => LocalDate.fromDateTime(_clock());

  int? get activePetId => activePet.activePetId.value;

  bool get hasPets => activePet.pets.value.isNotEmpty;

  Pet? get activePetValue => activePet.activePet;

  void init() {
    _disposed = false;
    activePet.init();
    _occurrencesSub?.cancel();
    _proceduresSub?.cancel();
    _categoriesSub?.cancel();
    _entriesSub?.cancel();
    _healthSub?.cancel();
    _weightsSub?.cancel();
    _initialPending = 6;
    loading.value = true;
    failed.value = false;
    final now = _clock();
    final start = DateTime(now.year, now.month, now.day).toUtc();
    _occurrencesSub = occurrenceRepository.watchPlannedFrom(start).listen((
      list,
    ) {
      if (_disposed) return;
      occurrences.value = list;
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

  /// Ближайшие запланированные вхождения процедур категории «Здоровье»
  /// активного питомца; повторяющиеся процедуры показываются один раз —
  /// ближайшим вхождением.
  List<HealthProcedureItem> get upcomingHealthProcedures {
    final id = activePetId;
    if (id == null) return const [];
    final current = today;
    final items = <HealthProcedureItem>[];
    for (final occurrence in occurrences.value) {
      if (!occurrence.isPlanned) continue;
      final procedure = procedures.value[occurrence.procedureId];
      if (procedure == null) continue;
      if (!procedure.active) continue;
      if (procedure.petId != id) continue;
      final category = categories.value[procedure.categoryId];
      if (category == null || !category.isHealth) continue;
      final date = LocalDate.fromDateTime(occurrence.scheduledAt.toLocal());
      if (date.compareTo(current) < 0) continue;
      items.add(
        HealthProcedureItem(
          procedure: procedure,
          occurrence: occurrence,
          category: category,
        ),
      );
    }
    items.sort(
      (a, b) => a.occurrence.scheduledAt.compareTo(b.occurrence.scheduledAt),
    );
    final seen = <int>{};
    return [
      for (final item in items)
        if (seen.add(item.procedure.id)) item,
    ];
  }

  /// Записи «Прививки и обработки» активного питомца: ближайшие сверху.
  List<HealthRecord> get healthRecordsForActivePet {
    final id = activePetId;
    if (id == null) return const [];
    final list = [
      for (final record in healthRecords.value)
        if (record.petId == id) record,
    ];
    list.sort((a, b) {
      final aNext = a.nextDate;
      final bNext = b.nextDate;
      if (aNext != null && bNext != null) {
        final byNext = aNext.compareTo(bNext);
        if (byNext != 0) return byNext;
        return b.performedOn.compareTo(a.performedOn);
      }
      if (aNext != null) return -1;
      if (bNext != null) return 1;
      return b.performedOn.compareTo(a.performedOn);
    });
    return list;
  }

  /// История взвешиваний активного питомца (новые сверху).
  List<WeightEntry> get weightsForActivePet {
    final id = activePetId;
    if (id == null) return const [];
    final list = [
      for (final entry in weights.value)
        if (entry.petId == id) entry,
    ];
    list.sort((a, b) {
      final byDate = b.measuredOn.compareTo(a.measuredOn);
      return byDate != 0 ? byDate : b.id.compareTo(a.id);
    });
    return list;
  }

  int? get latestWeightGrams {
    final list = weightsForActivePet;
    if (list.isNotEmpty) return list.first.weightGrams;
    final fallback = activePetValue?.weightGrams;
    return fallback != null && fallback > 0 ? fallback : null;
  }

  Future<bool> addWeight({
    required LocalDate measuredOn,
    required String weightRaw,
    required String note,
  }) async {
    final id = activePetId;
    if (_disposed || id == null) return false;
    final grams = _parseWeight(weightRaw);
    weightEntryInvalid.value = grams == null;
    if (grams == null) return false;
    try {
      await weightRepository.create(
        petId: id,
        measuredOn: measuredOn,
        weightGrams: grams,
        note: note.trim(),
      );
      await _syncLatestWeight(id);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _syncLatestWeight(int petId) async {
    final pet = await petRepository.findById(petId);
    if (pet == null) return;
    final all = await weightRepository.getAll();
    final list = all.where((entry) => entry.petId == petId).toList();
    if (list.isEmpty) return;
    list.sort((a, b) {
      final byDate = a.measuredOn.compareTo(b.measuredOn);
      return byDate != 0 ? byDate : a.id.compareTo(b.id);
    });
    final latest = list.last;
    if (pet.weightGrams == latest.weightGrams) return;
    await petRepository.update(pet.copyWith(weightGrams: latest.weightGrams));
  }

  static int? _parseWeight(String raw) {
    final text = raw.trim().replaceAll(',', '.');
    if (text.isEmpty) return null;
    final value = double.tryParse(text);
    if (value == null || value <= 0 || value > 500) return null;
    return (value * 1000).round();
  }

  List<DiaryEntry> get _activeEntries {
    final id = activePetId;
    if (id == null) return const [];
    return [
      for (final entry in entries.value)
        if (entry.petId == id) entry,
    ];
  }

  /// Последние записи дневника активного питомца видов «симптом» и «визит».
  List<DiaryEntry> get recentSymptomVetEntries {
    final list = [
      for (final entry in _activeEntries)
        if (entry.kind == DiaryEntryKind.symptom ||
            entry.kind == DiaryEntryKind.vet)
          entry,
    ];
    list.sort((a, b) {
      final byDate = b.occurredAt.compareTo(a.occurredAt);
      return byDate != 0 ? byDate : b.id.compareTo(a.id);
    });
    return list.take(5).toList();
  }

  void dispose() {
    _disposed = true;
    unawaited(_occurrencesSub?.cancel());
    unawaited(_proceduresSub?.cancel());
    unawaited(_categoriesSub?.cancel());
    unawaited(_entriesSub?.cancel());
    unawaited(_healthSub?.cancel());
    unawaited(_weightsSub?.cancel());
    _occurrencesSub = null;
    _proceduresSub = null;
    _categoriesSub = null;
    _entriesSub = null;
    _healthSub = null;
    _weightsSub = null;
  }
}
