import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';

import '../../generated_migrations/schema_v1.dart' as v1;

void main() {
  late Directory dir;
  late String path;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('petdiary_migration_test_');
    path = '${dir.path}/petdiary.sqlite';
  });

  tearDown(() async {
    try {
      await dir.delete(recursive: true);
    } on FileSystemException {
      // best effort
    }
  });

  test('миграция v1 → v3 сохраняет данные и добавляет поля/таблицы', () async {
    final old = v1.DatabaseAtV1(NativeDatabase(File(path)));
    await old.customStatement(
      'PRAGMA application_id = $appDatabaseApplicationId',
    );
    await old.customStatement(
      'INSERT INTO pets (id, name, breed, notes, emoji, created_at, updated_at) '
      "VALUES (1, 'Рекс', 'Корги', '', '🐶', "
      "'2026-01-01T00:00:00.000000Z', '2026-01-01T00:00:00.000000Z')",
    );
    await old.close();

    final db = AppDatabase(executor: NativeDatabase(File(path)));
    await db.customSelect('SELECT 1').get();
    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.read<int>('user_version'), appDatabaseSchemaVersion);
    final pets = await db.petsDao.all();
    expect(pets.single.name, 'Рекс');
    expect(pets.single.sex, 'unknown');
    expect(pets.single.sterilized, isFalse);
    expect(await db.healthDao.all(), isEmpty);
    expect(await db.weightDao.all(), isEmpty);
    expect(await db.feedingDao.all(), isEmpty);
    expect(await db.documentsDao.all(), isEmpty);
    final categories = await db.procedureCategoriesDao.all();
    expect(
      categories.map((c) => c.systemKey),
      containsAll(['walk', 'feeding']),
    );
    expect(await db.proceduresDao.all(), isEmpty);
    expect(await db.procedureOccurrencesDao.watchAll().first, isEmpty);
    await db.close();
  });
}
