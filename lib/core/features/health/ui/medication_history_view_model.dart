import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:signals/signals.dart';

/// Фильтр периода истории приёма лекарств.
enum MedicationHistoryPeriod { all, custom }

/// ViewModel отдельной страницы истории приёма лекарств активного питомца.
class MedicationHistoryViewModel {
  MedicationHistoryViewModel({
    required this.diaryRepository,
    required this.medicineRepository,
    required this.activePet,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DiaryEntryRepository diaryRepository;
  final MedicineRepository medicineRepository;
  final ActivePetController activePet;
  final DateTime Function() _clock;

  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<Map<int, Medicine>> medicines = signal(const {});
  final Signal<MedicationHistoryPeriod> period = signal(
    MedicationHistoryPeriod.all,
  );
  final Signal<LocalDate?> dateFrom = signal(null);
  final Signal<LocalDate?> dateTo = signal(null);
  final Signal<int> limit = signal(pageSize);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  static const int pageSize = 20;

  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<Medicine>>? _medicinesSub;
  int _initialPending = 2;
  bool _disposed = false;

  LocalDate get today => LocalDate.fromDateTime(_clock());

  void init() {
    _disposed = false;
    _entriesSub?.cancel();
    _medicinesSub?.cancel();
    activePet.init();
    _initialPending = 2;
    limit.value = pageSize;
    loading.value = true;
    failed.value = false;
    _entriesSub = diaryRepository.watchAll().listen((list) {
      if (_disposed) return;
      entries.value = list;
      _markLoaded();
    }, onError: _onError);
    _medicinesSub = medicineRepository.watchAll().listen((list) {
      if (_disposed) return;
      medicines.value = {for (final medicine in list) medicine.id: medicine};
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

  bool get hasPets => activePet.pets.value.isNotEmpty;

  bool _inPeriod(LocalDate date) {
    if (period.value == MedicationHistoryPeriod.all) return true;
    final from = dateFrom.value;
    final to = dateTo.value;
    if (from != null && date.compareTo(from) < 0) return false;
    if (to != null && date.compareTo(to) > 0) return false;
    return true;
  }

  /// Записи дневника вида «лекарство» активного питомца (новые сверху).
  List<DiaryEntry> get filteredEntries {
    final id = activePetId;
    if (id == null) return const [];
    final result = [
      for (final entry in entries.value)
        if (entry.petId == id &&
            entry.kind == DiaryEntryKind.medication &&
            _inPeriod(LocalDate.fromDateTime(entry.occurredAt.toLocal())))
          entry,
    ];
    result.sort((a, b) {
      final byDate = b.occurredAt.compareTo(a.occurredAt);
      return byDate != 0 ? byDate : b.id.compareTo(a.id);
    });
    return result;
  }

  /// Видимая страница истории (пагинация по 20).
  List<DiaryEntry> get visibleEntries {
    final all = filteredEntries;
    final current = limit.value;
    return all.length <= current ? all : all.sublist(0, current);
  }

  bool get hasMore => filteredEntries.length > limit.value;

  void loadMore() {
    if (!hasMore) return;
    limit.value = limit.value + pageSize;
  }

  String? medicineNameFor(DiaryEntry entry) {
    final id = entry.medicineId;
    if (id == null) return null;
    return medicines.value[id]?.name;
  }

  void setPeriod(MedicationHistoryPeriod value) {
    period.value = value;
    if (value == MedicationHistoryPeriod.custom) {
      final current = today;
      dateFrom.value ??= current.addDays(-29);
      dateTo.value ??= current;
    }
    limit.value = pageSize;
  }

  void setDateFrom(LocalDate value) {
    dateFrom.value = value;
    period.value = MedicationHistoryPeriod.custom;
    limit.value = pageSize;
  }

  void setDateTo(LocalDate value) {
    dateTo.value = value;
    period.value = MedicationHistoryPeriod.custom;
    limit.value = pageSize;
  }

  void dispose() {
    _disposed = true;
    unawaited(_entriesSub?.cancel());
    unawaited(_medicinesSub?.cancel());
    _entriesSub = null;
    _medicinesSub = null;
  }
}
