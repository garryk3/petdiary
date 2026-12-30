import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/ui/diary_view_model.dart';
import 'package:petdiary/core/presentation/app_period_field.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/labels.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Журнал записей дневника ухода.
class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key, required this.viewModel});

  final DiaryViewModel viewModel;

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  late DiaryViewModel _viewModel = widget.viewModel;
  final TextEditingController _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant DiaryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel..init();
      _search.text = _viewModel.query.value;
    }
  }

  @override
  void dispose() {
    _search.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  void _resetFilters() {
    _search.clear();
    _viewModel.resetFilters();
  }

  static DiaryDatePreset _mapPreset(AppPeriodPreset preset) => switch (preset) {
    AppPeriodPreset.month => DiaryDatePreset.month,
    AppPeriodPreset.year => DiaryDatePreset.year,
    AppPeriodPreset.all => DiaryDatePreset.all,
    AppPeriodPreset.custom => DiaryDatePreset.custom,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.diaryTitle,
      floatingActionButton: AppFloatingActionButton(
        icon: shadcn.LucideIcons.plus,
        tooltip: l10n.diaryAdd,
        onPressed: () => context.push(AppRoutes.entryNew),
      ),
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppSkeleton(width: double.infinity, height: 64),
                  SizedBox(height: AppSpacing.xs),
                  AppSkeleton(width: double.infinity, height: 64),
                  SizedBox(height: AppSpacing.xs),
                  AppSkeleton(width: double.infinity, height: 64),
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
          final entries = vm.visibleEntries;
          final hasAnyEntries = pets.isNotEmpty && vm.entries.value.isNotEmpty;
          // Пустой журнал без фильтров — один CTA, панель фильтров не нужна.
          if (!hasAnyEntries) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.bookHeart,
              title: l10n.diaryEmptyTitle,
              message: pets.isEmpty
                  ? l10n.diaryNeedPet
                  : l10n.diaryEmptyMessage,
              actionLabel: pets.isEmpty ? l10n.homeAddPet : l10n.diaryAdd,
              onAction: () => context.push(
                pets.isEmpty ? AppRoutes.petNew : AppRoutes.entryNew,
              ),
            );
          }
          final filters = Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (pets.length > 1) ...[
                  AppSelect<int?>(
                    label: l10n.diaryFilterPet,
                    value: vm.filterPetId.value,
                    items: [
                      AppSelectItem<int?>(
                        value: null,
                        label: l10n.diaryFilterAll,
                      ),
                      for (final pet in pets.values)
                        AppSelectItem<int?>(
                          value: pet.id,
                          label: '${pet.emoji} ${pet.name}',
                        ),
                    ],
                    onChanged: vm.setFilter,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
                AppSearchField(
                  controller: _search,
                  label: l10n.diarySearchLabel,
                  hint: l10n.diarySearchHint,
                  clearTooltip: l10n.diarySearchClear,
                  onChanged: vm.setQuery,
                  onClear: () => vm.setQuery(''),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppSelect<DiaryEntryKind?>(
                  label: l10n.diaryKindFilterLabel,
                  value: vm.filterKind.value,
                  hint: l10n.diaryKindFilterAll,
                  items: [
                    AppSelectItem<DiaryEntryKind?>(
                      value: null,
                      label: l10n.diaryKindFilterAll,
                    ),
                    for (final kind in DiaryEntryKind.values)
                      AppSelectItem<DiaryEntryKind?>(
                        value: kind,
                        label: diaryKindLabel(l10n, kind),
                      ),
                  ],
                  onChanged: vm.setKind,
                ),
                const SizedBox(height: AppSpacing.sm),
                AppPeriodField(
                  label: l10n.periodDialogTitle,
                  value: vm.displayedRange,
                  today: vm.today,
                  earliest: vm.earliestEntryDate,
                  onChanged: (range) =>
                      vm.setPeriod(DiaryDatePreset.custom, range: range),
                  onSelected: (selection) => vm.setPeriod(
                    _mapPreset(selection.preset),
                    range: selection.range,
                  ),
                ),
                if (vm.hasActiveFilters && entries.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Align(
                    alignment: Alignment.centerRight,
                    child: AppButton(
                      label: l10n.diaryFiltersResetAction,
                      variant: AppButtonVariant.text,
                      onPressed: _resetFilters,
                    ),
                  ),
                ],
              ],
            ),
          );
          final emptyState = vm.hasActiveFilters
              ? AppEmptyState(
                  icon: shadcn.LucideIcons.searchX,
                  title: l10n.diaryNothingFoundTitle,
                  message: l10n.diaryNothingFoundMessage,
                  actionLabel: l10n.diaryFiltersResetAction,
                  onAction: _resetFilters,
                )
              : AppEmptyState(
                  icon: shadcn.LucideIcons.bookHeart,
                  title: l10n.diaryEmptyTitle,
                  message: l10n.diaryEmptyMessage,
                  actionLabel: l10n.diaryAdd,
                  onAction: () => context.push(AppRoutes.entryNew),
                );
          // Фильтры всегда в одном родителе (Column): поиск сохраняет
          // FocusNode при переходе «результаты ↔ пусто». Пустое состояние —
          // внутри AppListView, чтобы CTA можно было прокрутить выше FAB.
          return Column(
            children: [
              filters,
              Expanded(
                child: entries.isEmpty
                    // Резервируем нижний inset бара и FAB в layout: CTA пустого
                    // состояния не перекрывается FAB на любой высоте экрана.
                    ? Padding(
                        padding: EdgeInsets.only(
                          bottom: AppScaffold.bottomContentInsetOf(context),
                        ),
                        child: AppListView(
                          padding: const EdgeInsets.only(top: AppSpacing.sm),
                          children: [emptyState],
                        ),
                      )
                    : AppListView.builder(
                        padding: const EdgeInsets.only(
                          top: AppSpacing.sm,
                          bottom: AppSpacing.xl,
                        ),
                        itemCount: entries.length,
                        itemBuilder: (context, index) {
                          final entry = entries[index];
                          return _entryTile(context, l10n, vm, entry);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _entryTile(
    BuildContext context,
    AppLocalizations l10n,
    DiaryViewModel vm,
    DiaryEntry entry,
  ) {
    final theme = AppTheme.of(context);
    final pet = vm.pets.value[entry.petId];
    final date = const DateFormatter();
    final medicine = entry.medicineId == null
        ? null
        : vm.medicines.value[entry.medicineId];
    final meta = <String>[
      if (pet != null) '${pet.emoji} ${pet.name}',
      diaryKindLabel(l10n, entry.kind),
      if (medicine != null) medicine.name,
      date.formatDateTime(entry.occurredAt),
      if (entry.durationMinutes != null)
        l10n.diaryDuration(entry.durationMinutes!),
    ];
    final hasNotes = entry.notes.trim().isNotEmpty;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xxs,
      ),
      child: AppCard(
        padding: EdgeInsets.zero,
        child: AppListTile(
          title: entry.title.isEmpty
              ? diaryKindLabel(l10n, entry.kind)
              : entry.title,
          subtitle: [
            meta.join(' · '),
            if (hasNotes) entry.notes.trim(),
          ].join('\n'),
          leading: AppIcon(
            kindIcon(entry.kind),
            color: theme.colorScheme.primary,
          ),
          trailing: AppIcon(
            shadcn.LucideIcons.chevronRight,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          onTap: () => context.push(AppRoutes.entryEditPath(entry.id)),
        ),
      ),
    );
  }
}

/// Иконка вида записи дневника.
IconData kindIcon(DiaryEntryKind kind) => switch (kind) {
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
