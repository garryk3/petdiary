import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_category_form_view_model.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Форма категории процедур.
class ProcedureCategoryFormScreen extends StatefulWidget {
  const ProcedureCategoryFormScreen({super.key, required this.viewModel});

  final ProcedureCategoryFormViewModel viewModel;

  @override
  State<ProcedureCategoryFormScreen> createState() =>
      _ProcedureCategoryFormScreenState();
}

class _ProcedureCategoryFormScreenState
    extends State<ProcedureCategoryFormScreen> {
  late ProcedureCategoryFormViewModel _viewModel = widget.viewModel;
  final TextEditingController _name = TextEditingController();
  String _iconKey = ProcedureCategoryIcons.defaultKey;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    await _viewModel.init();
    if (!mounted) return;
    final existing = _viewModel.existing.value;
    if (existing != null) {
      _name.text = existing.name;
      _iconKey = ProcedureCategoryIcons.normalize(existing.iconKey);
      setState(() {});
    }
  }

  @override
  void didUpdateWidget(covariant ProcedureCategoryFormScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel;
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final ok = await _viewModel.save(name: _name.text, iconKey: _iconKey);
    if (!mounted) return;
    if (!ok) {
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(
          context,
          message: l10n.procedureCategorySaveFailed,
          isError: true,
        );
      }
      return;
    }
    showAppSnackBar(context, message: l10n.procedureCategorySaved);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final name = _name.text.trim().isEmpty
        ? l10n.procedureCategoriesTitle
        : _name.text.trim();
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (context) => AppConfirmDialog(
        title: l10n.procedureCategoryDeleteConfirmTitle,
        message: l10n.procedureCategoryDeleteConfirmMessage(name),
        confirmLabel: l10n.procedureCategoryDeleteConfirm,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
    if (confirmed != true) return;
    final ok = await _viewModel.delete();
    if (!mounted) return;
    if (!ok) {
      final used = _viewModel.blockedByUsage.value;
      if (used != null) {
        await showAppDialog<void>(
          context: context,
          builder: (context) => AppDialog(
            title: AppText(
              l10n.procedureCategoriesTitle,
              style: AppTheme.of(context).textTheme.titleLarge,
            ),
            content: AppText(l10n.procedureCategoryInUse(used)),
            actions: [
              AppButton(
                label: l10n.commonDone,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        );
      } else if (_viewModel.saveFailed.value) {
        showAppSnackBar(
          context,
          message: l10n.procedureCategorySaveFailed,
          isError: true,
        );
      }
      return;
    }
    showAppSnackBar(context, message: l10n.procedureCategoryDeleted);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: _viewModel.isEditing
          ? l10n.procedureCategoryFormEditTitle
          : l10n.procedureCategoryFormNewTitle,
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: AppSkeleton(width: double.infinity, height: 96),
            );
          }
          return AppListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            children: [
              AppFormSection(
                title: l10n.procedureCategoriesTitle,
                children: [
                  AppTextField(
                    label: l10n.procedureCategoryNameLabel,
                    controller: _name,
                    hint: l10n.procedureCategoryNameHint,
                    errorText: vm.nameInvalid.value
                        ? l10n.procedureCategoryNameRequired
                        : null,
                    textInputAction: TextInputAction.next,
                  ),
                  AppText(
                    l10n.procedureCategoryIconLabel,
                    style: AppTheme.of(context).textTheme.bodyMedium,
                  ),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final option in ProcedureCategoryIcons.options)
                        AppFilterChip(
                          label: ProcedureCategoryIcons.label(l10n, option.key),
                          icon: option.icon,
                          selected: _iconKey == option.key,
                          onSelected: (_) =>
                              setState(() => _iconKey = option.key),
                        ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: l10n.save,
                icon: shadcn.LucideIcons.save,
                pending: vm.saving.value,
                onPressed: () => unawaited(_save()),
              ),
              if (vm.isEditing) ...[
                const SizedBox(height: AppSpacing.sm),
                AppButton(
                  label: l10n.delete,
                  variant: AppButtonVariant.destructive,
                  onPressed: () => unawaited(_delete()),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
