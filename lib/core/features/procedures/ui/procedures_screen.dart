import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_view_model.dart';
import 'package:petdiary/core/presentation/labels.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Список периодических процедур с переключателем активности.
class ProceduresScreen extends StatefulWidget {
  const ProceduresScreen({super.key, required this.viewModel});

  final ProceduresViewModel viewModel;

  @override
  State<ProceduresScreen> createState() => _ProceduresScreenState();
}

class _ProceduresScreenState extends State<ProceduresScreen> {
  late ProceduresViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant ProceduresScreen oldWidget) {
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
      appBar: AppTopAppBar(
        title: l10n.proceduresTitle,
        actions: [
          AppIconButton(
            icon: shadcn.LucideIcons.shapes,
            tooltip: l10n.proceduresCategoriesTooltip,
            onPressed: () => context.push(AppRoutes.procedureCategories),
          ),
        ],
      ),
      floatingActionButton: AppFloatingActionButton(
        icon: shadcn.LucideIcons.plus,
        tooltip: l10n.proceduresAdd,
        onPressed: () => context.push(AppRoutes.procedureNew),
      ),
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppSkeleton(width: double.infinity, height: 96),
                  SizedBox(height: AppSpacing.xs),
                  AppSkeleton(width: double.infinity, height: 96),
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
          final procedures = vm.procedures.value;
          if (procedures.isEmpty) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.listChecks,
              title: l10n.proceduresEmptyTitle,
              message: vm.categories.value.isEmpty
                  ? l10n.proceduresNeedCategory
                  : l10n.proceduresEmptyMessage,
              actionLabel: vm.categories.value.isEmpty
                  ? l10n.procedureAddCategory
                  : l10n.proceduresAdd,
              onAction: () => context.push(
                vm.categories.value.isEmpty
                    ? AppRoutes.procedureCategoryNew
                    : AppRoutes.procedureNew,
              ),
            );
          }
          return AppListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            children: [
              for (final procedure in procedures) ...[
                _ProcedureCard(
                  procedure: procedure,
                  categoryIcon: _categoryIcon(vm, procedure),
                  categoryLabel: _categoryLabel(vm, procedure),
                  schedule: procedureScheduleLabel(l10n, procedure),
                  petLabel: _petLabel(l10n, vm, procedure),
                  onTap: () =>
                      context.push(AppRoutes.procedureEditPath(procedure.id)),
                  onToggle: (value) => unawaited(
                    vm.toggle(
                      procedure,
                      value,
                      notificationBody: l10n.procedureNotificationBody,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
          );
        },
      ),
    );
  }

  static IconData _categoryIcon(ProceduresViewModel vm, Procedure procedure) {
    final category = vm.categories.value[procedure.categoryId];
    return category == null
        ? shadcn.LucideIcons.listChecks
        : ProcedureCategoryIcons.iconFor(category.iconKey);
  }

  static String _categoryLabel(ProceduresViewModel vm, Procedure procedure) {
    final category = vm.categories.value[procedure.categoryId];
    return category == null ? '' : category.name;
  }

  static String _petLabel(
    AppLocalizations l10n,
    ProceduresViewModel vm,
    Procedure procedure,
  ) {
    final petId = procedure.petId;
    if (petId == null) return l10n.reminderNoPet;
    final pet = vm.pets.value[petId];
    return pet == null ? l10n.reminderNoPet : '${pet.emoji} ${pet.name}';
  }
}

class _ProcedureCard extends StatelessWidget {
  const _ProcedureCard({
    required this.procedure,
    required this.categoryIcon,
    required this.categoryLabel,
    required this.schedule,
    required this.petLabel,
    required this.onTap,
    required this.onToggle,
  });

  final Procedure procedure;
  final IconData categoryIcon;
  final String categoryLabel;
  final String schedule;
  final String petLabel;
  final VoidCallback onTap;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = AppTheme.of(context);
    final subtitle = <String>[
      if (categoryLabel.isNotEmpty) categoryLabel,
      petLabel,
      schedule,
      if (procedure.requiresData) l10n.procedureRequiresDataLabel,
    ].join(' · ');
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppListTile(
            title: procedure.title,
            subtitle: subtitle,
            leading: AppIcon(
              categoryIcon,
              color: procedure.active
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),
            trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
            onTap: onTap,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: AppSwitch(
              value: procedure.active,
              label: l10n.procedureActiveLabel,
              onChanged: onToggle,
            ),
          ),
        ],
      ),
    );
  }
}
