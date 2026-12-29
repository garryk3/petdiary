// ignore_for_file: type=lint
// Зона дизайн-токенов PetDiary: выбор палитры и бренд-токены темы.
import 'package:glfuikit/glfuikit.dart';

/// Бренд-токены PetDiary, передаваемые в тему пакета `glfuikit`.
abstract final class AppBrandTheme {
  /// «Весёлая» тёплая палитра дневника питомца: кремовые поверхности и
  /// кораллово-бирюзово-ягодные акценты (WCAG AA в светлой и тёмной темах).
  static const AppThemePalette palette = AppThemePalette.cheerful;
}
