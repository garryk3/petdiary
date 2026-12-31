import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petdiary/core/database/app_database.dart';
import 'package:petdiary/core/features/settings/data/settings_repository_impl.dart';

void main() {
  late AppDatabase db;
  late SettingsRepositoryImpl repository;

  setUp(() {
    db = AppDatabase(executor: NativeDatabase.memory());
    repository = SettingsRepositoryImpl(db.settingsDao);
  });

  tearDown(() => db.close());

  test('пропуск видеозаставки по умолчанию выключен', () async {
    expect(await repository.getSkipSplashVideo(), isFalse);
    expect(await repository.watchSkipSplashVideo().first, isFalse);
  });

  test('настройка пропуска видеозаставки сохраняется и читается', () async {
    final emissions = <bool>[];
    final sub = repository.watchSkipSplashVideo().listen(emissions.add);
    await Future<void>.delayed(Duration.zero);

    await repository.setSkipSplashVideo(true);

    expect(await repository.getSkipSplashVideo(), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(emissions.last, isTrue);

    await repository.setSkipSplashVideo(false);
    expect(await repository.getSkipSplashVideo(), isFalse);
    await sub.cancel();
  });

  test('беззвучные напоминания по умолчанию выключены и сохраняются', () async {
    expect(await repository.getSilentReminders(), isFalse);
    expect(await repository.watchSilentReminders().first, isFalse);

    final emissions = <bool>[];
    final sub = repository.watchSilentReminders().listen(emissions.add);
    await Future<void>.delayed(Duration.zero);

    await repository.setSilentReminders(true);
    expect(await repository.getSilentReminders(), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(emissions.last, isTrue);

    await repository.setSilentReminders(false);
    expect(await repository.getSilentReminders(), isFalse);
    await sub.cancel();
  });
}
