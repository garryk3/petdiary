import 'dart:async';

import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:signals/signals.dart';

/// Фильтр периода записей дневника.
enum DiaryDatePeriod { all, today, week, month, custom }

/// ViewModel журнала дневника с поиском и фильтрами.
class DiaryViewModel {
  DiaryViewModel({
    required this.repository,
    required this.petRepository,
    required this.medicineRepository,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final DiaryEntryRepository repository;
  final PetRepository petRepository;
  final MedicineRepository medicineRepository;
  final DateTime Function() _clock;

  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<Map<int, Medicine>> medicines = signal(const {});
  final Signal<int?> filterPetId = signal(null);
  final Signal<String> query = signal('');
  final Signal<DiaryEntryKind?> filterKind = signal(null);
  final Signal<DiaryDatePeriod> datePeriod = signal(DiaryDatePeriod.all);
  final Signal<LocalDate?> dateFrom = signal(null);
  final Signal<LocalDate?> dateTo = signal(null);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  bool _filterTouched = false;
  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  StreamSubscription<List<Medicine>>? _medicinesSub;
  bool _disposed = false;

  LocalDate get today => LocalDate.fromDateTime(_clock());

  void init() {
    _disposed = false;
    _entriesSub?.cancel();
    _petsSub?.cancel();
    _medicinesSub?.cancel();
    loading.value = true;
    failed.value = false;
    _medicinesSub = medicineRepository.watchAll().listen((list) {
      if (_disposed) return;
      medicines.value = {for (final medicine in list) medicine.id: medicine};
    }, onError: (Object _) {});
    _petsSub = petRepository.watchAll().listen(
      (list) {
        if (_disposed) return;
        pets.value = {for (final pet in list) pet.id: pet};
        final current = filterPetId.value;
        if (!_filterTouched && list.isNotEmpty) {
          filterPetId.value = list.first.id;
        } else if (current != null && !pets.value.containsKey(current)) {
          filterPetId.value = list.isEmpty ? null : list.first.id;
        }
      },
      onError: (Object _) {
        if (_disposed) return;
        failed.value = true;
        loading.value = false;
      },
    );
    _entriesSub = repository.watchAll().listen(
      (list) {
        if (_disposed) return;
        entries.value = list;
        loading.value = false;
        failed.value = false;
      },
      onError: (Object _) {
        if (_disposed) return;
        failed.value = true;
        loading.value = false;
      },
    );
  }

  bool get hasActiveFilters =>
      query.value.trim().isNotEmpty ||
      filterKind.value != null ||
      datePeriod.value != DiaryDatePeriod.all;

  int get activeFilterCount =>
      (query.value.trim().isNotEmpty ? 1 : 0) +
      (filterKind.value != null ? 1 : 0) +
      (datePeriod.value != DiaryDatePeriod.all ? 1 : 0);

  bool _matchesDate(LocalDate date) {
    final current = today;
    switch (datePeriod.value) {
      case DiaryDatePeriod.all:
        return true;
      case DiaryDatePeriod.today:
        return date == current;
      case DiaryDatePeriod.week:
        final start = current.addDays(-6);
        return date.compareTo(start) >= 0 && date.compareTo(current) <= 0;
      case DiaryDatePeriod.month:
        final start = current.addDays(-29);
        return date.compareTo(start) >= 0 && date.compareTo(current) <= 0;
      case DiaryDatePeriod.custom:
        final from = dateFrom.value;
        final to = dateTo.value;
        if (from != null && date.compareTo(from) < 0) return false;
        if (to != null && date.compareTo(to) > 0) return false;
        return true;
    }
  }

  List<DiaryEntry> get visibleEntries {
    final petId = filterPetId.value;
    final kind = filterKind.value;
    final needle = query.value.trim().toLowerCase();
    return [
      for (final entry in entries.value)
        if ((petId == null || entry.petId == petId) &&
            (kind == null || entry.kind == kind) &&
            (needle.isEmpty ||
                entry.title.toLowerCase().contains(needle) ||
                entry.notes.toLowerCase().contains(needle)) &&
            _matchesDate(LocalDate.fromDateTime(entry.occurredAt.toLocal())))
          entry,
    ];
  }

  void setFilter(int? petId) {
    _filterTouched = true;
    filterPetId.value = petId;
  }

  void setQuery(String value) => query.value = value;

  void setKind(DiaryEntryKind? kind) => filterKind.value = kind;

  void setDatePeriod(DiaryDatePeriod period) {
    datePeriod.value = period;
    if (period == DiaryDatePeriod.custom) {
      final current = today;
      dateFrom.value ??= current.addDays(-29);
      dateTo.value ??= current;
    }
  }

  void setDateFrom(LocalDate value) {
    dateFrom.value = value;
    datePeriod.value = DiaryDatePeriod.custom;
  }

  void setDateTo(LocalDate value) {
    dateTo.value = value;
    datePeriod.value = DiaryDatePeriod.custom;
  }

  void resetFilters() {
    query.value = '';
    filterKind.value = null;
    datePeriod.value = DiaryDatePeriod.all;
    dateFrom.value = null;
    dateTo.value = null;
  }

  Future<void> delete(int id) => repository.delete(id);

  void dispose() {
    _disposed = true;
    unawaited(_entriesSub?.cancel());
    unawaited(_petsSub?.cancel());
    unawaited(_medicinesSub?.cancel());
    _entriesSub = null;
    _petsSub = null;
    _medicinesSub = null;
  }
}
