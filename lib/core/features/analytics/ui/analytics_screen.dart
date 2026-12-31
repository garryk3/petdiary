import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/analytics/domain/analytics_trends.dart';
import 'package:petdiary/core/features/analytics/domain/weight_chart_buckets.dart';
import 'package:petdiary/core/features/analytics/ui/analytics_view_model.dart';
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
          final avgWalks = vm.filteredEntries.isEmpty
              ? noData
              : formatDecimal(vm.avgWalksPerDay);
          final avgDuration = vm.avgWalkDuration == null
              ? noData
              : l10n.analyticsMinutesValue(formatDecimal(vm.avgWalkDuration!));
          final avgFood = vm.avgFoodPerDay == null
              ? noData
              : l10n.feedingGramsValue(formatDecimal(vm.avgFoodPerDay!));
          final avgFeedings = vm.filteredEntries.isEmpty
              ? noData
              : formatDecimal(vm.avgFeedingsPerDay);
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
                label: _pointLabel(point.bucketStart, chartData.granularity),
                valueText: l10n.weightKgValue(
                  (point.entry.weightGrams / 1000).toStringAsFixed(1),
                ),
              ),
          ];
          final chartRange = _chartRange(chartPoints);
          final walkTrend = vm.walkDurationTrend;
          final foodTrend = vm.foodAmountTrend;
          final walkPoints = _trendPoints(
            walkTrend,
            (value) => l10n.analyticsMinutesValue(formatDecimal(value)),
          );
          final foodPoints = _trendPoints(
            foodTrend,
            (value) => l10n.feedingGramsValue(formatDecimal(value)),
          );
          final walkRange = _chartRange(walkPoints);
          final foodRange = _chartRange(foodPoints);
          final walkGranularity = _granularityLabel(
            l10n,
            walkTrend.granularity,
          );
          final foodGranularity = _granularityLabel(
            l10n,
            foodTrend.granularity,
          );
          final walkSummary = l10n.analyticsTrendSummary(
            l10n.analyticsWalkChartTitle,
            walkGranularity,
            walkTrend.points.length,
            walkTrend.points.isEmpty
                ? noData
                : l10n.analyticsMinutesValue(
                    formatDecimal(walkTrend.points.last.value),
                  ),
          );
          final foodSummary = l10n.analyticsTrendSummary(
            l10n.analyticsFoodChartTitle,
            foodGranularity,
            foodTrend.points.length,
            foodTrend.points.isEmpty
                ? noData
                : l10n.feedingGramsValue(
                    formatDecimal(foodTrend.points.last.value),
                  ),
          );
          final granularityLabel = _granularityLabel(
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
              AppSection(
                header: l10n.analyticsDynamicsSection,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (walkTrend.hasEnoughData)
                      AppChartFrame(
                        title: l10n.analyticsWalkChartTitle,
                        subtitle: walkGranularity,
                        accessibleSummary: walkSummary,
                        height: 200,
                        child: AppLineChart(
                          series: [
                            AppLineChartSeries(
                              id: 'walk-duration',
                              label: l10n.analyticsWalkChartTitle,
                              colorKey: AppChartSeriesKey.netWorth,
                              points: walkPoints,
                            ),
                          ],
                          accessibleSummary: walkSummary,
                          minY: walkRange.$1,
                          maxY: walkRange.$2,
                        ),
                      )
                    else
                      AppCard(child: AppText(l10n.analyticsWalkChartNeedTwo)),
                    const SizedBox(height: AppSpacing.sm),
                    if (foodTrend.hasEnoughData)
                      AppChartFrame(
                        title: l10n.analyticsFoodChartTitle,
                        subtitle: foodGranularity,
                        accessibleSummary: foodSummary,
                        height: 200,
                        child: AppLineChart(
                          series: [
                            AppLineChartSeries(
                              id: 'food-amount',
                              label: l10n.analyticsFoodChartTitle,
                              colorKey: AppChartSeriesKey.assets,
                              points: foodPoints,
                            ),
                          ],
                          accessibleSummary: foodSummary,
                          minY: foodRange.$1,
                          maxY: foodRange.$2,
                        ),
                      )
                    else
                      AppCard(child: AppText(l10n.analyticsFoodChartNeedTwo)),
                  ],
                ),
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
                          minY: chartRange.$1,
                          maxY: chartRange.$2,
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

  static List<AppChartPoint> _trendPoints(
    AnalyticsTrendData trend,
    String Function(double value) valueText,
  ) => [
    for (final point in trend.points)
      AppChartPoint(
        x: DateTime(
          point.bucketStart.year,
          point.bucketStart.month,
          point.bucketStart.day,
        ),
        y: point.value,
        label: _pointLabel(point.bucketStart, trend.granularity),
        valueText: valueText(point.value),
      ),
  ];

  static (double?, double?) _chartRange(List<AppChartPoint> points) {
    double? minY;
    double? maxY;
    for (final point in points) {
      minY = minY == null ? point.y : (point.y < minY ? point.y : minY);
      maxY = maxY == null ? point.y : (point.y > maxY ? point.y : maxY);
    }
    return (minY, maxY);
  }

  static String _granularityLabel(
    AppLocalizations l10n,
    WeightChartGranularity granularity,
  ) => switch (granularity) {
    WeightChartGranularity.day => l10n.weightChartGranularityDay,
    WeightChartGranularity.month => l10n.weightChartGranularityMonth,
    WeightChartGranularity.year => l10n.weightChartGranularityYear,
  };

  static String _pointLabel(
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
