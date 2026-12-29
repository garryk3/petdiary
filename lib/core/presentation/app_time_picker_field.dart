import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;

/// Поле выбора времени: read-only поле с иконкой часов, открывающее
/// shadcn `TimePicker` в 24-часовом формате (аналог `AppDatePickerField`).
///
/// Возвращает `TimeOfDay` из shadcn_flutter; бизнес-преобразование (часы/
/// минуты) выполняет View/ViewModel.
class AppTimePickerField extends StatelessWidget {
  const AppTimePickerField({
    super.key,
    required this.label,
    required this.value,
    required this.placeholder,
    required this.onChanged,
    this.errorText,
    this.helperText,
    this.enabled = true,
    this.trailing,
  });

  final String label;
  final shadcn.TimeOfDay? value;
  final String placeholder;
  final ValueChanged<shadcn.TimeOfDay> onChanged;
  final String? errorText;
  final String? helperText;
  final bool enabled;

  /// Дополнительное действие справа, выровненное по центру поля ввода.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final textTheme = theme.textTheme;
    final below = errorText ?? helperText;
    return AppShadcnLocalTheme(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppText(label, style: textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.labelGap),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: SizedBox(
                  height: AppSpacing.controlHeight,
                  child: shadcn.ComponentTheme<shadcn.OutlineButtonTheme>(
                    data: shadcn.OutlineButtonTheme(
                      padding: (context, states, resolved) =>
                          const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: AppSpacing.xxs,
                          ),
                    ),
                    child: shadcn.TimePicker(
                      value: value,
                      enabled: enabled,
                      placeholder: AppText(
                        placeholder,
                        style: textTheme.bodyLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      use24HourFormat: true,
                      showSeconds: false,
                      dialogTitle: AppText(label, style: textTheme.titleLarge),
                      onChanged: (picked) {
                        if (picked != null) onChanged(picked);
                      },
                    ),
                  ),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: AppSpacing.xs),
                trailing!,
              ],
            ],
          ),
          if (below != null) ...[
            const SizedBox(height: AppSpacing.xxs),
            AppText(
              below,
              style: errorText == null
                  ? textTheme.bodySmall
                  : textTheme.bodySmall.copyWith(
                      color: theme.colorScheme.error,
                    ),
            ),
          ],
        ],
      ),
    );
  }
}
