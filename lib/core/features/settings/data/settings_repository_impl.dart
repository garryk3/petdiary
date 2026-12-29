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
}
