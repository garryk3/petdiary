import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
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
              icon: shadcn.LucideIcons.stethoscope,
              title: vm.hasPets ? l10n.healthNoPetTitle : l10n.petsEmptyTitle,
              message: l10n.healthNoPetMessage,
              actionLabel: l10n.homeAddPet,
              onAction: () => context.push(AppRoutes.petNew),
            );
          }
          final formatter = const DateFormatter();
          final upcoming = vm.upcomingHealthProcedures;
          final records = vm.healthRecordsForActivePet;
          final medications = vm.recentMedicationEntries;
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
                child: AppCard(
                  padding: EdgeInsets.zero,
                  child: upcoming.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: AppText(l10n.healthUpcomingEmpty),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var i = 0; i < upcoming.length; i++) ...[
                              if (i > 0)
                                const AppDivider(
                                  indent: AppSpacing.md,
                                  endIndent: AppSpacing.md,
                                ),
                              AppListTile(
                                title: upcoming[i].procedure.title.isEmpty
                                    ? upcoming[i].category.name
                                    : upcoming[i].procedure.title,
                                subtitle: [
                                  formatter.formatDateTime(
                                    upcoming[i].occurrence.scheduledAt,
                                  ),
                                  upcoming[i].category.name,
                                ].join(' · '),
                                leading: AppIcon(
                                  ProcedureCategoryIcons.iconFor(
                                    upcoming[i].category.iconKey,
                                  ),
                                  color: AppTheme.of(context)
                                      .colorScheme
                                      .primary,
                                ),
                                trailing: const AppIcon(
                                  shadcn.LucideIcons.chevronRight,
                                ),
                                onTap: () => context.push(
                                  AppRoutes.procedureEditPath(
                                    upcoming[i].procedure.id,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.healthMedicinesSection,
                child: AppCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (medications.isEmpty)
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: AppText(l10n.healthMedicationsEmpty),
                        )
                      else
                        for (var i = 0; i < medications.length; i++) ...[
                          if (i > 0)
                            const AppDivider(
                              indent: AppSpacing.md,
                              endIndent: AppSpacing.md,
                            ),
                          _medicationTile(
                            context,
                            l10n,
                            vm,
                            medications[i],
                            formatter,
                          ),
                        ],
                      const AppDivider(
                        indent: AppSpacing.md,
                        endIndent: AppSpacing.md,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AppButton(
                              label: l10n.healthAddMedicine,
                              variant: AppButtonVariant.tonal,
                              icon: shadcn.LucideIcons.pill,
                              onPressed: () =>
                                  context.push(AppRoutes.medicineNew),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            AppButton(
                              label: l10n.healthMedicationHistoryOpen,
                              variant: AppButtonVariant.text,
                              onPressed: () =>
                                  context.push(AppRoutes.medicationHistory),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.healthPassportSection,
                child: AppCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (records.isEmpty)
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: AppText(l10n.healthPassportEmpty),
                        )
                      else
                        for (var i = 0; i < records.length; i++) ...[
                          if (i > 0)
                            const AppDivider(
                              indent: AppSpacing.md,
                              endIndent: AppSpacing.md,
                            ),
                          _healthRecordTile(
                            context,
                            l10n,
                            vm,
                            records[i],
                            formatter,
                          ),
                        ],
                      const AppDivider(
                        indent: AppSpacing.md,
                        endIndent: AppSpacing.md,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: AppButton(
                          label: l10n.healthPassportAdd,
                          variant: AppButtonVariant.tonal,
                          icon: shadcn.LucideIcons.plus,
                          onPressed: () =>
                              context.push(AppRoutes.healthNewPath(pet.id)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.healthAllergiesSection,
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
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
                      const SizedBox(height: AppSpacing.sm),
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
                      const SizedBox(height: AppSpacing.sm),
                      AppButton(
                        label: l10n.healthOpenPassport,
                        variant: AppButtonVariant.text,
                        onPressed: () =>
                            context.push(AppRoutes.petEditPath(pet.id)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.healthSymptomsSection,
                child: AppCard(
                  padding: EdgeInsets.zero,
                  child: symptoms.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: AppText(l10n.healthSymptomsEmpty),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (var i = 0; i < symptoms.length; i++) ...[
                              if (i > 0)
                                const AppDivider(
                                  indent: AppSpacing.md,
                                  endIndent: AppSpacing.md,
                                ),
                              AppListTile(
                                title: symptoms[i].title.isEmpty
                                    ? diaryKindLabel(l10n, symptoms[i].kind)
                                    : symptoms[i].title,
                                subtitle: [
                                  diaryKindLabel(l10n, symptoms[i].kind),
                                  formatter.formatDateTime(
                                    symptoms[i].occurredAt,
                                  ),
                                  if (symptoms[i].notes.trim().isNotEmpty)
                                    symptoms[i].notes.trim(),
                                ].join(' · '),
                                leading: AppIcon(
                                  symptoms[i].kind == DiaryEntryKind.vet
                                      ? shadcn.LucideIcons.stethoscope
                                      : shadcn.LucideIcons.heartPulse,
                                  color: AppTheme.of(context)
                                      .colorScheme
                                      .primary,
                                ),
                                trailing: const AppIcon(
                                  shadcn.LucideIcons.chevronRight,
                                ),
                                onTap: () => context.push(
                                  AppRoutes.entryEditPath(symptoms[i].id),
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

  Widget _medicationTile(
    BuildContext context,
    AppLocalizations l10n,
    HealthViewModel vm,
    DiaryEntry entry,
    DateFormatter formatter,
  ) {
    final name = vm.medicineNameFor(entry) ?? entry.title;
    return AppListTile(
      title: name.isEmpty ? l10n.entryKindMedication : name,
      subtitle: [
        formatter.formatDateTime(entry.occurredAt),
        if (entry.notes.trim().isNotEmpty) entry.notes.trim(),
      ].join(' · '),
      leading: AppIcon(
        shadcn.LucideIcons.pill,
        color: AppTheme.of(context).colorScheme.primary,
      ),
      trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
      onTap: () => context.push(AppRoutes.entryEditPath(entry.id)),
    );
  }

  Widget _healthRecordTile(
    BuildContext context,
    AppLocalizations l10n,
    HealthViewModel vm,
    HealthRecord record,
    DateFormatter formatter,
  ) {
    final status = record.statusOn(vm.today);
    final statusLabel = switch (status) {
      HealthStatus.done => l10n.healthStatusDone,
      HealthStatus.upcoming => l10n.healthStatusUpcoming,
      HealthStatus.dueSoon => l10n.healthStatusDueSoon,
      HealthStatus.overdue => l10n.healthStatusOverdue,
    };
    final next = record.nextDate;
    final dateText = next == null
        ? formatter.format(record.performedOn)
        : formatter.format(next);
    return AppListTile(
      title: record.title.isEmpty ? l10n.healthTitle : record.title,
      subtitle: '$statusLabel · $dateText',
      leading: AppIcon(
        shadcn.LucideIcons.syringe,
        color: AppTheme.of(context).colorScheme.primary,
      ),
      trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
      onTap: () => context.push(AppRoutes.healthEditPath(record.id)),
    );
  }
}
