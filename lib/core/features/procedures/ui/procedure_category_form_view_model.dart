import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:signals/signals.dart';

/// ViewModel формы категории процедур.
class ProcedureCategoryFormViewModel {
  ProcedureCategoryFormViewModel({required this.repository, this.categoryId});

  final ProcedureCategoryRepository repository;
  final int? categoryId;

  final Signal<ProcedureCategory?> existing = signal(null);
  final Signal<bool> loading = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> nameInvalid = signal(false);
  final Signal<bool> saveFailed = signal(false);
  final Signal<int?> blockedByUsage = signal(null);
  final Signal<bool> systemProtected = signal(false);

  bool _disposed = false;
  bool get isEditing => categoryId != null;

  Future<void> init() async {
    if (categoryId == null) return;
    loading.value = true;
    try {
      final category = await repository.findById(categoryId!);
      if (!_disposed) existing.value = category;
    } catch (_) {
      if (!_disposed) saveFailed.value = true;
    } finally {
      if (!_disposed) loading.value = false;
    }
  }

  Future<bool> save({
    required String name,
    required String iconKey,
    required ProcedureCategoryKind kind,
  }) async {
    if (_disposed || saving.value) return false;
    final trimmed = name.trim();
    nameInvalid.value = trimmed.isEmpty;
    if (nameInvalid.value) return false;
    saving.value = true;
    saveFailed.value = false;
    try {
      final effectiveIcon = iconKey.trim().isEmpty
          ? 'pawPrint'
          : iconKey.trim();
      final current = existing.value;
      if (current == null) {
        await repository.create(
          name: trimmed,
          iconKey: effectiveIcon,
          kind: kind,
        );
      } else {
        await repository.update(
          current.copyWith(
            name: current.isSystem ? current.name : trimmed,
            iconKey: effectiveIcon,
            kind: current.isSystem ? current.kind : kind,
          ),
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
    final id = categoryId;
    if (id == null) return false;
    systemProtected.value = false;
    try {
      await repository.delete(id);
      return true;
    } on ProcedureCategorySystemException {
      systemProtected.value = true;
      return false;
    } on ProcedureCategoryInUseException catch (error) {
      blockedByUsage.value = error.proceduresCount;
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
