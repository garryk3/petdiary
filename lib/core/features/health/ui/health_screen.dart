import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/ui/health_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/labels.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Страница «Здоровье» активного питомца.
class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key, required this.viewModel});

  final HealthViewModel viewModel;

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  late HealthViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant HealthScreen oldWidget) {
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
      title: l10n.healthPageTitle,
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
          final pet = vm.activePetValue;
          if (pet == null) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.heartPulse,
              title: vm.hasPets ? l10n.healthNoPetTitle : l10n.petsEmptyTitle,
              message: l10n.healthNoPetMessage,
              actionLabel: l10n.homeAddPet,
              onAction: () => context.push(AppRoutes.petNew),
            );
          }
          final formatter = const DateFormatter();
          final upcoming = vm.upcomingHealthProcedures;
          final records = vm.healthRecordsForActivePet;
          final weights = vm.weightsForActivePet;
          final latestWeight = vm.latestWeightGrams;
          final today = LocalDate.fromDateTime(DateTime.now());
          final symptoms = vm.recentSymptomVetEntries;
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
              AppSection(
                header: l10n.healthUpcomingSection,
                child: AppListCard(
                  children: [
                    if (upcoming.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: AppText(l10n.healthUpcomingEmpty),
                      )
                    else
                      for (final item in upcoming)
                        AppListTile(
                          title: item.procedure.title.isEmpty
                              ? item.category.name
                              : item.procedure.title,
                          subtitle: [
                            formatter.formatDateTime(
                              item.occurrence.scheduledAt,
                            ),
                            l10n.healthStatusUpcoming,
                            if (item.procedure.healthKind != null)
                              healthProcedureKindLabel(
                                l10n,
                                item.procedure.healthKind!,
                              ),
                            item.category.name,
                          ].join(' · '),
                          leading: AppIcon(
                            ProcedureCategoryIcons.iconFor(
                              item.category.iconKey,
                            ),
                            color: AppTheme.of(context).colorScheme.primary,
                          ),
                          trailing: const AppIcon(
                            shadcn.LucideIcons.chevronRight,
                          ),
                          onTap: () => context.push(
                            AppRoutes.procedureEditPath(item.procedure.id),
                          ),
                        ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppButton(
                            label: l10n.healthAdd,
                            variant: AppButtonVariant.tonal,
                            icon: shadcn.LucideIcons.plus,
                            onPressed: () => context.push(
                              '${AppRoutes.procedureNew}?category=health'
                              '&petId=${pet.id}',
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          AppButton(
                            label: l10n.healthProceduresHistory,
                            variant: AppButtonVariant.text,
                            icon: shadcn.LucideIcons.history,
                            onPressed: () =>
                                context.push(AppRoutes.healthHistory),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.healthRecordsSection,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final kind in HealthRecordKind.values)
                      if (kind != HealthRecordKind.other ||
                          records.any((record) => record.kind == kind)) ...[
                        AppText(
                          healthRecordKindLabel(l10n, kind),
                          style: AppTheme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        if (records.where((r) => r.kind == kind).isEmpty)
                          AppCard(child: AppText(l10n.healthKindEmpty))
                        else
                          AppListCard(
                            children: [
                              for (final record in records)
                                if (record.kind == kind)
                                  _healthRecordTile(
                                    context,
                                    l10n,
                                    record,
                                    today,
                                    formatter,
                                  ),
                            ],
                          ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                    AppButton(
                      label: l10n.healthPassportAdd,
                      variant: AppButtonVariant.tonal,
                      icon: shadcn.LucideIcons.plus,
                      onPressed: () => context.push(
                        '${AppRoutes.healthNew}?petId=${pet.id}',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.petWeightHistorySection,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppCard(
                      child: Row(
                        children: [
                          AppIcon(
                            shadcn.LucideIcons.scale,
                            color: AppTheme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: AppMetric(
                              label: l10n.weightLatestLabel,
                              value: latestWeight == null
                                  ? '—'
                                  : l10n.weightKgValue(
                                      (latestWeight / 1000).toStringAsFixed(1),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (weights.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.sm),
                      AppListCard(
                        children: [
                          for (final entry in weights)
                            AppListTile(
                              title: l10n.weightKgValue(
                                (entry.weightGrams / 1000).toStringAsFixed(1),
                              ),
                              subtitle: [
                                formatter.format(entry.measuredOn),
                                if (entry.note.trim().isNotEmpty)
                                  entry.note.trim(),
                              ].join(' · '),
                              leading: const AppIcon(shadcn.LucideIcons.scale),
                              trailing: const AppIcon(
                                shadcn.LucideIcons.chevronRight,
                              ),
                              onTap: () => context.push(
                                AppRoutes.weightEditPath(entry.id),
                              ),
                            ),
                        ],
                      ),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    AppButton(
                      label: l10n.petAddWeight,
                      variant: AppButtonVariant.tonal,
                      icon: shadcn.LucideIcons.plus,
                      onPressed: () => _showAddWeightDialog(l10n, vm),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.healthAllergiesSection,
                child: AppInfoGrid(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            l10n.petAllergiesLabel,
                            style: AppTheme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          AppText(
                            pet.allergies.trim().isEmpty
                                ? l10n.healthAllergiesEmpty
                                : pet.allergies.trim(),
                            style: AppTheme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(
                            l10n.petChronicLabel,
                            style: AppTheme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          AppText(
                            pet.chronicDiseases.trim().isEmpty
                                ? l10n.healthAllergiesEmpty
                                : pet.chronicDiseases.trim(),
                            style: AppTheme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: AppButton(
                    label: l10n.healthOpenPassport,
                    variant: AppButtonVariant.text,
                    onPressed: () =>
                        context.push(AppRoutes.petEditPath(pet.id)),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.healthSymptomsSection,
                child: AppListCard(
                  children: [
                    if (symptoms.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: AppText(l10n.healthSymptomsEmpty),
                      )
                    else
                      for (final symptom in symptoms)
                        AppListTile(
                          title: symptom.title.isEmpty
                              ? diaryKindLabel(l10n, symptom.kind)
                              : symptom.title,
                          subtitle: [
                            diaryKindLabel(l10n, symptom.kind),
                            formatter.formatDateTime(symptom.occurredAt),
                            if (symptom.notes.trim().isNotEmpty)
                              symptom.notes.trim(),
                          ].join(' · '),
                          leading: AppIcon(
                            symptom.kind == DiaryEntryKind.vet
                                ? shadcn.LucideIcons.stethoscope
                                : shadcn.LucideIcons.heartPulse,
                            color: AppTheme.of(context).colorScheme.primary,
                          ),
                          trailing: const AppIcon(
                            shadcn.LucideIcons.chevronRight,
                          ),
                          onTap: () =>
                              context.push(AppRoutes.entryEditPath(symptom.id)),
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

  Widget _healthRecordTile(
    BuildContext context,
    AppLocalizations l10n,
    HealthRecord record,
    LocalDate today,
    DateFormatter date,
  ) {
    final status = record.statusOn(today);
    final statusLabel = switch (status) {
      HealthStatus.done => l10n.healthStatusDone,
      HealthStatus.upcoming => l10n.healthStatusUpcoming,
      HealthStatus.dueSoon => l10n.healthStatusDueSoon,
      HealthStatus.overdue => l10n.healthStatusOverdue,
    };
    final tone = switch (status) {
      HealthStatus.done => AppStatusTone.success,
      HealthStatus.upcoming => AppStatusTone.neutral,
      HealthStatus.dueSoon => AppStatusTone.warning,
      HealthStatus.overdue => AppStatusTone.error,
    };
    final meta = <String>[
      healthRecordKindLabel(l10n, record.kind),
      date.format(record.performedOn),
      if (record.nextDate != null)
        l10n.healthNextDateValue(date.format(record.nextDate!)),
    ].join(' · ');
    return AppListTile(
      title: record.title,
      subtitle: meta,
      leading: AppIcon(
        _recordIcon(record.kind),
        color: AppTheme.of(context).colorScheme.primary,
      ),
      trailing: AppText(
        statusLabel,
        style: AppTheme.of(context).textTheme.labelMedium
            .copyWith(color: resolveStatusToneColor(context, tone)),
      ),
      onTap: () => context.push(AppRoutes.healthEditPath(record.id)),
    );
  }

  static IconData _recordIcon(HealthRecordKind kind) => switch (kind) {
    HealthRecordKind.vaccination => shadcn.LucideIcons.syringe,
    HealthRecordKind.deworming => shadcn.LucideIcons.pill,
    HealthRecordKind.parasite => shadcn.LucideIcons.shieldCheck,
    HealthRecordKind.checkup => shadcn.LucideIcons.stethoscope,
    HealthRecordKind.other => shadcn.LucideIcons.heartPulse,
  };

  Future<void> _showAddWeightDialog(
    AppLocalizations l10n,
    HealthViewModel vm,
  ) async {
    final weightController = TextEditingController();
    final noteController = TextEditingController();
    var date = DateTime.now();
    final added = await showAppDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AppDialog(
          title: AppText(
            l10n.petAddWeight,
            style: AppTheme.of(dialogContext).textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: l10n.weightValueLabel,
                controller: weightController,
                hint: l10n.weightValueHint,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                errorText: vm.weightEntryInvalid.value
                    ? l10n.weightValueInvalid
                    : null,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppDatePickerField(
                label: l10n.weightDateLabel,
                valueText: const DateFormatter().format(
                  LocalDate.fromDateTime(date),
                ),
                firstDate: DateTime(1990),
                lastDate: DateTime.now().add(const Duration(days: 1)),
                onChanged: (value) => setDialogState(() => date = value),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppTextField(
                label: l10n.weightNoteLabel,
                controller: noteController,
                hint: l10n.weightNoteHint,
              ),
            ],
          ),
          actions: [
            AppButton(
              label: l10n.commonCancel,
              variant: AppButtonVariant.text,
              onPressed: () => Navigator.of(dialogContext).pop(false),
            ),
            AppButton(
              label: l10n.save,
              onPressed: () async {
                final ok = await vm.addWeight(
                  measuredOn: LocalDate.fromDateTime(date),
                  weightRaw: weightController.text,
                  note: noteController.text,
                );
                if (!dialogContext.mounted) return;
                if (ok) {
                  Navigator.of(dialogContext).pop(true);
                } else {
                  setDialogState(() {});
                }
              },
            ),
          ],
        ),
      ),
    );
    weightController.dispose();
    noteController.dispose();
    if (!mounted) return;
    if (added == true) {
      showAppSnackBar(context, message: l10n.petWeightAdded);
    }
  }
}
