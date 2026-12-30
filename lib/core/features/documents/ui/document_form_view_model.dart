import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/documents/domain/document.dart';
import 'package:petdiary/core/features/documents/domain/document_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:signals/signals.dart';

/// ViewModel формы документа.
class DocumentFormViewModel {
  DocumentFormViewModel({
    required this.repository,
    required this.petRepository,
    required this.attachments,
    this.documentId,
    this.initialPetId,
  });

  final DocumentRepository repository;
  final PetRepository petRepository;
  final AttachmentGateway attachments;
  final int? documentId;
  final int? initialPetId;

  final Signal<Document?> existing = signal(null);
  final Signal<List<Pet>> pets = signal(const []);
  final Signal<bool> loading = signal(false);
  final Signal<bool> saving = signal(false);
  final Signal<bool> titleInvalid = signal(false);
  final Signal<bool> petInvalid = signal(false);
  final Signal<bool> expiresInvalid = signal(false);
  final Signal<bool> saveFailed = signal(false);

  bool _disposed = false;
  bool get isEditing => documentId != null;

  Future<void> init() async {
    loading.value = true;
    try {
      final loadedPets = await petRepository.getAll();
      if (!_disposed) pets.value = loadedPets;
      if (documentId != null) {
        final doc = await repository.findById(documentId!);
        if (!_disposed) existing.value = doc;
      }
    } catch (_) {
      if (!_disposed) saveFailed.value = true;
    } finally {
      if (!_disposed) loading.value = false;
    }
  }

  Future<bool> save({
    required int? petId,
    required String title,
    required DocumentKind kind,
    required LocalDate documentDate,
    required LocalDate? expiresOn,
    required String? filePath,
    required String notes,
  }) async {
    if (_disposed || saving.value) return false;
    final trimmed = title.trim();
    titleInvalid.value = trimmed.isEmpty;
    petInvalid.value = petId == null;
    expiresInvalid.value =
        expiresOn != null && expiresOn.compareTo(documentDate) < 0;
    if (titleInvalid.value || petInvalid.value || expiresInvalid.value) {
      return false;
    }
    saving.value = true;
    saveFailed.value = false;
    try {
      final current = existing.value;
      if (current == null) {
        await repository.create(
          petId: petId!,
          title: trimmed,
          kind: kind,
          documentDate: documentDate,
          expiresOn: expiresOn,
          filePath: filePath,
          notes: notes.trim(),
        );
      } else {
        await repository.update(
          current.copyWith(
            petId: petId!,
            title: trimmed,
            kind: kind,
            documentDate: documentDate,
            expiresOn: expiresOn,
            clearExpires: expiresOn == null,
            filePath: filePath,
            clearFile: filePath == null,
            notes: notes.trim(),
          ),
        );
        final oldFile = current.filePath;
        if (oldFile != null && oldFile != filePath) {
          try {
            await attachments.delete(oldFile);
          } catch (_) {
            // Старое вложение удаляется best effort.
          }
        }
      }
      return true;
    } catch (_) {
      saveFailed.value = true;
      return false;
    } finally {
      saving.value = false;
    }
  }

  Future<void> delete() async {
    final id = documentId;
    if (id == null) return;
    final current = existing.value;
    await repository.delete(id);
    await attachments.delete(current?.filePath);
  }

  void dispose() {
    _disposed = true;
  }
}
