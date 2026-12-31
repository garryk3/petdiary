import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/ui/diary_view_model.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/labels.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Журнал записей дневника ухода активного питомца.
class DiaryScreen extends StatefulWidget {
  const DiaryScreen({
    super.key,
    required this.viewModel,
    this.title,
    this.showKindFilter = true,
    this.entryNewPath = AppRoutes.entryNew,
    this.entryEditPath = AppRoutes.entryEditPath,
  });

  final DiaryViewModel viewModel;
  final String? title;

  /// Показывать ли фильтр вида записи; в истории процедур здоровья он скрыт.
  final bool showKindFilter;

  /// Маршрут создания записи (для вложенной истории здоровья — свой).
  final String entryNewPath;

  /// Маршрут редактирования записи по id.
  final String Function(int id) entryEditPath;

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  late DiaryViewModel _viewModel = widget.viewModel;
  final TextEditingController _search = TextEditingController();
  bool _filtersExpanded = false;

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: widget.title ?? l10n.diaryTitle,
      floatingActionButton: AppFloatingActionButton(
        icon: shadcn.LucideIcons.plus,
        tooltip: l10n.diaryAdd,
        onPressed: () => context.push(widget.entryNewPath),
      ),
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const AppSkeletonList(
              itemCount: 3,
              itemHeight: 64,
              spacing: AppSpacing.xs,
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
          final activePet = vm.activePetId == null
              ? null
              : pets[vm.activePetId];
          final entries = vm.visibleEntries;
          final hasAnyForActivePet =
              vm.filteredEntries.isNotEmpty || vm.hasActiveFilters;
          // Пустой журнал активного питомца без фильтров — один CTA, панель
          // фильтров не нужна.
          if (!hasAnyForActivePet) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.notebookPen,
              title: l10n.diaryEmptyTitle,
              message: pets.isEmpty
                  ? l10n.diaryNeedPet
                  : l10n.diaryEmptyMessage,
              actionLabel: pets.isEmpty ? l10n.homeAddPet : l10n.diaryAdd,
              onAction: () => context.push(
                pets.isEmpty ? AppRoutes.petNew : widget.entryNewPath,
              ),
            );
          }
          final filters = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSearchField(
                controller: _search,
                label: l10n.diarySearchLabel,
                hint: l10n.diarySearchHint,
                clearTooltip: l10n.diarySearchClear,
                onChanged: vm.setQuery,
                onClear: () => vm.setQuery(''),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppCheckbox(
                label: l10n.diaryFilterHealthProcedures,
                value: vm.healthOnly.value,
                onChanged: (value) => vm.setHealthOnly(value ?? false),
              ),
              const SizedBox(height: AppSpacing.xs),
              if (widget.showKindFilter)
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
                formatDate: (date) =>
                    const DateFormatter().format(LocalDate.fromDateTime(date)),
                onChanged: (range) =>
                    vm.setPeriod(AppPeriodPreset.custom, range: range),
                onSelected: (selection) =>
                    vm.setPeriod(selection.preset, range: selection.range),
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
              const SizedBox(height: AppSpacing.sm),
            ],
          );
          final header = AppCollapsibleFilterPanel(
            expanded: _filtersExpanded,
            onExpandedChanged: (value) =>
                setState(() => _filtersExpanded = value),
            showLabel: l10n.diaryFiltersShow,
            hideLabel: l10n.diaryFiltersHide,
            activeCount: vm.activeFilterCount,
            countLabelBuilder: l10n.diaryFiltersCount,
            child: filters,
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
                  icon: shadcn.LucideIcons.notebookPen,
                  title: l10n.diaryEmptyTitle,
                  message: l10n.diaryEmptyMessage,
                  actionLabel: l10n.diaryAdd,
                  onAction: () => context.push(widget.entryNewPath),
                );
          final list = entries.isEmpty
              ? AppListView(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        bottom: AppScaffold.bottomContentInsetOf(context),
                      ),
                      child: emptyState,
                    ),
                  ],
                )
              : AppListView.builder(
                  padding: const EdgeInsets.only(
                    top: AppSpacing.sm,
                    bottom: AppSpacing.xl,
                  ),
                  itemCount: entries.length + (vm.hasMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= entries.length) {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.xs,
                          AppSpacing.md,
                          AppSpacing.md,
                        ),
                        child: AppButton(
                          label: l10n.diaryLoadMore,
                          variant: AppButtonVariant.tonal,
                          onPressed: vm.loadMore,
                        ),
                      );
                    }
                    return _entryTile(
                      context,
                      l10n,
                      vm,
                      entries[index],
                      activePet?.id,
                    );
                  },
                );
          return AppScrollAwareSection(
            forceVisible: _filtersExpanded,
            header: header,
            child: list,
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
    int? activePetId,
  ) {
    final theme = AppTheme.of(context);
    final pet = vm.pets.value[entry.petId];
    final date = const DateFormatter();
    final medicine = entry.medicineId == null
        ? null
        : vm.medicines.value[entry.medicineId];
    final meta = <String>[
      if (pet != null && activePetId == null) '${pet.emoji} ${pet.name}',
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
          onTap: () => context.push(widget.entryEditPath(entry.id)),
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
