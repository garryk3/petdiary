import 'dart:async';

import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel журнала дневника.
class DiaryViewModel {
  DiaryViewModel({
    required this.repository,
    required this.petRepository,
    required this.medicineRepository,
  });

  final DiaryEntryRepository repository;
  final PetRepository petRepository;
  final MedicineRepository medicineRepository;

  final Signal<List<DiaryEntry>> entries = signal(const []);
  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<Map<int, Medicine>> medicines = signal(const {});
  final Signal<int?> filterPetId = signal(null);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  bool _filterTouched = false;
  StreamSubscription<List<DiaryEntry>>? _entriesSub;
  StreamSubscription<List<Pet>>? _petsSub;
  StreamSubscription<List<Medicine>>? _medicinesSub;
  bool _disposed = false;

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

  List<DiaryEntry> get visibleEntries {
    final petId = filterPetId.value;
    if (petId == null) return entries.value;
    return [
      for (final entry in entries.value)
        if (entry.petId == petId) entry,
    ];
  }

  void setFilter(int? petId) {
    _filterTouched = true;
    filterPetId.value = petId;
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
