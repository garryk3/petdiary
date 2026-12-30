import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';

import '../../generated_migrations/schema_v4.dart' as v4;

void main() {
  late Directory dir;
  late String path;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('petdiary_migration_v4_test_');
    path = '${dir.path}/petdiary.sqlite';
  });

  tearDown(() async {
    try {
      await dir.delete(recursive: true);
    } on FileSystemException {
      // best effort
    }
  });

  test('миграция v4 → v5 сохраняет данные и добавляет поля/вложения', () async {
    const ts = '2026-01-01T00:00:00.000000Z';
    final old = v4.DatabaseAtV4(NativeDatabase(File(path)));
    await old.customStatement(
      'PRAGMA application_id = $appDatabaseApplicationId',
    );
    await old.customStatement(
      'INSERT INTO pets (id, name, created_at, updated_at) '
      "VALUES (1, 'Рекс', '$ts', '$ts')",
    );
    await old.customStatement(
      'INSERT INTO diary_entries '
      '(id, pet_id, kind, title, occurred_at, created_at, updated_at) '
      "VALUES (1, 1, 'walk', 'Утро', '$ts', '$ts', '$ts')",
    );
    await old.customStatement(
      'INSERT INTO feeding_plans (id, pet_id, created_at, updated_at) '
      "VALUES (1, 1, '$ts', '$ts')",
    );
    await old.customStatement(
      'INSERT INTO procedure_categories (id, name, created_at, updated_at) '
      "VALUES (1, 'Груминг', '$ts', '$ts')",
    );
    await old.customStatement(
      'INSERT INTO procedures '
      '(id, category_id, pet_id, title, schedule_type, times_json, '
      'start_date, created_at, updated_at) '
      "VALUES (1, 1, 1, 'Стрижка', 'daily', '[\"10:00\"]', "
      "'2026-01-01', '$ts', '$ts')",
    );
    await old.customStatement(
      'INSERT INTO procedure_occurrences '
      '(id, procedure_id, scheduled_at, due_date, slot_index, created_at) '
      "VALUES (1, 1, '$ts', '2026-01-01', 0, '$ts')",
    );
    await old.close();

    final db = AppDatabase(executor: NativeDatabase(File(path)));
    await db.customSelect('SELECT 1').get();

    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.read<int>('user_version'), appDatabaseSchemaVersion);
    expect(appDatabaseSchemaVersion, 6);

    final pet = await db.petsDao.findById(1);
    expect(pet?.name, 'Рекс');

    final category = await db.procedureCategoriesDao.findById(1);
    expect(category?.name, 'Груминг');
    expect(category?.kind, 'other');
    expect(category?.systemKey, isNull);

    final categories = await db.procedureCategoriesDao.all();
    expect(
      categories.map((row) => row.systemKey),
      containsAll(['walk', 'feeding', 'health']),
    );

    final procedure = await db.proceduresDao.findById(1);
    expect(procedure?.showOnHome, isTrue);

    final occurrences = await db.procedureOccurrencesDao.forProcedure(1);
    expect(occurrences.single.durationMinutes, isNull);
    expect(occurrences.single.amountGrams, isNull);

    final entries = await db.diaryDao.all();
    expect(entries.single.title, 'Утро');
    expect(entries.single.amountGrams, isNull);

    final plan = await db.feedingDao.findByPet(1);
    expect(plan?.mealsPerDay, 1);
    expect(plan?.portionGramsJson, '[]');

    final attachments = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'attachments'",
        )
        .get();
    expect(attachments, hasLength(1));

    await db.close();
  });
}
