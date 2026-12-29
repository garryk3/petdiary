import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_category.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_categories_view_model.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Страница категорий процедур: список, создание, редактирование, удаление.
class ProcedureCategoriesScreen extends StatefulWidget {
  const ProcedureCategoriesScreen({super.key, required this.viewModel});

  final ProcedureCategoriesViewModel viewModel;

  @override
  State<ProcedureCategoriesScreen> createState() =>
      _ProcedureCategoriesScreenState();
}

class _ProcedureCategoriesScreenState extends State<ProcedureCategoriesScreen> {
  late ProcedureCategoriesViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant ProcedureCategoriesScreen oldWidget) {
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
      title: l10n.procedureCategoriesTitle,
      floatingActionButton: AppFloatingActionButton(
        icon: shadcn.LucideIcons.plus,
        tooltip: l10n.procedureCategoriesAdd,
        onPressed: () => context.push(AppRoutes.procedureCategoryNew),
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
          final categories = vm.categories.value;
          if (categories.isEmpty) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.shapes,
              title: l10n.procedureCategoriesEmptyTitle,
              message: l10n.procedureCategoriesEmptyMessage,
              actionLabel: l10n.procedureCategoriesAdd,
              onAction: () => context.push(AppRoutes.procedureCategoryNew),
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
              for (final category in categories) ...[
                _categoryCard(context, l10n, vm, category),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _categoryCard(
    BuildContext context,
    AppLocalizations l10n,
    ProcedureCategoriesViewModel vm,
    ProcedureCategory category,
  ) {
    final count = vm.usageCounts.value[category.id] ?? 0;
    return AppCard(
      padding: EdgeInsets.zero,
      child: AppListTile(
        title: category.name,
        subtitle: l10n.procedureCategoryUsageCount(count),
        leading: AppIcon(
          ProcedureCategoryIcons.iconFor(category.iconKey),
          color: AppTheme.of(context).colorScheme.primary,
        ),
        trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
        onTap: () =>
            context.push(AppRoutes.procedureCategoryEditPath(category.id)),
      ),
    );
  }
}
