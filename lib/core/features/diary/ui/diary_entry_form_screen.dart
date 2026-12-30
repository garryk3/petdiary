import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry.dart';
import 'package:petdiary/core/features/diary/ui/diary_entry_form_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/app_time_picker_field.dart';
import 'package:petdiary/core/presentation/labels.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Форма создания/редактирования записи дневника.
class DiaryEntryFormScreen extends StatefulWidget {
  const DiaryEntryFormScreen({super.key, required this.viewModel});

  final DiaryEntryFormViewModel viewModel;

  @override
  State<DiaryEntryFormScreen> createState() => _DiaryEntryFormScreenState();
}

class _DiaryEntryFormScreenState extends State<DiaryEntryFormScreen> {
  late DiaryEntryFormViewModel _viewModel = widget.viewModel;
  final TextEditingController _title = TextEditingController();
  final TextEditingController _notes = TextEditingController();
  final TextEditingController _duration = TextEditingController();
  final TextEditingController _amount = TextEditingController();
  shadcn.TimeOfDay _time = shadcn.TimeOfDay.now();
  DiaryEntryKind _kind = DiaryEntryKind.walk;
  int? _petId;
  int? _medicineId;
  DateTime _date = DateTime.now();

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
      _kind = existing.kind;
      _title.text = existing.title;
      _notes.text = existing.notes;
      _duration.text = existing.durationMinutes?.toString() ?? '';
      _amount.text = existing.amountGrams?.toString() ?? '';
      _medicineId = existing.medicineId;
      final local = existing.occurredAt.toLocal();
      _date = local;
      _time = shadcn.TimeOfDay(hour: local.hour, minute: local.minute);
    }
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(covariant DiaryEntryFormScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel;
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    _duration.dispose();
    _amount.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  DateTime _occurredAt() =>
      DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute);

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final occurredAt = _occurredAt();
    final trimmedTitle = _title.text.trim();
    final effectiveTitle = trimmedTitle.isEmpty
        ? diaryKindLabel(l10n, _kind)
        : trimmedTitle;
    final ok = await _viewModel.save(
      petId: _petId,
      kind: _kind,
      title: effectiveTitle,
      notes: _notes.text,
      durationRaw: _kind == DiaryEntryKind.walk ? _duration.text : '',
      amountRaw: _kind == DiaryEntryKind.feeding ? _amount.text : '',
      medicineId: _kind == DiaryEntryKind.medication ? _medicineId : null,
      occurredAt: occurredAt,
    );
    if (!mounted) return;
    if (!ok) {
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(context, message: l10n.diarySaveFailed, isError: true);
      }
      return;
    }
    showAppSnackBar(context, message: l10n.diarySaved);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final title = _title.text.trim().isEmpty
        ? diaryKindLabel(l10n, _kind)
        : _title.text.trim();
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (context) => AppConfirmDialog(
        title: l10n.diaryDeleteConfirmTitle,
        message: l10n.diaryDeleteConfirmMessage(title),
        confirmLabel: l10n.diaryDeleteConfirm,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
    if (confirmed != true) return;
    await _viewModel.delete();
    if (!mounted) return;
    showAppSnackBar(context, message: l10n.diaryDeleted);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final formatter = const DateFormatter();
    return AppScaffold(
      title: _viewModel.isEditing ? l10n.diaryEditTitle : l10n.diaryNewTitle,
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
                title: l10n.diaryTitle,
                children: [
                  if (pets.isEmpty)
                    AppWarningBanner(
                      message: l10n.diaryNeedPet,
                      icon: shadcn.LucideIcons.pawPrint,
                    )
                  else
                    AppSelect<int>(
                      label: l10n.diaryPetLabel,
                      value: _petId,
                      errorText: vm.petInvalid.value
                          ? l10n.diaryPetMissing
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
                  AppSelect<DiaryEntryKind>(
                    label: l10n.diaryKindLabel,
                    value: _kind,
                    items: [
                      for (final kind in DiaryEntryKind.values)
                        AppSelectItem<DiaryEntryKind>(
                          value: kind,
                          label: diaryKindLabel(l10n, kind),
                        ),
                    ],
                    onChanged: (value) => setState(() => _kind = value),
                  ),
                  if (_kind == DiaryEntryKind.medication) ...[
                    if (vm.medicines.value.isEmpty) ...[
                      AppText(
                        l10n.diaryMedicineEmptyHint,
                        style: AppTheme.of(context).textTheme.bodySmall,
                      ),
                      AppButton(
                        label: l10n.diaryMedicineAdd,
                        variant: AppButtonVariant.tonal,
                        icon: shadcn.LucideIcons.pill,
                        onPressed: () => context.push(AppRoutes.medicineNew),
                      ),
                    ] else
                      AppSelect<int?>(
                        label: l10n.diaryMedicineLabel,
                        value: _medicineId,
                        hint: l10n.diaryMedicineNone,
                        items: [
                          AppSelectItem<int?>(
                            value: null,
                            label: l10n.diaryMedicineNone,
                          ),
                          for (final medicine in vm.medicines.value)
                            AppSelectItem<int?>(
                              value: medicine.id,
                              label: medicine.name,
                            ),
                        ],
                        onChanged: (value) =>
                            setState(() => _medicineId = value),
                      ),
                  ],
                  AppTextField(
                    label: l10n.diaryTitleLabel,
                    controller: _title,
                    hint: l10n.diaryTitleHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppDatePickerField(
                    label: l10n.diaryDateTimeLabel,
                    valueText: formatter.format(LocalDate.fromDateTime(_date)),
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                    onChanged: (value) => setState(() => _date = value),
                  ),
                  AppTimePickerField(
                    label: l10n.reminderTimeLabel,
                    value: _time,
                    placeholder: l10n.timePickerPlaceholder,
                    onChanged: (value) => setState(() => _time = value),
                  ),
                  if (_kind == DiaryEntryKind.walk)
                    AppTextField(
                      label: l10n.diaryDurationLabel,
                      controller: _duration,
                      hint: l10n.diaryDurationHint,
                      keyboardType: TextInputType.number,
                      errorText: vm.durationInvalid.value
                          ? l10n.diaryDurationInvalid
                          : null,
                    ),
                  if (_kind == DiaryEntryKind.feeding)
                    AppTextField(
                      label: l10n.diaryAmountLabel,
                      controller: _amount,
                      hint: l10n.diaryAmountHint,
                      keyboardType: TextInputType.number,
                      errorText: vm.amountInvalid.value
                          ? l10n.diaryAmountInvalid
                          : null,
                    ),
                  AppTextField(
                    label: l10n.diaryNotesLabel,
                    controller: _notes,
                    hint: l10n.diaryNotesHint,
                    maxLines: 3,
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
