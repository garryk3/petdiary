import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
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
                                context.go('${AppRoutes.diary}?filter=health'),
                          ),
                        ],
                      ),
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
}
