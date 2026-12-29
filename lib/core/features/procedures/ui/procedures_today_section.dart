import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_occurrence.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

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
        return AppSection(
          header: l10n.proceduresTodaySection,
          child: vm.loading.value
              ? const AppSkeleton(width: double.infinity, height: 64)
              : AppCard(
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
                ),
        );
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
    String? note;
    if (item.procedure.requiresData) {
      final controller = TextEditingController();
      note = await showAppDialog<String?>(
        context: context,
        builder: (context) => AppDialog(
          title: AppText(
            l10n.procedureDoneDialogTitle,
            style: AppTheme.of(context).textTheme.titleLarge,
          ),
          content: AppTextField(
            label: l10n.procedureDoneNoteLabel,
            controller: controller,
            maxLines: 2,
          ),
          actions: [
            AppButton(
              label: l10n.commonCancel,
              variant: AppButtonVariant.text,
              onPressed: () => Navigator.of(context).pop(),
            ),
            AppButton(
              label: l10n.procedureDoneConfirm,
              onPressed: () =>
                  Navigator.of(context).pop(controller.text.trim()),
            ),
          ],
        ),
      );
      controller.dispose();
      if (note == null) return;
    }
    if (!mounted) return;
    await _viewModel.markDone(
      item,
      note: note,
      notificationBody: l10n.procedureNotificationBody,
    );
  }
}
