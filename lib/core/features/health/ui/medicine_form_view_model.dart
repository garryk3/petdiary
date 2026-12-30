import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel формы создания/редактирования лекарства.
class MedicineFormViewModel {
  MedicineFormViewModel({required this.repository, this.medicineId});

  final MedicineRepository repository;
  final int? medicineId;

  final Signal<Medicine?> existing = signal(null);
  final Signal<bool> loading = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> saveFailed = signal(false);
  final Signal<bool> nameInvalid = signal(false);
  final Signal<int?> inUseCount = signal(null);

  bool _disposed = false;

  bool get isEditing => medicineId != null;

  Future<void> init() async {
    loading.value = true;
    try {
      if (medicineId != null) {
        final found = await repository.findById(medicineId!);
        if (!_disposed) existing.value = found;
      }
    } catch (_) {
      if (!_disposed) saveFailed.value = true;
    } finally {
      if (!_disposed) loading.value = false;
    }
  }

  Future<bool> save({required String name, required String description}) async {
    if (_disposed || saving.value) return false;
    nameInvalid.value = name.trim().isEmpty;
    if (nameInvalid.value) return false;
    saving.value = true;
    saveFailed.value = false;
    inUseCount.value = null;
    try {
      final current = existing.value;
      if (current == null) {
        await repository.create(
          name: name.trim(),
          description: description.trim(),
        );
      } else {
        await repository.update(
          current.copyWith(name: name.trim(), description: description.trim()),
        );
      }
      return true;
    } catch (_) {
      saveFailed.value = true;
      return false;
    } finally {
      saving.value = false;
    }
  }

  Future<bool> delete() async {
    final id = medicineId;
    if (id == null) return false;
    inUseCount.value = null;
    saveFailed.value = false;
    try {
      await repository.delete(id);
      return true;
    } on MedicineInUseException catch (error) {
      inUseCount.value = error.entriesCount;
      return false;
    } catch (_) {
      saveFailed.value = true;
      return false;
    }
  }

  void dispose() {
    _disposed = true;
  }
}
