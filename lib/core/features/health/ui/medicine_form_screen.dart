import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/features/health/ui/medicine_form_view_model.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Форма лекарства справочника: название и описание.
class MedicineFormScreen extends StatefulWidget {
  const MedicineFormScreen({super.key, required this.viewModel});

  final MedicineFormViewModel viewModel;

  @override
  State<MedicineFormScreen> createState() => _MedicineFormScreenState();
}

class _MedicineFormScreenState extends State<MedicineFormScreen> {
  late MedicineFormViewModel _viewModel = widget.viewModel;
  final TextEditingController _name = TextEditingController();
  final TextEditingController _description = TextEditingController();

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
      _description.text = existing.description;
      setState(() {});
    }
  }

  @override
  void didUpdateWidget(covariant MedicineFormScreen oldWidget) {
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
    _description.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final ok = await _viewModel.save(
      name: _name.text,
      description: _description.text,
    );
    if (!mounted) return;
    if (!ok) {
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(
          context,
          message: l10n.medicineSaveFailed,
          isError: true,
        );
      }
      return;
    }
    showAppSnackBar(context, message: l10n.medicineSaved);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final name = _name.text.trim().isEmpty
        ? l10n.medicinesTitle
        : _name.text.trim();
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (dialogContext) => AppConfirmDialog(
        title: l10n.medicineDeleteConfirmTitle,
        message: l10n.medicineDeleteConfirmMessage(name),
        confirmLabel: l10n.medicineDeleteConfirm,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        onCancel: () => Navigator.of(dialogContext).pop(false),
        onConfirm: () => Navigator.of(dialogContext).pop(true),
      ),
    );
    if (confirmed != true) return;
    final ok = await _viewModel.delete();
    if (!mounted) return;
    if (!ok) {
      final inUse = _viewModel.inUseCount.value;
      if (inUse != null) {
        await showAppDialog<void>(
          context: context,
          builder: (dialogContext) => AppDialog(
            title: AppText(
              l10n.medicineInUseTitle,
              style: AppTheme.of(dialogContext).textTheme.titleLarge,
            ),
            content: AppText(l10n.medicineInUse(inUse)),
            actions: [
              AppButton(
                label: l10n.commonDone,
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
            ],
          ),
        );
        return;
      }
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(
          context,
          message: l10n.medicineSaveFailed,
          isError: true,
        );
      }
      return;
    }
    showAppSnackBar(context, message: l10n.medicineDeleted);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: _viewModel.isEditing
          ? l10n.medicineFormEditTitle
          : l10n.medicineFormNewTitle,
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
                title: l10n.medicinesTitle,
                children: [
                  AppTextField(
                    label: l10n.medicineNameLabel,
                    controller: _name,
                    hint: l10n.medicineNameHint,
                    errorText: vm.nameInvalid.value
                        ? l10n.medicineNameRequired
                        : null,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.medicineDescriptionLabel,
                    controller: _description,
                    hint: l10n.medicineDescriptionHint,
                    maxLines: 4,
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
