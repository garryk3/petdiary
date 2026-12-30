import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/l10n/app_localizations.dart';

/// Введённые при выполнении процедуры данные.
final class ProcedureDoneInput {
  const ProcedureDoneInput({this.note, this.durationMinutes, this.amountGrams});

  final String? note;
  final int? durationMinutes;
  final int? amountGrams;
}

/// Общий диалог ввода данных при выполнении процедуры (прогулка/кормление/
/// процедура с обязательными данными). Возвращает `null` при отмене.
Future<ProcedureDoneInput?> askProcedureDoneInput({
  required BuildContext context,
  required AppLocalizations l10n,
  required bool needsDuration,
  required bool needsGrams,
  required bool needsNote,
  int? initialGrams,
}) async {
  final durationController = TextEditingController();
  final gramsController = TextEditingController(
    text: initialGrams?.toString() ?? '',
  );
  final noteController = TextEditingController();
  var durationInvalid = false;
  var gramsInvalid = false;
  final result = await showAppDialog<ProcedureDoneInput>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (dialogContext, setDialogState) {
        final theme = AppTheme.of(dialogContext);
        return AppDialog(
          scrollable: true,
          title: AppText(
            l10n.procedureDoneDialogTitle,
            style: theme.textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (needsDuration) ...[
                AppTextField(
                  label: l10n.procedureDoneDurationLabel,
                  controller: durationController,
                  keyboardType: TextInputType.number,
                  errorText: durationInvalid
                      ? l10n.procedureDoneDurationInvalid
                      : null,
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              if (needsGrams) ...[
                AppTextField(
                  label: l10n.procedureDoneGramsLabel,
                  controller: gramsController,
                  keyboardType: TextInputType.number,
                  errorText: gramsInvalid
                      ? l10n.procedureDoneGramsInvalid
                      : null,
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              if (needsNote)
                AppTextField(
                  label: l10n.procedureDoneNoteLabel,
                  controller: noteController,
                  maxLines: 2,
                ),
            ],
          ),
          actions: [
            AppButton(
              label: l10n.commonCancel,
              variant: AppButtonVariant.text,
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            AppButton(
              label: l10n.procedureDoneConfirm,
              onPressed: () {
                int? minutes;
                int? grams;
                var valid = true;
                if (needsDuration) {
                  minutes = int.tryParse(durationController.text.trim());
                  durationInvalid =
                      minutes == null || minutes <= 0 || minutes > 1440;
                  if (durationInvalid) valid = false;
                }
                if (needsGrams) {
                  grams = int.tryParse(gramsController.text.trim());
                  gramsInvalid = grams == null || grams <= 0 || grams > 10000;
                  if (gramsInvalid) valid = false;
                }
                if (!valid) {
                  setDialogState(() {});
                  return;
                }
                Navigator.of(dialogContext).pop(
                  ProcedureDoneInput(
                    note: needsNote && noteController.text.trim().isNotEmpty
                        ? noteController.text.trim()
                        : null,
                    durationMinutes: minutes,
                    amountGrams: grams,
                  ),
                );
              },
            ),
          ],
        );
      },
    ),
  );
  durationController.dispose();
  gramsController.dispose();
  noteController.dispose();
  return result;
}
