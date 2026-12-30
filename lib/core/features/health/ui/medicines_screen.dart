import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/health/ui/medicines_view_model.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Справочник лекарств: список, добавление, редактирование, удаление.
class MedicinesScreen extends StatefulWidget {
  const MedicinesScreen({super.key, required this.viewModel});

  final MedicinesViewModel viewModel;

  @override
  State<MedicinesScreen> createState() => _MedicinesScreenState();
}

class _MedicinesScreenState extends State<MedicinesScreen> {
  late MedicinesViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant MedicinesScreen oldWidget) {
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
      title: l10n.medicinesTitle,
      floatingActionButton: AppFloatingActionButton(
        icon: shadcn.LucideIcons.plus,
        tooltip: l10n.medicinesAdd,
        onPressed: () => context.push(AppRoutes.medicineNew),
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
          final medicines = vm.medicines.value;
          if (medicines.isEmpty) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.pill,
              title: l10n.medicinesEmptyTitle,
              message: l10n.medicinesEmptyMessage,
              actionLabel: l10n.medicinesAdd,
              onAction: () => context.push(AppRoutes.medicineNew),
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
              for (final medicine in medicines) ...[
                AppCard(
                  padding: EdgeInsets.zero,
                  child: AppListTile(
                    title: medicine.name,
                    subtitle: medicine.description.trim().isEmpty
                        ? null
                        : medicine.description.trim(),
                    leading: AppIcon(
                      shadcn.LucideIcons.pill,
                      color: AppTheme.of(context).colorScheme.primary,
                    ),
                    trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
                    onTap: () =>
                        context.push(AppRoutes.medicineEditPath(medicine.id)),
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
}
