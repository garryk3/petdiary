import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/features/analytics/ui/analytics_view_model.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/presentation/labels.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Аналитика: сводка по периодам, типам записей и питомцам.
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
          final filtered = vm.filteredEntries;
          if (vm.entries.value.isEmpty) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.chartColumn,
              title: l10n.analyticsEmptyTitle,
              message: l10n.analyticsEmptyMessage,
            );
          }
          final byKind = vm.byKind;
          final byPet = vm.byPet;
          final maxKind = byKind.values.fold<int>(0, (a, b) => a > b ? a : b);
          final maxPet = byPet.values.fold<int>(0, (a, b) => a > b ? a : b);
          return AppListView(
            padding: const EdgeInsets.only(
              top: AppSpacing.sm,
              bottom: AppSpacing.xl,
            ),
            children: [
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
              const SizedBox(height: AppSpacing.md),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: AppCard(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 560 ? 4 : 2;
                      final width =
                          (constraints.maxWidth -
                              AppSpacing.sm * (columns - 1)) /
                          columns;
                      return Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          SizedBox(
                            width: width,
                            child: AppMetric(
                              icon: shadcn.LucideIcons.bookHeart,
                              label: l10n.analyticsTotalEntries,
                              value: '${filtered.length}',
                            ),
                          ),
                          SizedBox(
                            width: width,
                            child: AppMetric(
                              icon: shadcn.LucideIcons.footprints,
                              label: l10n.analyticsWalks,
                              value: '${vm.countKind(DiaryEntryKind.walk)}',
                            ),
                          ),
                          SizedBox(
                            width: width,
                            child: AppMetric(
                              icon: shadcn.LucideIcons.utensils,
                              label: l10n.analyticsFeedings,
                              value: '${vm.countKind(DiaryEntryKind.feeding)}',
                            ),
                          ),
                          SizedBox(
                            width: width,
                            child: AppMetric(
                              icon: shadcn.LucideIcons.pill,
                              label: l10n.analyticsMedications,
                              value:
                                  '${vm.countKind(DiaryEntryKind.medication)}',
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.analyticsByKind,
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final entry in byKind.entries) ...[
                        Row(
                          children: [
                            Expanded(
                              child: AppText(
                                diaryKindLabel(l10n, entry.key),
                                style: AppTheme.of(context)
                                    .textTheme
                                    .bodyMedium,
                              ),
                            ),
                            AppText(
                              l10n.analyticsCount(entry.value),
                              style: AppTheme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        AppProgress(
                          value: maxKind == 0 ? 0 : entry.value / maxKind,
                          semanticLabel: diaryKindLabel(l10n, entry.key),
                          semanticsValue: l10n.analyticsCount(entry.value),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.analyticsByPet,
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final entry in byPet.entries) ...[
                        Row(
                          children: [
                            Expanded(
                              child: AppText(
                                _petName(l10n, vm, entry.key),
                                style: AppTheme.of(context)
                                    .textTheme
                                    .bodyMedium,
                              ),
                            ),
                            AppText(
                              l10n.analyticsCount(entry.value),
                              style: AppTheme.of(context).textTheme.titleSmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        AppProgress(
                          value: maxPet == 0 ? 0 : entry.value / maxPet,
                          semanticLabel: _petName(l10n, vm, entry.key),
                          semanticsValue: l10n.analyticsCount(entry.value),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  static String _petName(
    AppLocalizations l10n,
    AnalyticsViewModel vm,
    int petId,
  ) {
    for (final pet in vm.pets.value) {
      if (pet.id == petId) return '${pet.emoji} ${pet.name}';
    }
    return l10n.petsTitle;
  }
}
