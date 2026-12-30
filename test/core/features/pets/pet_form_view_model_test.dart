import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/documents/domain/document.dart';
import 'package:petdiary/core/features/documents/domain/document_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/pets/ui/pet_form_view_model.dart';
import 'package:petdiary/core/media/attachment_service.dart';

import '../../../app/test_app_locator.dart';

void main() {
  test('удаление питомца удаляет вложения его каскадных записей', () async {
    final locator = await buildTestLocator();
    final db = locator.get<AppDatabase>();
    final petRepository = locator.get<PetRepository>();
    final healthRepository = locator.get<HealthRecordRepository>();
    final documentRepository = locator.get<DocumentRepository>();

    Future<String> addAttachment(String name) async {
      final id = await db.attachmentsDao.insertOne(
        AttachmentsCompanion.insert(
          fileName: Value(name),
          mimeType: const Value('image/jpeg'),
          sizeBytes: const Value(3),
          bytes: Uint8List.fromList([1, 2, 3]),
          createdAt: DateTime.utc(2026, 12, 30, 9),
        ),
      );
      return 'db:$id';
    }

    final photo = await addAttachment('pet.jpg');
    final healthFile = await addAttachment('vaccine.jpg');
    final docFile = await addAttachment('doc.pdf');
    final petId = await petRepository.create(
      name: 'Рекс',
      breed: '',
      notes: '',
      emoji: '🐶',
      photoPath: photo,
    );
    await healthRepository.create(
      petId: petId,
      kind: HealthRecordKind.vaccination,
      title: 'Прививка',
      performedOn: const LocalDate(2026, 12, 1),
      attachmentPath: healthFile,
    );
    await documentRepository.create(
      petId: petId,
      title: 'Анализы',
      kind: DocumentKind.tests,
      documentDate: const LocalDate(2026, 12, 1),
      filePath: docFile,
      notes: '',
    );

    final vm = PetFormViewModel(
      repository: petRepository,
      notifications: locator.get<NotificationRepository>(),
      attachments: locator.get<AttachmentGateway>(),
      healthRepository: healthRepository,
      documentRepository: documentRepository,
      petId: petId,
    );
    await vm.init();
    await vm.delete();

    expect(await petRepository.findById(petId), isNull);
    expect(await locator.get<AttachmentGateway>().readBytes(photo), isNull);
    expect(
      await locator.get<AttachmentGateway>().readBytes(healthFile),
      isNull,
    );
    expect(await locator.get<AttachmentGateway>().readBytes(docFile), isNull);

    vm.dispose();
    await db.close();
  });
}
