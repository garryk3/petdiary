import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Кормление: план, расчёт суточной нормы и последние кормления.
class FeedingScreen extends StatefulWidget {
  const FeedingScreen({super.key, required this.viewModel});

  final FeedingViewModel viewModel;

  @override
  State<FeedingScreen> createState() => _FeedingScreenState();
}

class _FeedingScreenState extends State<FeedingScreen> {
  late FeedingViewModel _viewModel = widget.viewModel;
  final TextEditingController _brand = TextEditingController();
  final TextEditingController _calories = TextEditingController();
  final TextEditingController _package = TextEditingController();
  final TextEditingController _manual = TextEditingController();
  final TextEditingController _notes = TextEditingController();
  FeedingFoodKind _foodKind = FeedingFoodKind.dry;
  FeedingActivityLevel _activity = FeedingActivityLevel.normal;
  int? _hydratedPetId;
  bool _hydrateScheduled = false;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant FeedingScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel;
      _hydratedPetId = null;
      _viewModel.init();
    }
  }

  @override
  void dispose() {
    _brand.dispose();
    _calories.dispose();
    _package.dispose();
    _manual.dispose();
    _notes.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  void _hydrate(FeedingViewModel vm) {
    final plan = vm.planForSelected;
    _brand.text = plan?.brand ?? '';
    _calories.text = plan?.caloriesPer100g?.toString() ?? '';
    _package.text = plan?.packageWeightGrams == null
        ? ''
        : _kg(plan!.packageWeightGrams!);
    _manual.text = plan?.manualNormGramsPerDay?.toString() ?? '';
    _notes.text = plan?.notes ?? '';
    _foodKind = plan?.foodKind ?? FeedingFoodKind.dry;
    _activity = plan?.activityLevel ?? FeedingActivityLevel.normal;
    _hydratedPetId = vm.selectedPetId.value;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final ok = await _viewModel.save(
      foodKind: _foodKind,
      brand: _brand.text,
      caloriesRaw: _calories.text,
      packageRaw: _package.text,
      activityLevel: _activity,
      manualRaw: _manual.text,
      notes: _notes.text,
    );
    if (!mounted) return;
    if (!ok) {
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(
          context,
          message: l10n.feedingSaveFailed,
          isError: true,
        );
      }
      return;
    }
    showAppSnackBar(context, message: l10n.feedingSaved);
  }

  Future<void> _deletePlan() async {
    final l10n = AppLocalizations.of(context);
    await _viewModel.deletePlan();
    if (!mounted) return;
    _brand.clear();
    _calories.clear();
    _package.clear();
    _manual.clear();
    _notes.clear();
    setState(() {
      _foodKind = FeedingFoodKind.dry;
      _activity = FeedingActivityLevel.normal;
    });
    showAppSnackBar(context, message: l10n.feedingDeleted);
  }

  static String _kg(int grams) {
    final value = grams / 1000;
    return value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(1);
  }

  static String _num(double value) {
    final rounded = (value * 10).round() / 10;
    return rounded == rounded.roundToDouble()
        ? rounded.toStringAsFixed(0)
        : rounded.toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.feedingTitle,
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppSkeleton(width: double.infinity, height: 120),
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
          final pets = vm.pets.value;
          if (pets.isEmpty) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.utensils,
              title: l10n.petsEmptyTitle,
              message: l10n.feedingNoPet,
              actionLabel: l10n.homeAddPet,
              onAction: () => context.push(AppRoutes.petNew),
            );
          }
          final selectedId = vm.selectedPetId.value;
          if (selectedId != null && _hydratedPetId != selectedId) {
            // Планы и питомцы приходят потоками: заполняем поля после кадра.
            if (!_hydrateScheduled) {
              _hydrateScheduled = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _hydrateScheduled = false;
                if (!mounted) return;
                setState(() => _hydrate(vm));
              });
            }
          }
          final pet = vm.selectedPet;
          final weightKg = vm.weightKgForSelected;
          final norm = weightKg == null || pet == null
              ? null
              : FeedingCalculator.calculate(
                  weightKg: weightKg,
                  ageMonths: vm.ageMonthsForSelected,
                  sterilized: pet.sterilized,
                  activity: _activity,
                  caloriesPer100g: int.tryParse(_calories.text.trim()),
                  manualNormGramsPerDay: int.tryParse(_manual.text.trim()),
                );
          final hasSavedPlan = vm.planForSelected != null;
          final history = vm.feedingHistory;
          return AppListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            children: [
              if (pets.length > 1) ...[
                AppSelect<int>(
                  label: l10n.diaryPetLabel,
                  value: selectedId,
                  items: [
                    for (final p in pets.values)
                      AppSelectItem<int>(
                        value: p.id,
                        label: '${p.emoji} ${p.name}',
                      ),
                  ],
                  onChanged: (value) {
                    vm.selectPet(value);
                    setState(() {});
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              AppWarningBanner(
                message: l10n.feedingDisclaimer,
                icon: shadcn.LucideIcons.info,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        AppIcon(
                          shadcn.LucideIcons.utensils,
                          color: AppTheme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: AppText(
                            l10n.feedingNormSection,
                            style: AppTheme.of(context).textTheme.titleMedium,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (weightKg == null)
                      AppText(
                        l10n.feedingNoWeight,
                        style: AppTheme.of(context).textTheme.bodySmall,
                      )
                    else if (norm != null) ...[
                      Wrap(
                        spacing: AppSpacing.lg,
                        runSpacing: AppSpacing.sm,
                        children: [
                          AppMetric(
                            icon: shadcn.LucideIcons.activity,
                            label: l10n.feedingNormGramsLabel,
                            value: norm.gramsPerDay == null
                                ? '—'
                                : l10n.feedingNormGrams(
                                    _num(norm.gramsPerDay!),
                                  ),
                          ),
                          AppMetric(
                            icon: shadcn.LucideIcons.heartPulse,
                            label: l10n.feedingNormKcalLabel,
                            value: l10n.feedingNormKcal(_num(norm.kcalPerDay)),
                          ),
                        ],
                      ),
                      if (norm.usedManualNorm) ...[
                        const SizedBox(height: AppSpacing.xs),
                        AppText(
                          l10n.feedingNormManual,
                          style: AppTheme.of(context).textTheme.bodySmall,
                        ),
                      ] else if (norm.gramsPerDay == null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        AppText(
                          l10n.feedingNormNoCalories,
                          style: AppTheme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppFormSection(
                title: l10n.feedingPlanSection,
                children: [
                  AppSelect<FeedingFoodKind>(
                    label: l10n.feedingFoodKindLabel,
                    value: _foodKind,
                    items: [
                      for (final kind in FeedingFoodKind.values)
                        AppSelectItem<FeedingFoodKind>(
                          value: kind,
                          label: _foodKindLabel(l10n, kind),
                        ),
                    ],
                    onChanged: (value) => setState(() => _foodKind = value),
                  ),
                  AppSelect<FeedingActivityLevel>(
                    label: l10n.feedingActivityLabel,
                    value: _activity,
                    items: [
                      for (final level in FeedingActivityLevel.values)
                        AppSelectItem<FeedingActivityLevel>(
                          value: level,
                          label: _activityLabel(l10n, level),
                        ),
                    ],
                    onChanged: (value) => setState(() => _activity = value),
                  ),
                  AppTextField(
                    label: l10n.feedingBrandLabel,
                    controller: _brand,
                    hint: l10n.feedingBrandHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.feedingCaloriesLabel,
                    controller: _calories,
                    hint: l10n.feedingCaloriesHint,
                    keyboardType: TextInputType.number,
                    errorText: vm.caloriesInvalid.value
                        ? l10n.feedingCaloriesInvalid
                        : null,
                    onChanged: (_) {
                      vm.clearValidation();
                      setState(() {});
                    },
                  ),
                  AppTextField(
                    label: l10n.feedingPackageLabel,
                    controller: _package,
                    hint: l10n.feedingPackageHint,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    errorText: vm.packageInvalid.value
                        ? l10n.feedingPackageInvalid
                        : null,
                  ),
                  AppTextField(
                    label: l10n.feedingManualNormLabel,
                    controller: _manual,
                    hint: l10n.feedingManualNormHint,
                    keyboardType: TextInputType.number,
                    errorText: vm.manualInvalid.value
                        ? l10n.feedingManualNormInvalid
                        : null,
                    onChanged: (_) {
                      vm.clearValidation();
                      setState(() {});
                    },
                  ),
                  AppTextField(
                    label: l10n.feedingNotesLabel,
                    controller: _notes,
                    hint: l10n.feedingNotesHint,
                    maxLines: 2,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: l10n.feedingSave,
                icon: shadcn.LucideIcons.save,
                pending: vm.saving.value,
                onPressed: () => unawaited(_save()),
              ),
              if (hasSavedPlan) ...[
                const SizedBox(height: AppSpacing.sm),
                AppButton(
                  label: l10n.feedingDelete,
                  variant: AppButtonVariant.destructive,
                  onPressed: () => unawaited(_deletePlan()),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: l10n.feedingCreateProcedure,
                variant: AppButtonVariant.tonal,
                icon: shadcn.LucideIcons.alarmClock,
                onPressed: () => context.go(AppRoutes.procedureNew),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.feedingHistorySection,
                child: history.isEmpty
                    ? AppCard(child: AppText(l10n.feedingHistoryEmpty))
                    : AppCard(
                        padding: EdgeInsets.zero,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var i = 0; i < history.length; i++) ...[
                              if (i > 0)
                                const AppDivider(
                                  indent: AppSpacing.md,
                                  endIndent: AppSpacing.md,
                                ),
                              AppListTile(
                                title: history[i].title.isEmpty
                                    ? l10n.entryKindFeeding
                                    : history[i].title,
                                subtitle: const DateFormatter().formatDateTime(
                                  history[i].occurredAt,
                                ),
                                leading: AppIcon(
                                  shadcn.LucideIcons.utensils,
                                  color: AppTheme.of(context)
                                      .colorScheme
                                      .primary,
                                ),
                              ),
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

  static String _foodKindLabel(AppLocalizations l10n, FeedingFoodKind kind) =>
      switch (kind) {
        FeedingFoodKind.dry => l10n.feedingKindDry,
        FeedingFoodKind.wet => l10n.feedingKindWet,
        FeedingFoodKind.natural => l10n.feedingKindNatural,
        FeedingFoodKind.mixed => l10n.feedingKindMixed,
      };

  static String _activityLabel(
    AppLocalizations l10n,
    FeedingActivityLevel level,
  ) => switch (level) {
    FeedingActivityLevel.low => l10n.feedingActivityLow,
    FeedingActivityLevel.normal => l10n.feedingActivityNormal,
    FeedingActivityLevel.high => l10n.feedingActivityHigh,
  };
}
