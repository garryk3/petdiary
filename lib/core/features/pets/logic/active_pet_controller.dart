import 'dart:async';

import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:signals/signals.dart';

/// Глобально выбранный («активный») питомец.
///
/// По умолчанию это первый добавленный питомец (минимальный id). Смена
/// происходит из шапки Главной; все экраны читают одни и те же сигналы.
class ActivePetController {
  ActivePetController({required this.repository});

  final PetRepository repository;

  final Signal<List<Pet>> pets = signal(const []);
  final Signal<int?> activePetId = signal(null);
  final Signal<bool> ready = signal(false);

  StreamSubscription<List<Pet>>? _subscription;
  bool _started = false;
  bool _disposed = false;

  void init() {
    if (_started || _disposed) return;
    _started = true;
    _subscription = repository.watchAll().listen(
      (list) {
        if (_disposed) return;
        pets.value = list;
        final current = activePetId.value;
        if (list.isEmpty) {
          activePetId.value = null;
        } else if (current == null || !list.any((pet) => pet.id == current)) {
          activePetId.value = list.first.id;
        }
        ready.value = true;
      },
      onError: (Object _) {
        if (_disposed) return;
        ready.value = true;
      },
    );
  }

  Pet? get activePet {
    final id = activePetId.value;
    if (id == null) return null;
    for (final pet in pets.value) {
      if (pet.id == id) return pet;
    }
    return null;
  }

  int? get activeId => activePetId.value;

  void select(int id) {
    if (pets.value.any((pet) => pet.id == id)) {
      activePetId.value = id;
    }
  }

  void dispose() {
    _disposed = true;
    unawaited(_subscription?.cancel());
    _subscription = null;
  }
}
