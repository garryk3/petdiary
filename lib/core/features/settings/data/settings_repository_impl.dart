import 'package:petdiary/core/database/daos/settings_dao.dart';
import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';

/// Реализация настроек отображения поверх [SettingsDao].
final class SettingsRepositoryImpl implements DisplaySettingsRepository {
  const SettingsRepositoryImpl(this._dao);

  final SettingsDao _dao;

  @override
  Stream<AppThemePreference> watchThemePreference() =>
      _dao.watchThemePreference();

  @override
  Future<AppThemePreference> getThemePreference() => _dao.getThemePreference();

  @override
  Future<void> setThemePreference(AppThemePreference preference) =>
      _dao.setThemePreference(preference);

  @override
  Stream<bool> watchSkipSplashVideo() => _dao.watchSkipSplashVideo();

  @override
  Future<bool> getSkipSplashVideo() => _dao.getSkipSplashVideo();

  @override
  Future<void> setSkipSplashVideo(bool skip) => _dao.setSkipSplashVideo(skip);

  @override
  Stream<bool> watchSilentReminders() => _dao.watchSilentReminders();

  @override
  Future<bool> getSilentReminders() => _dao.getSilentReminders();

  @override
  Future<void> setSilentReminders(bool silent) =>
      _dao.setSilentReminders(silent);
}
