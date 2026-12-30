import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_history_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// История кормлений активного питомца: фильтр периода и пагинация по 20.
class FeedingHistoryScreen extends StatefulWidget {
  const FeedingHistoryScreen({super.key, required this.viewModel});

  final FeedingHistoryViewModel viewModel;

  @override
  State<FeedingHistoryScreen> createState() => _FeedingHistoryScreenState();
}

class _FeedingHistoryScreenState extends State<FeedingHistoryScreen> {
  late FeedingHistoryViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant FeedingHistoryScreen oldWidget) {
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
      title: l10n.feedingHistoryTitle,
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
              icon: shadcn.LucideIcons.utensils,
              title: l10n.petsEmptyTitle,
              message: l10n.feedingNoPet,
              actionLabel: l10n.homeAddPet,
              onAction: () => context.push(AppRoutes.petNew),
            );
          }
          final formatter = const DateFormatter();
          final from = vm.dateFrom.value;
          final to = vm.dateTo.value;
          final period = vm.period.value;
          final entries = vm.visibleEntries;
          final summary = period == FeedingHistoryPeriod.all
              ? l10n.feedingGramsAllTime('${vm.gramsTotal}')
              : l10n.feedingGramsPeriod('${vm.gramsTotal}');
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
                      activeCount: period == FeedingHistoryPeriod.all ? 0 : 1,
                      resetLabel: l10n.feedingHistoryPeriodAll,
                      onReset: () => vm.setPeriod(FeedingHistoryPeriod.all),
                      children: [
                        AppFilterChip(
                          label: l10n.feedingHistoryPeriodAll,
                          selected: period == FeedingHistoryPeriod.all,
                          onSelected: (_) =>
                              vm.setPeriod(FeedingHistoryPeriod.all),
                        ),
                        AppFilterChip(
                          label: l10n.feedingHistoryPeriodWeek,
                          selected: period == FeedingHistoryPeriod.week,
                          onSelected: (_) =>
                              vm.setPeriod(FeedingHistoryPeriod.week),
                        ),
                        AppFilterChip(
                          label: l10n.feedingHistoryPeriodMonth,
                          selected: period == FeedingHistoryPeriod.month,
                          onSelected: (_) =>
                              vm.setPeriod(FeedingHistoryPeriod.month),
                        ),
                        AppFilterChip(
                          label: l10n.feedingHistoryPeriodQuarter,
                          selected: period == FeedingHistoryPeriod.quarter,
                          onSelected: (_) =>
                              vm.setPeriod(FeedingHistoryPeriod.quarter),
                        ),
                        AppFilterChip(
                          label: l10n.feedingHistoryPeriodCustom,
                          selected: period == FeedingHistoryPeriod.custom,
                          onSelected: (_) =>
                              vm.setPeriod(FeedingHistoryPeriod.custom),
                        ),
                      ],
                    ),
                    if (period == FeedingHistoryPeriod.custom) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: AppDatePickerField(
                              label: l10n.feedingHistoryPeriodFrom,
                              valueText: from == null
                                  ? l10n.feedingHistoryDatePlaceholder
                                  : formatter.format(from),
                              firstDate: DateTime(2000),
                              lastDate: DateTime.now().add(
                                const Duration(days: 365),
                              ),
                              onChanged: (value) =>
                                  vm.setDateFrom(LocalDate.fromDateTime(value)),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: AppDatePickerField(
                              label: l10n.feedingHistoryPeriodTo,
                              valueText: to == null
                                  ? l10n.feedingHistoryDatePlaceholder
                                  : formatter.format(to),
                              firstDate: DateTime(2000),
                              lastDate: DateTime.now().add(
                                const Duration(days: 365),
                              ),
                              onChanged: (value) =>
                                  vm.setDateTo(LocalDate.fromDateTime(value)),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    AppText(
                      summary,
                      style: AppTheme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (entries.isEmpty)
                AppCard(
                  child: AppText(
                    period == FeedingHistoryPeriod.all
                        ? l10n.feedingHistoryEmpty
                        : l10n.feedingHistoryEmptyPeriod,
                  ),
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
                        AppListTile(
                          title: entries[i].title.isEmpty
                              ? l10n.entryKindFeeding
                              : entries[i].title,
                          subtitle: [
                            formatter.formatDateTime(entries[i].occurredAt),
                            if (entries[i].amountGrams != null)
                              l10n.feedingGramsValue(
                                '${entries[i].amountGrams}',
                              ),
                          ].join(' · '),
                          leading: AppIcon(
                            shadcn.LucideIcons.utensils,
                            color: AppTheme.of(context).colorScheme.primary,
                          ),
                          trailing: const AppIcon(
                            shadcn.LucideIcons.chevronRight,
                          ),
                          onTap: () => context.push(
                            AppRoutes.entryEditPath(entries[i].id),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              if (vm.hasMore) ...[
                const SizedBox(height: AppSpacing.sm),
                AppButton(
                  label: l10n.feedingLoadMore,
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
}
