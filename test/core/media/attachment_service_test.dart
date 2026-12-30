import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/media/attachment_service.dart';

void main() {
  late AppDatabase db;
  late AttachmentService service;
  late Directory tempDir;

  setUp(() async {
    db = AppDatabase(executor: NativeDatabase.memory());
    service = AttachmentService(
      dao: db.attachmentsDao,
      clock: () => DateTime.utc(2026, 12, 30, 9),
    );
    tempDir = await Directory.systemTemp.createTemp('petdiary_attachments_');
  });

  tearDown(() async {
    await db.close();
    try {
      await tempDir.delete(recursive: true);
    } on FileSystemException {
      // best effort
    }
  });

  test('isDatabaseRef распознаёт ссылки на BLOB и файловые пути', () {
    expect(AttachmentService.isDatabaseRef('db:42'), isTrue);
    expect(AttachmentService.isDatabaseRef('/tmp/photo.jpg'), isFalse);
    expect(AttachmentService.isDatabaseRef(null), isFalse);
  });

  test('вложение в БД читается по db:<id> и удаляется из таблицы', () async {
    final bytes = Uint8List.fromList([1, 2, 3, 4, 5]);
    final id = await db.attachmentsDao.insertOne(
      AttachmentsCompanion.insert(
        fileName: const Value('photo.jpg'),
        mimeType: const Value('image/jpeg'),
        sizeBytes: Value(bytes.length),
        bytes: bytes,
        createdAt: DateTime.utc(2026, 12, 30, 9),
      ),
    );
    final ref = 'db:$id';

    expect(await service.readBytes(ref), bytes);
    final row = await db.attachmentsDao.findById(id);
    expect(row?.fileName, 'photo.jpg');
    expect(row?.mimeType, 'image/jpeg');
    expect(row?.sizeBytes, 5);

    await service.delete(ref);
    expect(await db.attachmentsDao.findById(id), isNull);
    expect(await service.readBytes(ref), isNull);
  });

  test('битые и отсутствующие ссылки возвращают null', () async {
    expect(await service.readBytes(null), isNull);
    expect(await service.readBytes(''), isNull);
    expect(await service.readBytes('db:abc'), isNull);
    expect(await service.readBytes('db:9999'), isNull);
    expect(await service.readBytes('${tempDir.path}/missing.bin'), isNull);
  });

  test('старый файловый путь читается и удаляется как обычный файл', () async {
    final file = File('${tempDir.path}/legacy.bin');
    final bytes = Uint8List.fromList([9, 8, 7]);
    await file.writeAsBytes(bytes);

    expect(await service.readBytes(file.path), bytes);

    await service.delete(file.path);
    expect(await file.exists(), isFalse);
    expect(await service.readBytes(file.path), isNull);
  });

  test('displayName отдаёт имя файла вместо ссылки db:<id>', () async {
    final bytes = Uint8List.fromList([1, 2, 3]);
    final id = await db.attachmentsDao.insertOne(
      AttachmentsCompanion.insert(
        fileName: const Value('справка.pdf'),
        mimeType: const Value('application/pdf'),
        sizeBytes: Value(bytes.length),
        bytes: bytes,
        createdAt: DateTime.utc(2026, 12, 30, 9),
      ),
    );

    expect(await service.displayName('db:$id'), 'справка.pdf');
    expect(
      await service.displayName('${tempDir.path}/legacy.bin'),
      'legacy.bin',
    );
    expect(await service.displayName('db:9999'), isNull);
    expect(await service.displayName(null), isNull);
    expect(await service.displayName(''), isNull);
  });
}
