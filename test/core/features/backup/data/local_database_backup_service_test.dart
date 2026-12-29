import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/features/backup/data/local_database_backup_service.dart';
import 'package:petdiary/core/features/backup/domain/backup_exception.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  late Directory dir;
  late String path;

  AppDatabase open() => AppDatabase(executor: NativeDatabase(File(path)));

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('petdiary_backup_test_');
    path = '${dir.path}/petdiary.sqlite';
  });

  tearDown(() async {
    try {
      await dir.delete(recursive: true);
    } on FileSystemException {
      // best effort
    }
  });

  LocalDatabaseBackupService service(
    AppDatabase Function() database, {
    BackupFailInjector? failOn,
  }) => LocalDatabaseBackupService(
    databaseProvider: database,
    databasePath: () async => path,
    closeDatabase: () async => database().close(),
    failOn: failOn,
    tempDirectory: () async => dir,
  );

  Future<int> addPet(AppDatabase db, String name) => db.petsDao.insertOne(
    PetsCompanion.insert(
      name: name,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    ),
  );

  test('valid export and import заменяют базу', () async {
    final db = open();
    await addPet(db, 'Рекс');
    final backup = await service(() => db).exportDatabase();
    expect(await File(backup.path).length(), greaterThan(0));
    await db.close();

    final db2 = open();
    await addPet(db2, 'Другая');
    await service(() => db2).importDatabase(backup.path);

    final check = open();
    final pets = await check.petsDao.all();
    expect(pets.map((p) => p.name), ['Рекс']);
    await check.close();
  });

  test('wrong magic → notADatabase, рабочая БД не тронута', () async {
    final db = open();
    await addPet(db, 'Рекс');
    final bad = File('${dir.path}/bad.sqlite');
    await bad.writeAsString('not sqlite');

    await expectLater(
      service(() => db).importDatabase(bad.path),
      throwsA(
        isA<BackupValidationException>().having(
          (error) => error.reason,
          'reason',
          BackupValidationError.notADatabase,
        ),
      ),
    );
    expect((await db.petsDao.all()).single.name, 'Рекс');
    await db.close();
  });

  test('чужой application_id и новая schema отклоняются', () async {
    final db = open();
    final foreign = '${dir.path}/foreign.sqlite';
    var raw = sqlite3.open(foreign);
    raw.execute('PRAGMA application_id = 1');
    raw.execute('PRAGMA user_version = 1');
    raw.execute('CREATE TABLE marker (id INTEGER)');
    raw.close();
    await expectLater(
      service(() => db).importDatabase(foreign),
      throwsA(
        isA<BackupValidationException>().having(
          (error) => error.reason,
          'reason',
          BackupValidationError.notPetDiary,
        ),
      ),
    );

    final newer = '${dir.path}/newer.sqlite';
    raw = sqlite3.open(newer);
    raw.execute('PRAGMA application_id = $appDatabaseApplicationId');
    raw.execute('PRAGMA user_version = 99');
    raw.execute('CREATE TABLE marker (id INTEGER)');
    raw.close();
    await expectLater(
      service(() => db).importDatabase(newer),
      throwsA(
        isA<BackupValidationException>().having(
          (error) => error.reason,
          'reason',
          BackupValidationError.schemaNewer,
        ),
      ),
    );
    await db.close();
  });

  test('сбой replace → база восстановлена', () async {
    final db = open();
    await addPet(db, 'Рекс');
    final backup = await service(() => db).exportDatabase();
    await db.close();

    final current = open();
    await addPet(current, 'Текущий');
    await expectLater(
      service(
        () => current,
        failOn: (operation) => operation == BackupStorageOperation.replace,
      ).importDatabase(backup.path),
      throwsA(isA<BackupStorageException>()),
    );
    await current.close();

    final restored = open();
    final names = (await restored.petsDao.all()).map((p) => p.name).toList();
    expect(names, containsAll(['Рекс', 'Текущий']));
    await restored.close();
  });

  test('сбой reopen → storage reopen, база восстановлена', () async {
    final db = open();
    await addPet(db, 'Рекс');
    final backup = await service(() => db).exportDatabase();
    await db.close();

    final current = open();
    await addPet(current, 'Текущий');
    await expectLater(
      service(
        () => current,
        failOn: (operation) => operation == BackupStorageOperation.reopen,
      ).importDatabase(backup.path),
      throwsA(
        isA<BackupStorageException>().having(
          (error) => error.operation,
          'operation',
          BackupStorageOperation.reopen,
        ),
      ),
    );
    await current.close();

    final restored = open();
    final names = (await restored.petsDao.all()).map((p) => p.name).toList();
    expect(names, containsAll(['Рекс', 'Текущий']));
    await restored.close();
  });

  test('сбой rollback → restoreFailed (operation rollback)', () async {
    final db = open();
    await addPet(db, 'Рекс');
    final backup = await service(() => db).exportDatabase();
    await db.close();

    final current = open();
    await addPet(current, 'Текущий');
    await expectLater(
      service(
        () => current,
        failOn: (operation) =>
            operation == BackupStorageOperation.replace ||
            operation == BackupStorageOperation.rollback,
      ).importDatabase(backup.path),
      throwsA(
        isA<BackupStorageException>().having(
          (error) => error.operation,
          'operation',
          BackupStorageOperation.rollback,
        ),
      ),
    );
    await current.close();
  });
}
