import 'dart:async';

import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:signals/signals.dart';

/// ViewModel списка категорий процедур.
class ProcedureCategoriesViewModel {
  ProcedureCategoriesViewModel({required this.repository});

  final ProcedureCategoryRepository repository;

  final Signal<List<ProcedureCategory>> categories = signal(const []);
  final Signal<Map<int, int>> usageCounts = signal(const {});
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<ProcedureCategory>>? _subscription;
  bool _disposed = false;

  void init() {
    _subscription?.cancel();
    loading.value = true;
    failed.value = false;
    _subscription = repository.watchAll().listen(
      (list) async {
        if (_disposed) return;
        categories.value = list;
        loading.value = false;
        final counts = <int, int>{};
        for (final category in list) {
          counts[category.id] = await repository.countProcedures(category.id);
          if (_disposed) return;
        }
        usageCounts.value = counts;
      },
      onError: (Object _) {
        if (_disposed) return;
        failed.value = true;
        loading.value = false;
      },
    );
  }

  void dispose() {
    _disposed = true;
    unawaited(_subscription?.cancel());
    _subscription = null;
  }
}
