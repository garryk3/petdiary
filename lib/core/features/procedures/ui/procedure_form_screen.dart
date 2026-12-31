import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/procedures/domain/procedure.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_form_view_model.dart';
import 'package:petdiary/core/presentation/app_time_picker_field.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/labels.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Форма создания/редактирования периодической процедуры.
class ProcedureFormScreen extends StatefulWidget {
  const ProcedureFormScreen({super.key, required this.viewModel});

  final ProcedureFormViewModel viewModel;

  @override
  State<ProcedureFormScreen> createState() => _ProcedureFormScreenState();
}

class _ProcedureFormScreenState extends State<ProcedureFormScreen> {
  static const int _addMedicineId = -1;
  late ProcedureFormViewModel _viewModel = widget.viewModel;
  final TextEditingController _title = TextEditingController();
  final TextEditingController _notes = TextEditingController();
  final TextEditingController _intervalValue = TextEditingController(text: '1');
  int? _categoryId;
  int? _petId;
  int? _medicineId;
  HealthProcedureKind? _healthKind;
  bool _completedOnCreate = false;
  ProcedureScheduleType _scheduleType = ProcedureScheduleType.daily;
  ProcedureIntervalUnit? _intervalUnit = ProcedureIntervalUnit.days;
  ProcedureIntervalAnchor? _intervalAnchor = ProcedureIntervalAnchor.fixed;
  int _weekdaysMask = 0x7F;
  List<ClockTime> _times = const [ClockTime(9, 0)];
  DateTime _startDate = DateTime.now();
  bool _hasEndDate = false;
  DateTime? _endDate;
  bool _active = true;
  bool _requiresData = false;
  bool _showOnHome = true;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    await _viewModel.init();
    if (!mounted) return;
    final existing = _viewModel.existing.value;
    final categories = _viewModel.categories.value;
    final pets = _viewModel.pets.value;
    if (existing != null) {
      _categoryId = existing.categoryId;
      _petId = existing.petId;
      _medicineId = existing.medicineId;
      _healthKind = existing.healthKind;
      _showOnHome = existing.showOnHome;
      _title.text = existing.title;
      _notes.text = existing.notes;
      _scheduleType = existing.scheduleType;
      _intervalValue.text = '${existing.intervalValue ?? 1}';
      _intervalUnit = existing.intervalUnit ?? ProcedureIntervalUnit.days;
      _intervalAnchor =
          existing.intervalAnchor ?? ProcedureIntervalAnchor.fixed;
      _weekdaysMask = existing.weekdaysMask;
      _times = existing.times.isEmpty
          ? const [ClockTime(9, 0)]
          : [...existing.times];
      _startDate = DateTime(
        existing.startDate.year,
        existing.startDate.month,
        existing.startDate.day,
      );
      _hasEndDate = existing.endDate != null;
      _endDate = existing.endDate == null
          ? null
          : DateTime(
              existing.endDate!.year,
              existing.endDate!.month,
              existing.endDate!.day,
            );
      _active = existing.active;
      _requiresData = existing.requiresData;
    } else {
      _scheduleType = _viewModel.initialCategoryKey == 'health'
          ? ProcedureScheduleType.once
          : ProcedureScheduleType.daily;
      final key = _viewModel.initialCategoryKey;
      if (_categoryId == null && categories.isNotEmpty) {
        _categoryId = categories
            .where((category) => key != null && category.systemKey == key)
            .map((category) => category.id)
            .firstOrNull;
        _categoryId ??= categories.first.id;
      }
      _petId = _defaultPetId(pets);
    }
    _petId ??= _defaultPetId(pets);
    if (mounted) setState(() {});
  }

  int? _defaultPetId(List<Pet> pets) {
    if (pets.isEmpty) return null;
    final initial = _viewModel.initialPetId;
    return pets.any((pet) => pet.id == initial) ? initial : pets.first.id;
  }

  Future<void> _openMedicines() async {
    await context.push(AppRoutes.medicines);
    if (!mounted) return;
    setState(() {});
  }

  @override
  void didUpdateWidget(covariant ProcedureFormScreen oldWidget) {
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
    _intervalValue.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  void _addTime() {
    if (_times.length >= Procedure.maxTimesPerDay) return;
    setState(() {
      _times = [..._times, const ClockTime(9, 0)];
    });
  }

  void _removeTime(int index) {
    setState(() {
      _times = [..._times]..removeAt(index);
    });
  }

  void _updateTime(int index, shadcn.TimeOfDay value) {
    setState(() {
      final next = [..._times];
      next[index] = ClockTime(value.hour, value.minute);
      _times = next;
    });
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final ok = await _viewModel.save(
      categoryId: _categoryId,
      petId: _petId,
      medicineId: _medicineId,
      healthKind: _healthKind,
      title: _title.text,
      notes: _notes.text,
      scheduleType: _scheduleType,
      intervalValueRaw: _intervalValue.text,
      intervalUnit: _intervalUnit,
      intervalAnchor: _intervalAnchor,
      weekdaysMask: _weekdaysMask,
      times: _times,
      startDate: LocalDate.fromDateTime(_startDate),
      endDate: _hasEndDate && _endDate != null
          ? LocalDate.fromDateTime(_endDate!)
          : null,
      active: _active,
      requiresData: _requiresData,
      showOnHome: _showOnHome,
      notificationBody: l10n.procedureNotificationBody,
      markDoneOnCreate: _completedOnCreate && !_viewModel.isEditing,
    );
    if (!mounted) return;
    if (!ok) {
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(
          context,
          message: l10n.procedureSaveFailed,
          isError: true,
        );
      }
      return;
    }
    showAppSnackBar(context, message: l10n.procedureSaved);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final title = _title.text.trim().isEmpty
        ? l10n.proceduresTitle
        : _title.text.trim();
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (context) => AppConfirmDialog(
        title: l10n.procedureDeleteConfirmTitle,
        message: l10n.procedureDeleteConfirmMessage(title),
        confirmLabel: l10n.procedureDeleteConfirm,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
    if (confirmed != true) return;
    await _viewModel.delete(notificationBody: l10n.procedureNotificationBody);
    if (!mounted) return;
    showAppSnackBar(context, message: l10n.procedureDeleted);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = AppTheme.of(context);
    final formatter = const DateFormatter();
    return AppScaffold(
      title: _viewModel.isEditing
          ? l10n.procedureFormEditTitle
          : l10n.procedureFormNewTitle,
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: AppSkeleton(width: double.infinity, height: 120),
            );
          }
          final categories = vm.categories.value;
          final selectedCategory = categories
              .where((category) => category.id == _categoryId)
              .firstOrNull;
          final isHealth = selectedCategory?.isHealth ?? false;
          final medicines = vm.medicines.value;
          if (isHealth &&
              _medicineId != null &&
              !medicines.any((medicine) => medicine.id == _medicineId)) {
            _medicineId = null;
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
                title: l10n.procedureFormMainSection,
                children: [
                  if (categories.isEmpty) ...[
                    AppWarningBanner(
                      message: l10n.proceduresNeedCategory,
                      icon: shadcn.LucideIcons.shapes,
                    ),
                    AppButton(
                      label: l10n.procedureAddCategory,
                      variant: AppButtonVariant.tonal,
                      icon: shadcn.LucideIcons.plus,
                      onPressed: () =>
                          context.push(AppRoutes.procedureCategoryNew),
                    ),
                  ] else
                    AppSelect<int>(
                      label: l10n.procedureCategoryLabel,
                      value: _categoryId,
                      enabled:
                          !(!vm.isEditing &&
                              _viewModel.initialCategoryKey == 'health'),
                      errorText: vm.categoryInvalid.value
                          ? l10n.procedureCategoryRequired
                          : null,
                      items: [
                        for (final category in categories)
                          AppSelectItem<int>(
                            value: category.id,
                            label: category.name,
                            icon: ProcedureCategoryIcons.iconFor(
                              category.iconKey,
                            ),
                          ),
                      ],
                      onChanged: (value) => setState(() => _categoryId = value),
                    ),
                  if (!vm.isEditing &&
                      _viewModel.initialCategoryKey == 'health')
                    Padding(
                      padding: const EdgeInsets.only(top: AppSpacing.xs),
                      child: AppInlineMessage(
                        message: l10n.procedureCategoryLockedHint,
                        tone: AppStatusTone.neutral,
                      ),
                    ),
                  if (isHealth) ...[
                    AppSelect<HealthProcedureKind?>(
                      label: l10n.procedureHealthKindLabel,
                      value: _healthKind,
                      hint: l10n.procedureHealthKindNone,
                      items: [
                        AppSelectItem<HealthProcedureKind?>(
                          value: null,
                          label: l10n.procedureHealthKindNone,
                        ),
                        for (final kind in HealthProcedureKind.values)
                          AppSelectItem<HealthProcedureKind?>(
                            value: kind,
                            label: healthProcedureKindLabel(l10n, kind),
                          ),
                      ],
                      onChanged: (value) => setState(() => _healthKind = value),
                    ),
                    AppSelect<int?>(
                      label: l10n.procedureMedicineLabel,
                      value: _medicineId,
                      hint: l10n.procedureMedicineNone,
                      errorText: vm.medicineInvalid.value
                          ? l10n.procedureMedicineInvalid
                          : null,
                      items: [
                        AppSelectItem<int?>(
                          value: null,
                          label: l10n.procedureMedicineNone,
                        ),
                        for (final medicine in medicines)
                          AppSelectItem<int?>(
                            value: medicine.id,
                            label: medicine.name,
                            subtitle: medicine.description.trim().isEmpty
                                ? null
                                : medicine.description.trim(),
                            icon: shadcn.LucideIcons.pill,
                          ),
                        AppSelectItem<int?>(
                          value: _addMedicineId,
                          label: l10n.procedureMedicineAdd,
                          icon: shadcn.LucideIcons.plus,
                        ),
                      ],
                      onChanged: (value) {
                        if (value == _addMedicineId) {
                          unawaited(_openMedicines());
                          return;
                        }
                        setState(() => _medicineId = value);
                      },
                    ),
                    if (!vm.isEditing)
                      AppSwitch(
                        label: l10n.procedureCompletedOnCreateLabel,
                        value: _completedOnCreate,
                        onChanged: (value) =>
                            setState(() => _completedOnCreate = value),
                      ),
                  ],
                  AppTextField(
                    label: l10n.procedureTitleLabel,
                    controller: _title,
                    hint: l10n.procedureTitleHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.diaryNotesLabel,
                    controller: _notes,
                    hint: l10n.diaryNotesHint,
                    maxLines: 2,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppFormSection(
                title: l10n.procedureScheduleSection,
                children: [
                  AppSelect<ProcedureScheduleType>(
                    label: l10n.procedureScheduleTypeLabel,
                    value: _scheduleType,
                    items: [
                      for (final type in ProcedureScheduleType.values)
                        AppSelectItem<ProcedureScheduleType>(
                          value: type,
                          label: _scheduleTypeLabel(l10n, type),
                        ),
                    ],
                    onChanged: (value) => setState(() {
                      _scheduleType = value;
                      if (value == ProcedureScheduleType.once) {
                        _times = _times.isEmpty
                            ? const [ClockTime(9, 0)]
                            : [_times.first];
                        _hasEndDate = false;
                      }
                    }),
                  ),
                  if (_scheduleType == ProcedureScheduleType.weekly) ...[
                    AppText(
                      l10n.reminderDaysLabel,
                      style: theme.textTheme.bodyMedium,
                    ),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (var day = 1; day <= 7; day++)
                          AppFilterChip(
                            label: weekdayShortLabel(l10n, day),
                            selected: _weekdaysMask & (1 << (day - 1)) != 0,
                            onSelected: (selected) => setState(() {
                              if (selected) {
                                _weekdaysMask |= 1 << (day - 1);
                              } else {
                                _weekdaysMask &= ~(1 << (day - 1));
                              }
                            }),
                          ),
                      ],
                    ),
                    if (vm.weekdaysInvalid.value)
                      AppInlineMessage(
                        message: l10n.reminderDaysRequired,
                        tone: AppStatusTone.error,
                      ),
                  ],
                  if (_scheduleType == ProcedureScheduleType.interval) ...[
                    AppTextField(
                      label: l10n.procedureIntervalValueLabel,
                      controller: _intervalValue,
                      hint: l10n.procedureIntervalHint,
                      keyboardType: TextInputType.number,
                      errorText: vm.intervalInvalid.value
                          ? l10n.procedureIntervalInvalid
                          : null,
                    ),
                    AppSelect<ProcedureIntervalUnit>(
                      label: l10n.procedureIntervalUnitLabel,
                      value: _intervalUnit,
                      items: [
                        for (final unit in ProcedureIntervalUnit.values)
                          AppSelectItem<ProcedureIntervalUnit>(
                            value: unit,
                            label: _intervalUnitLabel(l10n, unit),
                          ),
                      ],
                      onChanged: (value) =>
                          setState(() => _intervalUnit = value),
                    ),
                    AppSelect<ProcedureIntervalAnchor>(
                      label: l10n.procedureIntervalAnchorLabel,
                      value: _intervalAnchor,
                      items: [
                        for (final anchor in ProcedureIntervalAnchor.values)
                          AppSelectItem<ProcedureIntervalAnchor>(
                            value: anchor,
                            label: _intervalAnchorLabel(l10n, anchor),
                          ),
                      ],
                      onChanged: (value) =>
                          setState(() => _intervalAnchor = value),
                    ),
                  ],
                  AppText(
                    l10n.procedureTimesLabel,
                    style: theme.textTheme.bodyMedium,
                  ),
                  for (var i = 0; i < _times.length; i++)
                    AppTimePickerField(
                      label: l10n.procedureTimeSlotLabel(i + 1),
                      value: shadcn.TimeOfDay(
                        hour: _times[i].hour,
                        minute: _times[i].minute,
                      ),
                      placeholder: l10n.timePickerPlaceholder,
                      onChanged: (value) => _updateTime(i, value),
                      trailing: _scheduleType == ProcedureScheduleType.once
                          ? null
                          : AppIconButton(
                              icon: shadcn.LucideIcons.trash2,
                              tooltip: l10n.procedureTimesRemoveTooltip,
                              onPressed: () => _removeTime(i),
                            ),
                    ),
                  if (vm.timesInvalid.value)
                    AppInlineMessage(
                      message: _times.length > Procedure.maxTimesPerDay
                          ? l10n.procedureTimesMax
                          : l10n.procedureTimesRequired,
                      tone: AppStatusTone.error,
                    ),
                  if (_scheduleType != ProcedureScheduleType.once)
                    AppButton(
                      label: l10n.procedureTimesAdd,
                      variant: AppButtonVariant.tonal,
                      icon: shadcn.LucideIcons.plus,
                      onPressed: _times.length >= Procedure.maxTimesPerDay
                          ? null
                          : _addTime,
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppFormSection(
                title: _scheduleType == ProcedureScheduleType.once
                    ? l10n.procedureOnceDateLabel
                    : l10n.procedureStartDateLabel,
                children: [
                  AppDatePickerField(
                    label: _scheduleType == ProcedureScheduleType.once
                        ? l10n.procedureOnceDateLabel
                        : l10n.procedureStartDateLabel,
                    valueText: formatter.format(
                      LocalDate.fromDateTime(_startDate),
                    ),
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now().add(const Duration(days: 3650)),
                    onChanged: (value) => setState(() {
                      _startDate = value;
                      if (_scheduleType == ProcedureScheduleType.once &&
                          isHealth &&
                          !vm.isEditing) {
                        final now = DateTime.now();
                        final today = DateTime(now.year, now.month, now.day);
                        _completedOnCreate = value.isBefore(today);
                      }
                    }),
                  ),
                  if (_scheduleType != ProcedureScheduleType.once) ...[
                    AppSwitch(
                      value: _hasEndDate,
                      label: l10n.procedureEndDateEnabled,
                      onChanged: (value) => setState(() {
                        _hasEndDate = value;
                        _endDate ??= _startDate.add(const Duration(days: 30));
                      }),
                    ),
                    if (_hasEndDate)
                      AppDatePickerField(
                        label: l10n.procedureEndDateLabel,
                        valueText: _endDate == null
                            ? l10n.petBirthDateNotSet
                            : formatter.format(
                                LocalDate.fromDateTime(_endDate!),
                              ),
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now().add(
                          const Duration(days: 3650),
                        ),
                        errorText: vm.endBeforeStart.value
                            ? l10n.procedureEndBeforeStart
                            : null,
                        onChanged: (value) => setState(() => _endDate = value),
                      ),
                    AppSwitch(
                      value: _active,
                      label: l10n.procedureActiveLabel,
                      onChanged: (value) => setState(() => _active = value),
                    ),
                    AppSwitch(
                      value: _requiresData,
                      label: l10n.procedureRequiresDataLabel,
                      onChanged: (value) =>
                          setState(() => _requiresData = value),
                    ),
                    AppCheckbox(
                      value: _showOnHome,
                      label: l10n.procedureShowOnHomeLabel,
                      onChanged: (value) =>
                          setState(() => _showOnHome = value ?? false),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppButton(
                label: l10n.save,
                icon: shadcn.LucideIcons.save,
                pending: vm.saving.value,
                onPressed: categories.isEmpty ? null : () => unawaited(_save()),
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

  static String _scheduleTypeLabel(
    AppLocalizations l10n,
    ProcedureScheduleType type,
  ) => switch (type) {
    ProcedureScheduleType.daily => l10n.procedureScheduleDaily,
    ProcedureScheduleType.weekly => l10n.procedureScheduleWeekly,
    ProcedureScheduleType.interval => l10n.procedureScheduleInterval,
    ProcedureScheduleType.once => l10n.procedureScheduleOnce,
  };

  static String _intervalUnitLabel(
    AppLocalizations l10n,
    ProcedureIntervalUnit unit,
  ) => switch (unit) {
    ProcedureIntervalUnit.days => l10n.procedureIntervalUnitDays,
    ProcedureIntervalUnit.weeks => l10n.procedureIntervalUnitWeeks,
    ProcedureIntervalUnit.months => l10n.procedureIntervalUnitMonths,
  };

  static String _intervalAnchorLabel(
    AppLocalizations l10n,
    ProcedureIntervalAnchor anchor,
  ) => switch (anchor) {
    ProcedureIntervalAnchor.fixed => l10n.procedureIntervalAnchorFixed,
    ProcedureIntervalAnchor.completion =>
      l10n.procedureIntervalAnchorCompletion,
  };
}
