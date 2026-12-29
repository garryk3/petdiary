import 'dart:async';

import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:signals/signals.dart';

/// ViewModel списка питомцев.
class PetsViewModel {
  PetsViewModel({required this.repository});

  final PetRepository repository;

  final Signal<List<Pet>> pets = signal(const []);
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<Pet>>? _subscription;
  bool _disposed = false;

  void init() {
    _subscription?.cancel();
    loading.value = true;
    failed.value = false;
    _subscription = repository.watchAll().listen(
      (list) {
        if (_disposed) return;
        pets.value = list;
        loading.value = false;
        failed.value = false;
      },
      onError: (Object _) {
        if (_disposed) return;
        loading.value = false;
        failed.value = true;
      },
    );
  }

  Future<void> delete(int id) => repository.delete(id);

  void dispose() {
    _disposed = true;
    unawaited(_subscription?.cancel());
    _subscription = null;
  }
}
