// ignore_for_file: type=lint
// Зона дизайн-токенов: цвета системной заставки Android.
import 'package:flutter/services.dart';

/// Цвета холодного старта: совпадают с launch-темой Android, чтобы не было
/// белой вспышки до первого кадра Flutter.
abstract final class AppSplashTheme {
  static const Color background = Color(0xFFFFF7EC);
  static const Color hintColor = Color(0xFF6B5545);
  static const SystemUiOverlayStyle overlayStyle = SystemUiOverlayStyle.dark;
}
