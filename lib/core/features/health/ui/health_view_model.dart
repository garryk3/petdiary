import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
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
    required this.healthRepository,
    required this.diaryRepository,
    required this.medicineRepository,
    required this.activePet,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final ProcedureOccurrenceRepository occurrenceRepository;
  final ProcedureRepository procedureRepository;
  final ProcedureCategoryRepository categoryRepository;
  final HealthRecordRepository healthRepository;
  final DiaryEntryRepository diaryRepository;
  final MedicineRepository medicineRepository;
  final ActivePetController activePet;
  final DateTime Function() _clock;

  final Signal<List<ProcedureOccurrence>> occurrences = signal(const []);
  final Signal<Map<int, Procedure>> procedures = signal(const {});
  final Signal<Map<int, ProcedureCategory>> categories = signal(const {});
  final Signal<List<HealthRecord>> healthRecords = signal(const []);
  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<Map<int, Medicine>> medicines = signal(const {});
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<ProcedureOccurrence>>? _occurrencesSub;
  StreamSubscription<List<Procedure>>? _proceduresSub;
  StreamSubscription<List<ProcedureCategory>>? _categoriesSub;
  StreamSubscription<List<HealthRecord>>? _healthSub;
  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<Medicine>>? _medicinesSub;
  int _initialPending = 6;
  bool _disposed = false;

  LocalDate get today => LocalDate.fromDateTime(_clock());

  int? get activePetId => activePet.activePetId.value;

  Pet? get activePetValue => activePet.activePet;

  void init() {
    _disposed = false;
    activePet.init();
    _occurrencesSub?.cancel();
    _proceduresSub?.cancel();
    _categoriesSub?.cancel();
    _healthSub?.cancel();
    _entriesSub?.cancel();
    _medicinesSub?.cancel();
    _initialPending = 6;
    loading.value = true;
    failed.value = false;
    final now = _clock();
    final start = DateTime(now.year, now.month, now.day).toUtc();
    final end = DateTime(now.year, now.month, now.day + 61).toUtc();
    _occurrencesSub = occurrenceRepository.watchBetween(start, end).listen((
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
    _healthSub = healthRepository.watchAll().listen((list) {
      if (_disposed) return;
      healthRecords.value = list;
      _markLoaded();
    }, onError: _onError);
    _entriesSub = diaryRepository.watchAll().listen((list) {
      if (_disposed) return;
      entries.value = list;
      _markLoaded();
    }, onError: _onError);
    _medicinesSub = medicineRepository.watchAll().listen((list) {
      if (_disposed) return;
      medicines.value = {for (final m in list) m.id: m};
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

  bool _belongsToActivePet(Procedure procedure) {
    final id = activePetId;
    if (id == null) return procedure.petId == null;
    return procedure.petId == null || procedure.petId == id;
  }

  /// Ближайшие запланированные вхождения процедур категории «Здоровье»;
  /// повторяющиеся процедуры показываются один раз — ближайшим вхождением.
  List<HealthProcedureItem> get upcomingHealthProcedures {
    final current = today;
    final items = <HealthProcedureItem>[];
    for (final occurrence in occurrences.value) {
      if (!occurrence.isPlanned) continue;
      final procedure = procedures.value[occurrence.procedureId];
      if (procedure == null) continue;
      if (!procedure.active) continue;
      if (!_belongsToActivePet(procedure)) continue;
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

  List<DiaryEntry> get _activeEntries {
    final id = activePetId;
    if (id == null) return const [];
    return [
      for (final entry in entries.value)
        if (entry.petId == id) entry,
    ];
  }

  /// Записи ветпаспорта активного питомца: с ближайшей датой сверху.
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

  /// Последние записи дневника активного питомца вида «лекарство».
  List<DiaryEntry> get recentMedicationEntries {
    final list = [
      for (final entry in _activeEntries)
        if (entry.kind == DiaryEntryKind.medication) entry,
    ];
    list.sort((a, b) {
      final byDate = b.occurredAt.compareTo(a.occurredAt);
      return byDate != 0 ? byDate : b.id.compareTo(a.id);
    });
    return list.take(5).toList();
  }

  String? medicineNameFor(DiaryEntry entry) {
    final id = entry.medicineId;
    if (id == null) return null;
    return medicines.value[id]?.name;
  }

  void dispose() {
    _disposed = true;
    unawaited(_occurrencesSub?.cancel());
    unawaited(_proceduresSub?.cancel());
    unawaited(_categoriesSub?.cancel());
    unawaited(_healthSub?.cancel());
    unawaited(_entriesSub?.cancel());
    unawaited(_medicinesSub?.cancel());
    _occurrencesSub = null;
    _proceduresSub = null;
    _categoriesSub = null;
    _healthSub = null;
    _entriesSub = null;
    _medicinesSub = null;
  }
}
