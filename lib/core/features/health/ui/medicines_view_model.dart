import 'dart:async';

import 'package:petdiary/core/features/health/domain/medicine.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel списка справочника лекарств.
class MedicinesViewModel {
  MedicinesViewModel({required this.repository});

  final MedicineRepository repository;

  final Signal<List<Medicine>> medicines = signal(const []);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<Medicine>>? _subscription;
  bool _disposed = false;

  void init() {
    _disposed = false;
    _subscription?.cancel();
    loading.value = true;
    failed.value = false;
    _subscription = repository.watchAll().listen(
      (list) {
        if (_disposed) return;
        medicines.value = list;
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

  void dispose() {
    _disposed = true;
    unawaited(_subscription?.cancel());
    _subscription = null;
  }
}
