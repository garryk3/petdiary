import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Введённые при выполнении процедуры данные.
final class _DoneInput {
  const _DoneInput({this.note, this.durationMinutes, this.amountGrams});

  final String? note;
  final int? durationMinutes;
  final int? amountGrams;
}

/// Блок «Процедуры на сегодня» с отметкой выполнения/пропуска в один тап.
class ProceduresTodaySection extends StatefulWidget {
  const ProceduresTodaySection({super.key, required this.viewModel});

  final ProceduresTodayViewModel viewModel;

  @override
  State<ProceduresTodaySection> createState() => _ProceduresTodaySectionState();
}

class _ProceduresTodaySectionState extends State<ProceduresTodaySection> {
  late ProceduresTodayViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant ProceduresTodaySection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel..init();
    }
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SignalBuilder(
      builder: (context) {
        final vm = _viewModel;
        final items = vm.items;
        final Widget content;
        if (vm.failed.value) {
          content = AppErrorState(
            compact: true,
            title: l10n.errorStateTitle,
            message: l10n.errorStateMessage,
            retryLabel: l10n.retry,
            onRetry: vm.init,
            errorLabel: l10n.errorStateTitle,
          );
        } else if (vm.loading.value) {
          content = const AppSkeleton(width: double.infinity, height: 64);
        } else {
          content = AppCard(
            padding: EdgeInsets.zero,
            child: items.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: AppText(l10n.proceduresTodayEmpty),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < items.length; i++) ...[
                        if (i > 0)
                          const AppDivider(
                            indent: AppSpacing.md,
                            endIndent: AppSpacing.md,
                          ),
                        _itemTile(context, l10n, vm, items[i]),
                      ],
                    ],
                  ),
          );
        }
        return AppSection(header: l10n.proceduresTodaySection, child: content);
      },
    );
  }

  Widget _itemTile(
    BuildContext context,
    AppLocalizations l10n,
    ProceduresTodayViewModel vm,
    TodayProcedureItem item,
  ) {
    final theme = AppTheme.of(context);
    final local = item.occurrence.scheduledAt.toLocal();
    final time = const DateFormatter().formatTime(local);
    final meta = <String>[
      time,
      item.category.name,
      if (item.pet != null) '${item.pet!.emoji} ${item.pet!.name}',
    ].join(' · ');
    final status = item.occurrence.status;
    final isPlanned = status == ProcedureOccurrenceStatus.planned;
    return AppListTile(
      title: item.procedure.title,
      subtitle: item.occurrence.note.trim().isEmpty
          ? meta
          : '$meta · ${item.occurrence.note.trim()}',
      leading: AppIcon(
        ProcedureCategoryIcons.iconFor(item.category.iconKey),
        color: isPlanned
            ? theme.colorScheme.primary
            : theme.colorScheme.onSurfaceVariant,
      ),
      trailing: isPlanned
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIconButton(
                  icon: shadcn.LucideIcons.check,
                  tooltip: l10n.procedureMarkDone,
                  onPressed: () => unawaited(_markDone(item)),
                ),
                const SizedBox(width: AppSpacing.xs),
                AppIconButton(
                  icon: shadcn.LucideIcons.x,
                  tooltip: l10n.procedureMarkSkipped,
                  onPressed: () => unawaited(
                    vm.markSkipped(
                      item,
                      notificationBody: l10n.procedureNotificationBody,
                    ),
                  ),
                ),
              ],
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: AppText(
                status == ProcedureOccurrenceStatus.done
                    ? l10n.procedureStatusDone
                    : l10n.procedureStatusSkipped,
                style: theme.textTheme.labelMedium.copyWith(
                  color: status == ProcedureOccurrenceStatus.done
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
    );
  }

  Future<void> _markDone(TodayProcedureItem item) async {
    final l10n = AppLocalizations.of(context);
    final kind = item.category.kind;
    final needsDuration = kind == ProcedureCategoryKind.walk;
    final needsGrams = kind == ProcedureCategoryKind.feeding;
    _DoneInput input;
    if (needsDuration || needsGrams || item.procedure.requiresData) {
      final result = await _askDoneInput(
        l10n,
        needsDuration: needsDuration,
        needsGrams: needsGrams,
        needsNote: item.procedure.requiresData,
        initialGrams: needsGrams
            ? _viewModel.suggestedPortionGrams(item)
            : null,
      );
      if (result == null) return;
      input = result;
    } else {
      input = const _DoneInput();
    }
    if (!mounted) return;
    await _viewModel.markDone(
      item,
      note: input.note,
      durationMinutes: input.durationMinutes,
      amountGrams: input.amountGrams,
      notificationBody: l10n.procedureNotificationBody,
    );
  }

  Future<_DoneInput?> _askDoneInput(
    AppLocalizations l10n, {
    required bool needsDuration,
    required bool needsGrams,
    required bool needsNote,
    required int? initialGrams,
  }) async {
    final durationController = TextEditingController();
    final gramsController = TextEditingController(
      text: initialGrams?.toString() ?? '',
    );
    final noteController = TextEditingController();
    var durationInvalid = false;
    var gramsInvalid = false;
    final result = await showAppDialog<_DoneInput>(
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
                    _DoneInput(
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
}
