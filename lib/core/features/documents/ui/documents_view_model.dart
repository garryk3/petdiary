import 'dart:async';

import 'package:petdiary/core/features/documents/domain/document.dart';
import 'package:petdiary/core/features/documents/domain/document_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:signals/signals.dart';

/// ViewModel списка документов активного питомца.
class DocumentsViewModel {
  DocumentsViewModel({
    required this.repository,
    required this.petRepository,
    required this.attachments,
    required this.activePet,
  });

  final DocumentRepository repository;
  final PetRepository petRepository;
  final AttachmentGateway attachments;
  final ActivePetController activePet;

  final Signal<List<Document>> documents = signal(const []);
  final Signal<Map<int, Pet>> pets = signal(const {});
  final Signal<bool> loading = signal(true);
  final Signal<bool> failed = signal(false);

  StreamSubscription<List<Document>>? _documentsSub;
  StreamSubscription<List<Pet>>? _petsSub;
  void Function()? _activePetEffect;
  List<Document> _allDocuments = const [];
  int _initialPending = 2;
  bool _disposed = false;

  void init() {
    _documentsSub?.cancel();
    _petsSub?.cancel();
    _activePetEffect?.call();
    activePet.init();
    _initialPending = 2;
    loading.value = true;
    failed.value = false;
    _activePetEffect = effect(() {
      activePet.activePetId.value;
      _refreshFiltered();
    });
    _petsSub = petRepository.watchAll().listen((list) {
      if (_disposed) return;
      pets.value = {for (final pet in list) pet.id: pet};
      _markLoaded();
    }, onError: _onError);
    _documentsSub = repository.watchAll().listen((list) {
      if (_disposed) return;
      _allDocuments = list;
      _refreshFiltered();
      _markLoaded();
    }, onError: _onError);
  }

  void _refreshFiltered() {
    if (_disposed) return;
    final id = activePet.activePetId.value;
    if (id == null) {
      documents.value = const [];
      return;
    }
    documents.value = [
      for (final document in _allDocuments)
        if (document.petId == id) document,
    ];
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

  Future<void> delete(Document document) async {
    await repository.delete(document.id);
    await attachments.delete(document.filePath);
  }

  void dispose() {
    _disposed = true;
    _activePetEffect?.call();
    _activePetEffect = null;
    unawaited(_documentsSub?.cancel());
    unawaited(_petsSub?.cancel());
    _documentsSub = null;
    _petsSub = null;
  }
}
