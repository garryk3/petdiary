import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/health/ui/medication_history_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/date_range_fields.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// История приёма лекарств активного питомца с фильтром по датам.
class MedicationHistoryScreen extends StatefulWidget {
  const MedicationHistoryScreen({super.key, required this.viewModel});

  final MedicationHistoryViewModel viewModel;

  @override
  State<MedicationHistoryScreen> createState() =>
      _MedicationHistoryScreenState();
}

class _MedicationHistoryScreenState extends State<MedicationHistoryScreen> {
  late MedicationHistoryViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant MedicationHistoryScreen oldWidget) {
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
    return AppScaffold(
      title: l10n.medicationHistoryTitle,
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppSkeleton(width: double.infinity, height: 96),
                  SizedBox(height: AppSpacing.sm),
                  AppSkeleton(width: double.infinity, height: 120),
                ],
              ),
            );
          }
          if (vm.failed.value) {
            return AppErrorState(
              title: l10n.errorStateTitle,
              message: l10n.errorStateMessage,
              retryLabel: l10n.retry,
              onRetry: vm.init,
            );
          }
          if (!vm.hasPets) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.stethoscope,
              title: l10n.petsEmptyTitle,
              message: l10n.healthNoPetMessage,
              actionLabel: l10n.homeAddPet,
              onAction: () => context.push(AppRoutes.petNew),
            );
          }
          final formatter = const DateFormatter();
          final period = vm.period.value;
          final from = vm.dateFrom.value;
          final to = vm.dateTo.value;
          final entries = vm.visibleEntries;
          return AppListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppFilterBar(
                      activeCount: period == MedicationHistoryPeriod.all
                          ? 0
                          : 1,
                      resetLabel: l10n.diaryFiltersReset,
                      onReset: () => vm.setPeriod(MedicationHistoryPeriod.all),
                      children: [
                        AppFilterChip(
                          label: l10n.medicationHistoryAll,
                          selected: period == MedicationHistoryPeriod.all,
                          onSelected: (_) =>
                              vm.setPeriod(MedicationHistoryPeriod.all),
                        ),
                        AppFilterChip(
                          label: l10n.medicationHistoryPeriod,
                          selected: period == MedicationHistoryPeriod.custom,
                          onSelected: (_) =>
                              vm.setPeriod(MedicationHistoryPeriod.custom),
                        ),
                      ],
                    ),
                    if (period == MedicationHistoryPeriod.custom) ...[
                      const SizedBox(height: AppSpacing.sm),
                      AppDateRangeFields(
                        fromLabel: l10n.medicationHistoryFrom,
                        fromText: from == null
                            ? l10n.medicationHistoryDatePlaceholder
                            : formatter.format(from),
                        onFromChanged: (value) =>
                            vm.setDateFrom(LocalDate.fromDateTime(value)),
                        toLabel: l10n.medicationHistoryTo,
                        toText: to == null
                            ? l10n.medicationHistoryDatePlaceholder
                            : formatter.format(to),
                        onToChanged: (value) =>
                            vm.setDateTo(LocalDate.fromDateTime(value)),
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (entries.isEmpty)
                AppEmptyState(
                  icon: shadcn.LucideIcons.pill,
                  title: period == MedicationHistoryPeriod.all
                      ? l10n.medicationHistoryEmpty
                      : l10n.medicationHistoryEmptyPeriod,
                  message: l10n.medicationHistoryEmptyMessage,
                  actionLabel: period == MedicationHistoryPeriod.all
                      ? null
                      : l10n.diaryFiltersResetAction,
                  onAction: period == MedicationHistoryPeriod.all
                      ? null
                      : () => vm.setPeriod(MedicationHistoryPeriod.all),
                )
              else
                AppCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < entries.length; i++) ...[
                        if (i > 0)
                          const AppDivider(
                            indent: AppSpacing.md,
                            endIndent: AppSpacing.md,
                          ),
                        _entryTile(context, l10n, vm, entries[i], formatter),
                      ],
                    ],
                  ),
                ),
              if (vm.hasMore) ...[
                const SizedBox(height: AppSpacing.sm),
                AppButton(
                  label: l10n.medicationHistoryLoadMore,
                  variant: AppButtonVariant.tonal,
                  onPressed: vm.loadMore,
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _entryTile(
    BuildContext context,
    AppLocalizations l10n,
    MedicationHistoryViewModel vm,
    DiaryEntry entry,
    DateFormatter formatter,
  ) {
    final medicineName = vm.medicineNameFor(entry);
    final title = medicineName != null && medicineName.isNotEmpty
        ? medicineName
        : (entry.title.isEmpty ? l10n.entryKindMedication : entry.title);
    return AppListTile(
      title: title,
      subtitle: [
        formatter.formatDateTime(entry.occurredAt),
        if (entry.notes.trim().isNotEmpty) entry.notes.trim(),
      ].join(' · '),
      leading: AppIcon(
        shadcn.LucideIcons.pill,
        color: AppTheme.of(context).colorScheme.primary,
      ),
      trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
      onTap: () => context.push(AppRoutes.entryEditPath(entry.id)),
    );
  }
}
