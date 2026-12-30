import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/ui/diary_view_model.dart';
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
          return Column(
            children: [
              if (pets.length > 1)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.sm,
                    AppSpacing.md,
                    0,
                  ),
                  child: AppSelect<int?>(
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
                ),
              Expanded(
                child: entries.isEmpty
                    ? AppEmptyState(
                        icon: shadcn.LucideIcons.bookHeart,
                        title: l10n.diaryEmptyTitle,
                        message: pets.isEmpty
                            ? l10n.diaryNeedPet
                            : l10n.diaryEmptyMessage,
                        actionLabel: pets.isEmpty
                            ? l10n.homeAddPet
                            : l10n.diaryAdd,
                        onAction: () => context.push(
                          pets.isEmpty ? AppRoutes.petNew : AppRoutes.entryNew,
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
