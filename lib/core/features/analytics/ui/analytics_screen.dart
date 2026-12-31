import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/analytics/domain/weight_chart_buckets.dart';
import 'package:petdiary/core/features/analytics/ui/analytics_view_model.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/labels.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Аналитика по активному питомцу: прогулки, еда, вес и полезные метрики.
class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key, required this.viewModel});

  final AnalyticsViewModel viewModel;

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  late AnalyticsViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant AnalyticsScreen oldWidget) {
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
      title: l10n.analyticsTitle,
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppSkeleton(width: double.infinity, height: 40),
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
          final pet = vm.activePetValue;
          if (pet == null) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.pawPrint,
              title: l10n.analyticsNoPetTitle,
              message: l10n.analyticsNoPetMessage,
              actionLabel: l10n.homeAddPet,
              onAction: () => context.push(AppRoutes.petNew),
            );
          }
          final noData = l10n.analyticsNoDataValue;
          final avgWalks = formatDecimal(vm.avgWalksPerDay);
          final avgDuration = vm.avgWalkDuration == null
              ? noData
              : l10n.analyticsMinutesValue(formatDecimal(vm.avgWalkDuration!));
          final avgFood = vm.avgFoodPerDay == null
              ? noData
              : l10n.feedingGramsValue(formatDecimal(vm.avgFoodPerDay!));
          final avgFeedings = formatDecimal(vm.avgFeedingsPerDay);
          final weights = vm.filteredWeights;
          final chartData = vm.weightChartData;
          final latest = vm.latestWeightGrams;
          final target = vm.targetWeightGrams;
          final statusText = switch (vm.weightGoalStatus) {
            WeightGoalStatus.above => l10n.analyticsWeightStatusAbove(
              l10n.petWeightValue(formatKgFromGrams(vm.weightDiffGrams ?? 0)),
            ),
            WeightGoalStatus.below => l10n.analyticsWeightStatusBelow(
              l10n.petWeightValue(formatKgFromGrams(vm.weightDiffGrams ?? 0)),
            ),
            WeightGoalStatus.normal => l10n.analyticsWeightStatusNormal,
            WeightGoalStatus.unknown =>
              latest == null
                  ? l10n.analyticsWeightStatusAddWeight
                  : l10n.analyticsWeightStatusUnknown,
          };
          final statusTone = switch (vm.weightGoalStatus) {
            WeightGoalStatus.above ||
            WeightGoalStatus.below => AppStatusTone.warning,
            WeightGoalStatus.normal => AppStatusTone.success,
            WeightGoalStatus.unknown => AppStatusTone.neutral,
          };
          final dynamics = vm.weightDynamicsGrams;
          final dynamicsText = dynamics == null
              ? noData
              : '${dynamics > 0
                        ? '+'
                        : dynamics < 0
                        ? '−'
                        : ''}'
                    '${l10n.petWeightValue(formatKgFromGrams(dynamics.abs()))}';
          final nearestVaccination = vm.nearestVaccination;
          final nearestProcedure = vm.nearestProcedure;
          final formatter = const DateFormatter();
          final chartPoints = <AppChartPoint>[
            for (final point in chartData.points)
              AppChartPoint(
                x: DateTime(
                  point.bucketStart.year,
                  point.bucketStart.month,
                  point.bucketStart.day,
                ),
                y: point.entry.weightGrams / 1000,
                label: _weightPointLabel(
                  point.bucketStart,
                  chartData.granularity,
                ),
                valueText: l10n.weightKgValue(
                  (point.entry.weightGrams / 1000).toStringAsFixed(1),
                ),
              ),
          ];
          double? chartMinY;
          double? chartMaxY;
          for (final point in chartPoints) {
            chartMinY = chartMinY == null
                ? point.y
                : (point.y < chartMinY ? point.y : chartMinY);
            chartMaxY = chartMaxY == null
                ? point.y
                : (point.y > chartMaxY ? point.y : chartMaxY);
          }
          final byKind = vm.byKind;
          final totalEntries = vm.filteredEntries.length;
          final kindCounts = <(DiaryEntryKind, int)>[
            for (final kind in DiaryEntryKind.values)
              if ((byKind[kind] ?? 0) > 0) (kind, byKind[kind]!),
          ]..sort((a, b) => b.$2.compareTo(a.$2));
          final breakdownItems = <AppBreakdownItem>[
            for (final (kind, count) in kindCounts)
              AppBreakdownItem(
                id: kind.name,
                label: diaryKindLabel(l10n, kind),
                amountText: l10n.analyticsCount(count),
                share: count.toDouble(),
                percentText: l10n.analyticsPercentValue(
                  totalEntries == 0
                      ? '0'
                      : '${(count * 100 / totalEntries).round()}',
                ),
                icon: _kindIcon(kind),
              ),
          ];
          final granularityLabel = _weightGranularityLabel(
            l10n,
            chartData.granularity,
          );
          final summary = l10n.weightChartSummaryGranularity(
            granularityLabel,
            chartData.measurementCount,
            latest == null
                ? noData
                : l10n.weightKgValue(formatKgFromGrams(latest)),
          );
          return AppListView(
            padding: const EdgeInsets.only(
              top: AppSpacing.sm,
              bottom: AppSpacing.xl,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: AppText(
                  '${pet.emoji} ${pet.name}',
                  style: AppTheme.of(context).textTheme.titleMedium,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: AppSegmentedControl<AnalyticsPeriod>(
                  segments: [
                    AppSegment(
                      value: AnalyticsPeriod.week,
                      label: l10n.analyticsPeriodWeek,
                    ),
                    AppSegment(
                      value: AnalyticsPeriod.month,
                      label: l10n.analyticsPeriodMonth,
                    ),
                    AppSegment(
                      value: AnalyticsPeriod.all,
                      label: l10n.analyticsPeriodAll,
                    ),
                  ],
                  selected: {vm.period.value},
                  onSelectionChanged: (selection) =>
                      vm.setPeriod(selection.first),
                ),
              ),
              if (vm.filteredEntries.isEmpty && weights.isEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  child: AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppText(
                          l10n.analyticsEmptyPeriodTitle,
                          style: AppTheme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        AppText(
                          l10n.analyticsEmptyPeriodMessage,
                          style: AppTheme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        AppButton(
                          label: l10n.analyticsEmptyPeriodAction,
                          variant: AppButtonVariant.tonal,
                          icon: shadcn.LucideIcons.plus,
                          onPressed: () => context.push(AppRoutes.entryNew),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: AppInfoGrid(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: AppMetric(
                        icon: shadcn.LucideIcons.footprints,
                        label: l10n.analyticsAvgWalksPerDay,
                        value: avgWalks,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: AppMetric(
                        icon: shadcn.LucideIcons.timer,
                        label: l10n.analyticsAvgWalkDuration,
                        value: avgDuration,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: AppMetric(
                        icon: shadcn.LucideIcons.utensils,
                        label: l10n.analyticsAvgFoodPerDay,
                        value: avgFood,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: AppMetric(
                        icon: shadcn.LucideIcons.drumstick,
                        label: l10n.analyticsAvgFeedingsPerDay,
                        value: avgFeedings,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppBreakdownSection(
                title: l10n.analyticsByKind,
                groups: [
                  AppBreakdownGroup(
                    id: 'byKind',
                    title: l10n.analyticsTotalEntries,
                    items: breakdownItems,
                    emptyText: l10n.analyticsBreakdownEmpty,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.analyticsWeightSection,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Wrap(
                            spacing: AppSpacing.lg,
                            runSpacing: AppSpacing.sm,
                            children: [
                              AppMetric(
                                icon: shadcn.LucideIcons.scale,
                                label: l10n.analyticsLatestWeight,
                                value: latest == null
                                    ? noData
                                    : l10n.petWeightValue(
                                        formatKgFromGrams(latest),
                                      ),
                              ),
                              AppMetric(
                                icon: shadcn.LucideIcons.target,
                                label: l10n.analyticsTargetWeight,
                                value: target == null
                                    ? noData
                                    : l10n.petWeightValue(
                                        formatKgFromGrams(target),
                                      ),
                              ),
                              AppMetric(
                                icon: shadcn.LucideIcons.trendingUp,
                                label: l10n.analyticsWeightDynamics,
                                value: dynamicsText,
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          AppText(
                            statusText,
                            style: AppTheme.of(context).textTheme.bodyMedium
                                .copyWith(
                                  color: resolveStatusToneColor(
                                    context,
                                    statusTone,
                                  ),
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (vm.weightChartHasEnoughData)
                      AppChartFrame(
                        title: l10n.weightChartTitle,
                        subtitle: granularityLabel,
                        accessibleSummary: summary,
                        height: 200,
                        child: AppLineChart(
                          series: [
                            AppLineChartSeries(
                              id: 'weight',
                              label: l10n.weightTitle,
                              colorKey: AppChartSeriesKey.netWorth,
                              points: chartPoints,
                            ),
                          ],
                          accessibleSummary: summary,
                          minY: chartMinY,
                          maxY: chartMaxY,
                        ),
                      )
                    else
                      AppCard(child: AppText(l10n.weightChartNeedTwo)),
                    if (vm.weightChartHasEnoughData &&
                        vm.weightChartUsesFullHistoryFallback) ...[
                      const SizedBox(height: AppSpacing.xs),
                      AppText(
                        l10n.weightChartFallbackAllHistory,
                        style: AppTheme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.analyticsAdditionalSection,
                child: AppListCard(
                  children: [
                    AppListTile(
                      title: l10n.analyticsBestWeekday,
                      trailing: AppText(
                        vm.bestWeekday == null
                            ? noData
                            : weekdayShortLabel(l10n, vm.bestWeekday!),
                      ),
                    ),
                    AppListTile(
                      title: l10n.analyticsSkippedProcedures,
                      trailing: AppText('${vm.skippedProcedures}'),
                    ),
                    AppListTile(
                      title: l10n.analyticsNearestVaccination,
                      trailing: AppText(
                        nearestVaccination == null
                            ? noData
                            : formatter.format(nearestVaccination),
                      ),
                    ),
                    AppListTile(
                      title: l10n.analyticsNearestProcedure,
                      subtitle: nearestProcedure == null
                          ? null
                          : '${nearestProcedure.title} · '
                                '${formatter.formatDateTime(nearestProcedure.scheduledAt)}',
                      trailing: nearestProcedure == null
                          ? AppText(noData)
                          : null,
                    ),
                    AppListTile(
                      title: l10n.analyticsDiaryRegularity,
                      trailing: AppText(
                        l10n.analyticsPercentValue(
                          '${vm.diaryRegularityPercent}',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  static IconData _kindIcon(DiaryEntryKind kind) => switch (kind) {
    DiaryEntryKind.walk => shadcn.LucideIcons.footprints,
    DiaryEntryKind.feeding => shadcn.LucideIcons.utensils,
    DiaryEntryKind.medication => shadcn.LucideIcons.pill,
    DiaryEntryKind.vet => shadcn.LucideIcons.stethoscope,
    DiaryEntryKind.grooming => shadcn.LucideIcons.scissors,
    DiaryEntryKind.play => shadcn.LucideIcons.gamepad2,
    DiaryEntryKind.training => shadcn.LucideIcons.graduationCap,
    DiaryEntryKind.symptom => shadcn.LucideIcons.heartPulse,
    DiaryEntryKind.note => shadcn.LucideIcons.notebookPen,
  };

  static String _weightGranularityLabel(
    AppLocalizations l10n,
    WeightChartGranularity granularity,
  ) => switch (granularity) {
    WeightChartGranularity.day => l10n.weightChartGranularityDay,
    WeightChartGranularity.month => l10n.weightChartGranularityMonth,
    WeightChartGranularity.year => l10n.weightChartGranularityYear,
  };

  static String _weightPointLabel(
    LocalDate bucketStart,
    WeightChartGranularity granularity,
  ) {
    String two(int value) => value.toString().padLeft(2, '0');
    return switch (granularity) {
      WeightChartGranularity.day =>
        '${two(bucketStart.day)}.${two(bucketStart.month)}',
      WeightChartGranularity.month =>
        '${two(bucketStart.month)}.${bucketStart.year}',
      WeightChartGranularity.year => '${bucketStart.year}',
    };
  }
}
