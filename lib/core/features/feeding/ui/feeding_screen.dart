import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/feeding/domain/feeding_plan.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Кормление: план активного питомца, расчёт нормы и история кормлений.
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
  final TextEditingController _meals = TextEditingController(text: '1');
  final List<TextEditingController> _portions = [];
  FeedingFoodKind _foodKind = FeedingFoodKind.dry;
  FeedingActivityLevel _activity = FeedingActivityLevel.normal;
  int? _hydratedPetId;
  String _hydratedStamp = '';
  bool _hydrateScheduled = false;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    _portions.add(TextEditingController());
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant FeedingScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel;
      _hydratedPetId = null;
      _hydratedStamp = '';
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
    _meals.dispose();
    for (final controller in _portions) {
      controller.dispose();
    }
    _viewModel.dispose();
    super.dispose();
  }

  String _planStamp(FeedingViewModel vm) {
    final plan = vm.planForSelected;
    return plan == null
        ? 'none'
        : '${plan.id}:${plan.updatedAt.microsecondsSinceEpoch}';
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
    final meals = plan?.mealsPerDay ?? 1;
    _meals.text = '$meals';
    _syncPortions(meals, plan?.portionGrams ?? const []);
    _hydratedPetId = vm.selectedPetId;
    _hydratedStamp = _planStamp(vm);
  }

  void _syncPortions(
    int count,
    List<int> values, {
    bool preserveExisting = false,
  }) {
    final existing = [for (final controller in _portions) controller.text];
    while (_portions.length < count) {
      _portions.add(TextEditingController());
    }
    while (_portions.length > count) {
      _portions.removeLast().dispose();
    }
    for (var i = 0; i < count; i++) {
      final text = preserveExisting
          ? (i < existing.length ? existing[i] : '')
          : (i < values.length && values[i] > 0 ? '${values[i]}' : '');
      _portions[i].text = text;
    }
  }

  void _onMealsChanged(String raw) {
    final count = int.tryParse(raw.trim());
    if (count != null && count >= 1 && count <= 10) {
      _syncPortions(count, const [], preserveExisting: true);
    }
    setState(() {});
  }

  int? _totalGrams() {
    var total = 0;
    var hasValue = false;
    for (final controller in _portions) {
      final parsed = int.tryParse(controller.text.trim());
      if (parsed != null && parsed > 0) {
        total += parsed;
        hasValue = true;
      }
    }
    return hasValue ? total : null;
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
      mealsRaw: _meals.text,
      portionsRaw: [for (final controller in _portions) controller.text],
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

  Future<void> _confirmDeletePlan() async {
    if (_deleting) return;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (dialogContext) => AppConfirmDialog(
        title: l10n.feedingDeleteConfirmTitle,
        message: l10n.feedingDeleteConfirmMessage,
        confirmLabel: l10n.feedingDeleteConfirm,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        onCancel: () => Navigator.of(dialogContext).pop(false),
        onConfirm: () => Navigator.of(dialogContext).pop(true),
      ),
    );
    if (confirmed != true || !mounted) return;
    await _deletePlan();
  }

  Future<void> _deletePlan() async {
    if (_deleting) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _deleting = true);
    try {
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
        _meals.text = '1';
        _syncPortions(1, const []);
        _hydratedStamp = 'none';
      });
      showAppSnackBar(context, message: l10n.feedingDeleted);
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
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

  void _openCreateProcedure(FeedingViewModel vm) {
    final petId = vm.selectedPetId;
    final query = petId == null
        ? 'category=feeding'
        : 'category=feeding&petId=$petId';
    context.push('${AppRoutes.feedingProcedureNew}?$query');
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
          final pets = vm.pets;
          if (pets.isEmpty) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.utensils,
              title: l10n.petsEmptyTitle,
              message: l10n.feedingNoPet,
              actionLabel: l10n.homeAddPet,
              onAction: () => context.push(AppRoutes.petNew),
            );
          }
          final selectedId = vm.selectedPetId;
          final stamp = _planStamp(vm);
          if (selectedId != null &&
              (_hydratedPetId != selectedId || _hydratedStamp != stamp)) {
            if (!_hydrateScheduled) {
              _hydrateScheduled = true;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _hydrateScheduled = false;
                if (!mounted) return;
                final currentStamp = _planStamp(_viewModel);
                if (_hydratedPetId != _viewModel.selectedPetId ||
                    _hydratedStamp != currentStamp) {
                  setState(() => _hydrate(_viewModel));
                }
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
          final history = vm.history;
          final totalPortion = _totalGrams();
          final historyAll = vm.historyAllDates.value;
          final historyDateText = historyAll
              ? l10n.feedingHistoryAllDates
              : const DateFormatter().format(
                  LocalDate.fromDateTime(vm.historyDate.value),
                );
          final gramsText = historyAll
              ? l10n.feedingGramsAllTime('${vm.gramsTotal}')
              : l10n.feedingGramsForDay('${vm.gramsTotal}');
          return AppListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            children: [
              if (pet != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: AppText(
                    '${pet.emoji} ${pet.name}',
                    style: AppTheme.of(context).textTheme.titleMedium,
                  ),
                ),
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
                    label: l10n.feedingMealsPerDayLabel,
                    controller: _meals,
                    keyboardType: TextInputType.number,
                    errorText: vm.mealsInvalid.value
                        ? l10n.feedingMealsPerDayInvalid
                        : null,
                    onChanged: _onMealsChanged,
                  ),
                  for (var i = 0; i < _portions.length; i++)
                    AppTextField(
                      label: l10n.feedingPortionLabel(i + 1),
                      controller: _portions[i],
                      hint: l10n.feedingPortionHint,
                      keyboardType: TextInputType.number,
                      errorText:
                          i < vm.portionInvalidFlags.value.length &&
                              vm.portionInvalidFlags.value[i]
                          ? l10n.feedingPortionInvalid
                          : null,
                      onChanged: (_) {
                        vm.clearValidation();
                        setState(() {});
                      },
                    ),
                  AppText(
                    totalPortion == null
                        ? l10n.feedingTotalPortionUnknown
                        : l10n.feedingTotalPortion('$totalPortion'),
                    style: AppTheme.of(context).textTheme.bodyMedium,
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
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: l10n.feedingCreateProcedure,
                variant: AppButtonVariant.tonal,
                icon: shadcn.LucideIcons.alarmClock,
                onPressed: () => _openCreateProcedure(vm),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.feedingHistorySection,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppDatePickerField(
                            label: l10n.feedingHistoryDateLabel,
                            valueText: historyDateText,
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                            onChanged: vm.setHistoryDate,
                          ),
                          AppFilterChip(
                            label: l10n.feedingHistoryAllDates,
                            selected: historyAll,
                            onSelected: vm.setHistoryAllDates,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          AppText(
                            gramsText,
                            style: AppTheme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (history.isEmpty)
                      AppCard(
                        child: AppText(
                          historyAll
                              ? l10n.feedingHistoryEmpty
                              : l10n.feedingHistoryEmptyDay,
                        ),
                      )
                    else
                      AppCard(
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
                                subtitle: [
                                  const DateFormatter().formatDateTime(
                                    history[i].occurredAt,
                                  ),
                                  if (history[i].amountGrams != null)
                                    l10n.feedingGramsValue(
                                      '${history[i].amountGrams}',
                                    ),
                                ].join(' · '),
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
                    if (vm.hasMoreHistory) ...[
                      const SizedBox(height: AppSpacing.sm),
                      AppButton(
                        label: l10n.feedingLoadMore,
                        variant: AppButtonVariant.tonal,
                        onPressed: vm.loadMoreHistory,
                      ),
                    ],
                  ],
                ),
              ),
              if (hasSavedPlan) ...[
                const SizedBox(height: AppSpacing.md),
                AppButton(
                  label: l10n.feedingDelete,
                  variant: AppButtonVariant.destructive,
                  pending: _deleting,
                  onPressed: _deleting
                      ? null
                      : () => unawaited(_confirmDeletePlan()),
                ),
              ],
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
