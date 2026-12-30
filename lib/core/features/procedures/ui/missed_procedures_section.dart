import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_done_dialog.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Блок «Пропущенные процедуры» на Главной: просроченные planned-вхождения
/// активного питомца с действиями «Выполнено»/«Пропустить». Скрыт, если
/// пропущенных нет.
class MissedProceduresSection extends StatelessWidget {
  const MissedProceduresSection({super.key, required this.viewModel});

  final ProceduresTodayViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SignalBuilder(
      builder: (context) {
        final vm = viewModel;
        if (vm.loading.value || vm.failed.value) return const SizedBox.shrink();
        final items = vm.visibleMissedItems;
        if (items.isEmpty) return const SizedBox.shrink();
        return AppSection(
          header: l10n.missedProceduresSection,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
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
              if (vm.hasMoreMissed) ...[
                const SizedBox(height: AppSpacing.xs),
                AppButton(
                  label: l10n.missedProceduresLoadMore,
                  variant: AppButtonVariant.tonal,
                  onPressed: vm.loadMoreMissed,
                ),
              ],
            ],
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
    final date = const DateFormatter().formatDateTime(
      item.occurrence.scheduledAt,
    );
    final meta = <String>[
      date,
      item.category.name,
      if (item.pet != null) '${item.pet!.emoji} ${item.pet!.name}',
    ].join(' · ');
    return AppListTile(
      title: item.procedure.title,
      subtitle: item.occurrence.note.trim().isEmpty
          ? meta
          : '$meta · ${item.occurrence.note.trim()}',
      leading: AppIcon(
        ProcedureCategoryIcons.iconFor(item.category.iconKey),
        color: theme.colorScheme.tertiary,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIconButton(
            icon: shadcn.LucideIcons.check,
            tooltip: l10n.procedureMarkDone,
            onPressed: () => unawaited(_markDone(context, l10n, vm, item)),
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
      ),
    );
  }

  Future<void> _markDone(
    BuildContext context,
    AppLocalizations l10n,
    ProceduresTodayViewModel vm,
    TodayProcedureItem item,
  ) async {
    final kind = item.category.kind;
    final needsDuration = kind == ProcedureCategoryKind.walk;
    final needsGrams = kind == ProcedureCategoryKind.feeding;
    ProcedureDoneInput input;
    if (needsDuration || needsGrams || item.procedure.requiresData) {
      final result = await askProcedureDoneInput(
        context: context,
        l10n: l10n,
        needsDuration: needsDuration,
        needsGrams: needsGrams,
        needsNote: item.procedure.requiresData,
        initialGrams: needsGrams ? vm.suggestedPortionGrams(item) : null,
      );
      if (result == null) return;
      input = result;
    } else {
      input = const ProcedureDoneInput();
    }
    await vm.markDone(
      item,
      note: input.note,
      durationMinutes: input.durationMinutes,
      amountGrams: input.amountGrams,
      notificationBody: l10n.procedureNotificationBody,
    );
  }
}
