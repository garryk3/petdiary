import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/health/ui/health_form_view_model.dart';
import 'package:petdiary/core/presentation/attachment_preview.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Форма записи ветпаспорта.
class HealthFormScreen extends StatefulWidget {
  const HealthFormScreen({super.key, required this.viewModel});

  final HealthFormViewModel viewModel;

  @override
  State<HealthFormScreen> createState() => _HealthFormScreenState();
}

class _HealthFormScreenState extends State<HealthFormScreen> {
  late HealthFormViewModel _viewModel = widget.viewModel;
  final TextEditingController _title = TextEditingController();
  final TextEditingController _reminderDays = TextEditingController(text: '7');
  final TextEditingController _dose = TextEditingController();
  final TextEditingController _clinic = TextEditingController();
  final TextEditingController _doctor = TextEditingController();
  final TextEditingController _notes = TextEditingController();
  HealthRecordKind _kind = HealthRecordKind.vaccination;
  int? _petId;
  DateTime _performedOn = DateTime.now();
  bool _hasNext = true;
  DateTime? _nextDate;
  String? _attachmentPath;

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
      _reminderDays.text = '${existing.reminderDaysBefore}';
      _dose.text = existing.dose;
      _clinic.text = existing.clinic;
      _doctor.text = existing.doctor;
      _notes.text = existing.notes;
      _attachmentPath = existing.attachmentPath;
      _petId = existing.petId;
      _performedOn = DateTime(
        existing.performedOn.year,
        existing.performedOn.month,
        existing.performedOn.day,
      );
      _nextDate = existing.nextDate == null
          ? null
          : DateTime(
              existing.nextDate!.year,
              existing.nextDate!.month,
              existing.nextDate!.day,
            );
      _hasNext = _nextDate != null;
    }
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(covariant HealthFormScreen oldWidget) {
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
    _reminderDays.dispose();
    _dose.dispose();
    _clinic.dispose();
    _doctor.dispose();
    _notes.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final perf = LocalDate.fromDateTime(_performedOn);
    final next = _hasNext && _nextDate != null
        ? LocalDate.fromDateTime(_nextDate!)
        : null;
    final ok = await _viewModel.save(
      petId: _petId,
      kind: _kind,
      title: _title.text,
      performedOn: perf,
      nextDate: next,
      reminderDaysRaw: _reminderDays.text,
      dose: _dose.text,
      clinic: _clinic.text,
      doctor: _doctor.text,
      notes: _notes.text,
      attachmentPath: _attachmentPath,
      notificationBody: l10n.healthRecordNotificationBody,
    );
    if (!mounted) return;
    if (!ok) {
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(context, message: l10n.healthSaveFailed, isError: true);
      }
      return;
    }
    showAppSnackBar(context, message: l10n.healthSaved);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final title = _title.text.trim().isEmpty
        ? l10n.healthTitle
        : _title.text.trim();
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (context) => AppConfirmDialog(
        title: l10n.healthDeleteConfirmTitle,
        message: l10n.healthDeleteConfirmMessage(title),
        confirmLabel: l10n.healthDeleteConfirm,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
    if (confirmed != true) return;
    await _viewModel.delete();
    if (!mounted) return;
    showAppSnackBar(context, message: l10n.healthDeleted);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final formatter = const DateFormatter();
    return AppScaffold(
      title: _viewModel.isEditing
          ? l10n.healthFormEditTitle
          : l10n.healthFormNewTitle,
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
                title: l10n.healthKindLabel,
                children: [
                  if (pets.isEmpty)
                    AppWarningBanner(
                      message: l10n.healthPetRequired,
                      icon: shadcn.LucideIcons.pawPrint,
                    )
                  else
                    AppSelect<int>(
                      label: l10n.healthPetLabel,
                      value: _petId,
                      enabled:
                          _viewModel.isEditing ||
                          _viewModel.initialPetId == null,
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
                  AppSelect<HealthRecordKind>(
                    label: l10n.healthKindLabel,
                    value: _kind,
                    items: [
                      for (final kind in HealthRecordKind.values)
                        AppSelectItem<HealthRecordKind>(
                          value: kind,
                          label: _kindLabel(l10n, kind),
                        ),
                    ],
                    onChanged: (value) => setState(() => _kind = value),
                  ),
                  AppTextField(
                    label: l10n.healthTitleLabel,
                    controller: _title,
                    hint: l10n.healthTitleHint,
                    errorText: vm.titleInvalid.value
                        ? l10n.healthTitleRequired
                        : null,
                    textInputAction: TextInputAction.next,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppFormSection(
                title: l10n.healthPerformedLabel,
                children: [
                  AppDatePickerField(
                    label: l10n.healthPerformedLabel,
                    valueText: formatter.format(
                      LocalDate.fromDateTime(_performedOn),
                    ),
                    firstDate: DateTime(1990),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                    onChanged: (value) => setState(() => _performedOn = value),
                  ),
                  AppSwitch(
                    value: _hasNext,
                    label: l10n.healthNextEnabled,
                    onChanged: (value) => setState(() {
                      _hasNext = value;
                      _nextDate ??= _performedOn.add(const Duration(days: 365));
                    }),
                  ),
                  if (_hasNext)
                    AppDatePickerField(
                      label: l10n.healthNextLabel,
                      valueText: _nextDate == null
                          ? l10n.petBirthDateNotSet
                          : formatter.format(
                              LocalDate.fromDateTime(_nextDate!),
                            ),
                      firstDate: DateTime(1990),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                      errorText: vm.nextBeforePerformed.value
                          ? l10n.healthNextBeforePerformed
                          : null,
                      onChanged: (value) => setState(() => _nextDate = value),
                    ),
                  if (_hasNext)
                    AppTextField(
                      label: l10n.healthReminderDaysLabel,
                      controller: _reminderDays,
                      helperText: l10n.healthReminderHint,
                      keyboardType: TextInputType.number,
                      errorText: vm.reminderDaysInvalid.value
                          ? l10n.healthReminderDaysInvalid
                          : null,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppFormSection(
                title: l10n.healthNotesLabel,
                children: [
                  AppTextField(
                    label: l10n.healthDoseLabel,
                    controller: _dose,
                    hint: l10n.healthDoseHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.healthClinicLabel,
                    controller: _clinic,
                    hint: l10n.healthClinicHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.healthDoctorLabel,
                    controller: _doctor,
                    hint: l10n.healthDoctorHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.healthNotesLabel,
                    controller: _notes,
                    hint: l10n.healthNotesHint,
                    maxLines: 3,
                  ),
                  AttachmentField(
                    label: l10n.healthAttachmentLabel,
                    path: _attachmentPath,
                    gateway: vm.attachments,
                    emptyLabel: l10n.attachmentEmpty,
                    pickLabel: l10n.attachmentPick,
                    replaceLabel: l10n.attachmentReplace,
                    removeLabel: l10n.attachmentRemove,
                    onChanged: (path) => setState(() => _attachmentPath = path),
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

  static String _kindLabel(AppLocalizations l10n, HealthRecordKind kind) =>
      switch (kind) {
        HealthRecordKind.vaccination => l10n.healthKindVaccination,
        HealthRecordKind.deworming => l10n.healthKindDeworming,
        HealthRecordKind.parasite => l10n.healthKindParasite,
        HealthRecordKind.checkup => l10n.healthKindCheckup,
        HealthRecordKind.other => l10n.healthKindOther,
      };
}
