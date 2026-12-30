import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/weight/ui/weight_form_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Форма добавления/редактирования взвешивания.
class WeightFormScreen extends StatefulWidget {
  const WeightFormScreen({super.key, required this.viewModel});

  final WeightFormViewModel viewModel;

  @override
  State<WeightFormScreen> createState() => _WeightFormScreenState();
}

class _WeightFormScreenState extends State<WeightFormScreen> {
  late WeightFormViewModel _viewModel = widget.viewModel;
  final TextEditingController _weight = TextEditingController();
  final TextEditingController _note = TextEditingController();
  int? _petId;
  DateTime _measuredOn = DateTime.now();

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    await _viewModel.init();
    if (!mounted) return;
    final existing = _viewModel.existing.value;
    final pets = _viewModel.pets.value;
    if (existing != null) {
      _petId = existing.petId;
    } else {
      final initial = _viewModel.initialPetId;
      _petId ??= initial != null && pets.any((p) => p.id == initial)
          ? initial
          : (pets.isNotEmpty ? pets.first.id : null);
    }
    if (existing != null) {
      _petId = existing.petId;
      _weight.text = _kg(existing.weightGrams);
      _note.text = existing.note;
      _measuredOn = DateTime(
        existing.measuredOn.year,
        existing.measuredOn.month,
        existing.measuredOn.day,
      );
    }
    if (mounted) setState(() {});
  }

  static String _kg(int grams) {
    final value = grams / 1000;
    return value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(1);
  }

  @override
  void didUpdateWidget(covariant WeightFormScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel;
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    _weight.dispose();
    _note.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final ok = await _viewModel.save(
      petId: _petId,
      measuredOn: LocalDate.fromDateTime(_measuredOn),
      weightRaw: _weight.text,
      note: _note.text,
    );
    if (!mounted) return;
    if (!ok) {
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(context, message: l10n.weightSaveFailed, isError: true);
      }
      return;
    }
    showAppSnackBar(context, message: l10n.weightSaved);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final date = const DateFormatter().format(
      LocalDate.fromDateTime(_measuredOn),
    );
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (context) => AppConfirmDialog(
        title: l10n.weightDeleteConfirmTitle,
        message: l10n.weightDeleteConfirmMessage(date),
        confirmLabel: l10n.weightDeleteConfirm,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
    if (confirmed != true) return;
    await _viewModel.delete();
    if (!mounted) return;
    showAppSnackBar(context, message: l10n.weightDeleted);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final formatter = const DateFormatter();
    return AppScaffold(
      title: _viewModel.isEditing
          ? l10n.weightFormEditTitle
          : l10n.weightFormNewTitle,
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: AppSkeleton(width: double.infinity, height: 120),
            );
          }
          final pets = vm.pets.value;
          return AppListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            children: [
              AppFormSection(
                title: l10n.weightTitle,
                children: [
                  if (pets.isEmpty)
                    AppWarningBanner(
                      message: l10n.petsEmptyMessage,
                      icon: shadcn.LucideIcons.pawPrint,
                    )
                  else
                    AppSelect<int>(
                      label: l10n.diaryPetLabel,
                      value: _petId,
                      errorText: vm.petInvalid.value
                          ? l10n.healthPetRequired
                          : null,
                      items: [
                        for (final pet in pets)
                          AppSelectItem<int>(
                            value: pet.id,
                            label: '${pet.emoji} ${pet.name}',
                          ),
                      ],
                      onChanged: (value) => setState(() => _petId = value),
                    ),
                  AppDatePickerField(
                    label: l10n.weightDateLabel,
                    valueText: formatter.format(
                      LocalDate.fromDateTime(_measuredOn),
                    ),
                    firstDate: DateTime(1990),
                    lastDate: DateTime.now().add(const Duration(days: 1)),
                    onChanged: (value) => setState(() => _measuredOn = value),
                  ),
                  AppTextField(
                    label: l10n.weightValueLabel,
                    controller: _weight,
                    hint: l10n.weightValueHint,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    errorText: vm.weightInvalid.value
                        ? l10n.weightValueInvalid
                        : null,
                  ),
                  AppTextField(
                    label: l10n.weightNoteLabel,
                    controller: _note,
                    hint: l10n.weightNoteHint,
                    maxLines: 2,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: l10n.save,
                icon: shadcn.LucideIcons.save,
                pending: vm.saving.value,
                onPressed: pets.isEmpty ? null : () => unawaited(_save()),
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
