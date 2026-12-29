import 'package:flutter/widgets.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;

/// Вариант стандартной иконки категории процедуры.
final class ProcedureCategoryIconOption {
  const ProcedureCategoryIconOption(this.key, this.icon);

  final String key;
  final IconData icon;
}

/// Стандартный набор иконок категорий процедур (Lucide из shadcn_flutter).
abstract final class ProcedureCategoryIcons {
  static const String defaultKey = 'pawPrint';

  static const List<ProcedureCategoryIconOption> options = [
    ProcedureCategoryIconOption('pawPrint', shadcn.LucideIcons.pawPrint),
    ProcedureCategoryIconOption('footprints', shadcn.LucideIcons.footprints),
    ProcedureCategoryIconOption('utensils', shadcn.LucideIcons.utensils),
    ProcedureCategoryIconOption('scissors', shadcn.LucideIcons.scissors),
    ProcedureCategoryIconOption('pill', shadcn.LucideIcons.pill),
    ProcedureCategoryIconOption('syringe', shadcn.LucideIcons.syringe),
    ProcedureCategoryIconOption('stethoscope', shadcn.LucideIcons.stethoscope),
    ProcedureCategoryIconOption('bath', shadcn.LucideIcons.bath),
    ProcedureCategoryIconOption('gamepad2', shadcn.LucideIcons.gamepad2),
    ProcedureCategoryIconOption(
      'graduationCap',
      shadcn.LucideIcons.graduationCap,
    ),
    ProcedureCategoryIconOption('heartPulse', shadcn.LucideIcons.heartPulse),
    ProcedureCategoryIconOption('bone', shadcn.LucideIcons.bone),
    ProcedureCategoryIconOption('dog', shadcn.LucideIcons.dog),
    ProcedureCategoryIconOption('shieldCheck', shadcn.LucideIcons.shieldCheck),
    ProcedureCategoryIconOption(
      'clipboardList',
      shadcn.LucideIcons.clipboardList,
    ),
    ProcedureCategoryIconOption('droplet', shadcn.LucideIcons.droplet),
  ];

  static String normalize(String raw) {
    if (options.any((option) => option.key == raw)) return raw;
    return switch (raw.trim()) {
      '🐾' => 'pawPrint',
      '👣' => 'footprints',
      '🍖' || '🥣' || '🍗' => 'utensils',
      '✂️' || '✂' => 'scissors',
      '💊' => 'pill',
      '💉' => 'syringe',
      '🩺' => 'stethoscope',
      '🛁' || '🚿' => 'bath',
      '🎾' => 'gamepad2',
      '🎓' => 'graduationCap',
      '❤️' || '🩹' => 'heartPulse',
      '🦴' => 'bone',
      '🐕' || '🐶' => 'dog',
      '🛡️' => 'shieldCheck',
      '📋' || '📝' => 'clipboardList',
      '💧' => 'droplet',
      _ => defaultKey,
    };
  }

  static IconData iconFor(String key) {
    final normalized = normalize(key);
    for (final option in options) {
      if (option.key == normalized) return option.icon;
    }
    return shadcn.LucideIcons.pawPrint;
  }

  static String label(AppLocalizations l10n, String key) {
    final normalized = normalize(key);
    return switch (normalized) {
      'pawPrint' => l10n.procedureCategoryIconPaw,
      'footprints' => l10n.procedureCategoryIconFootprints,
      'utensils' => l10n.procedureCategoryIconUtensils,
      'scissors' => l10n.procedureCategoryIconScissors,
      'pill' => l10n.procedureCategoryIconPill,
      'syringe' => l10n.procedureCategoryIconSyringe,
      'stethoscope' => l10n.procedureCategoryIconStethoscope,
      'bath' => l10n.procedureCategoryIconBath,
      'gamepad2' => l10n.procedureCategoryIconGamepad,
      'graduationCap' => l10n.procedureCategoryIconTraining,
      'heartPulse' => l10n.procedureCategoryIconHeart,
      'bone' => l10n.procedureCategoryIconBone,
      'dog' => l10n.procedureCategoryIconDog,
      'shieldCheck' => l10n.procedureCategoryIconShield,
      'clipboardList' => l10n.procedureCategoryIconClipboard,
      'droplet' => l10n.procedureCategoryIconDroplet,
      _ => l10n.procedureCategoryIconPaw,
    };
  }
}
