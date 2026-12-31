import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/ui/pet_form_view_model.dart';
import 'package:petdiary/core/presentation/attachment_preview.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Форма создания/редактирования питомца (профиль + ветданные + контакты).
class PetFormScreen extends StatefulWidget {
  const PetFormScreen({super.key, required this.viewModel});

  final PetFormViewModel viewModel;

  @override
  State<PetFormScreen> createState() => _PetFormScreenState();
}

class _PetFormScreenState extends State<PetFormScreen> {
  late PetFormViewModel _viewModel = widget.viewModel;
  final TextEditingController _name = TextEditingController();
  final TextEditingController _breed = TextEditingController();
  final TextEditingController _weight = TextEditingController();
  final TextEditingController _birthWeight = TextEditingController();
  final TextEditingController _targetWeight = TextEditingController();
  final TextEditingController _height = TextEditingController();
  final TextEditingController _chest = TextEditingController();
  final TextEditingController _neck = TextEditingController();
  final TextEditingController _backLength = TextEditingController();
  final TextEditingController _notes = TextEditingController();
  final TextEditingController _emoji = TextEditingController(text: '🐶');
  final TextEditingController _chip = TextEditingController();
  final TextEditingController _passport = TextEditingController();
  final TextEditingController _color = TextEditingController();
  final TextEditingController _allergies = TextEditingController();
  final TextEditingController _chronic = TextEditingController();
  final TextEditingController _feedingNotes = TextEditingController();
  final TextEditingController _ownerContact = TextEditingController();
  final TextEditingController _vetContact = TextEditingController();
  DateTime? _birthDate;
  PetSex _sex = PetSex.unknown;
  bool _sterilized = false;
  String? _photoPath;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    await _viewModel.init();
    if (!mounted) return;
    final pet = _viewModel.existing.value;
    if (pet == null) return;
    _name.text = pet.name;
    _breed.text = pet.breed;
    _weight.text = pet.weightGrams == null ? '' : _formatKg(pet.weightGrams!);
    _birthWeight.text = pet.birthWeightGrams == null
        ? ''
        : _formatKg(pet.birthWeightGrams!);
    _targetWeight.text = pet.targetWeightGrams == null
        ? ''
        : _formatKg(pet.targetWeightGrams!);
    _height.text = pet.heightCm?.toString() ?? '';
    _chest.text = pet.chestCm?.toString() ?? '';
    _neck.text = pet.neckCm?.toString() ?? '';
    _backLength.text = pet.backLengthCm?.toString() ?? '';
    _notes.text = pet.notes;
    _emoji.text = pet.emoji;
    _chip.text = pet.chipNumber;
    _passport.text = pet.vetPassportNumber;
    _color.text = pet.color;
    _allergies.text = pet.allergies;
    _chronic.text = pet.chronicDiseases;
    _feedingNotes.text = pet.feedingNotes;
    _ownerContact.text = pet.ownerContact;
    _vetContact.text = pet.vetContact;
    _sex = pet.sex;
    _sterilized = pet.sterilized;
    _photoPath = pet.photoPath;
    _birthDate = pet.birthDate == null
        ? null
        : DateTime(
            pet.birthDate!.year,
            pet.birthDate!.month,
            pet.birthDate!.day,
          );
    setState(() {});
  }

  static String _formatKg(int grams) {
    final value = grams / 1000;
    return value == value.roundToDouble()
        ? value.toStringAsFixed(0)
        : value.toStringAsFixed(1);
  }

  @override
  void didUpdateWidget(covariant PetFormScreen oldWidget) {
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
    _breed.dispose();
    _weight.dispose();
    _birthWeight.dispose();
    _targetWeight.dispose();
    _height.dispose();
    _chest.dispose();
    _neck.dispose();
    _backLength.dispose();
    _notes.dispose();
    _emoji.dispose();
    _chip.dispose();
    _passport.dispose();
    _color.dispose();
    _allergies.dispose();
    _chronic.dispose();
    _feedingNotes.dispose();
    _ownerContact.dispose();
    _vetContact.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final ok = await _viewModel.save(
      name: _name.text,
      breed: _breed.text,
      birthDate: _birthDate == null
          ? null
          : LocalDate.fromDateTime(_birthDate!),
      weightRaw: _weight.text,
      notes: _notes.text,
      emoji: _emoji.text,
      sex: _sex,
      chipNumber: _chip.text,
      vetPassportNumber: _passport.text,
      color: _color.text,
      sterilized: _sterilized,
      allergies: _allergies.text,
      chronicDiseases: _chronic.text,
      feedingNotes: _feedingNotes.text,
      ownerContact: _ownerContact.text,
      vetContact: _vetContact.text,
      birthWeightRaw: _birthWeight.text,
      targetWeightRaw: _targetWeight.text,
      heightRaw: _height.text,
      chestRaw: _chest.text,
      neckRaw: _neck.text,
      backLengthRaw: _backLength.text,
      photoPath: _photoPath,
    );
    if (!mounted) return;
    if (!ok) {
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(context, message: l10n.petSaveFailed, isError: true);
      }
      return;
    }
    showAppSnackBar(context, message: l10n.petSaved);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final name = _name.text.trim();
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (context) => AppConfirmDialog(
        title: l10n.petDeleteConfirmTitle,
        message: l10n.petDeleteConfirmMessage(
          name.isEmpty ? l10n.petsTitle : name,
        ),
        confirmLabel: l10n.petDeleteConfirm,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
    if (confirmed != true) return;
    await _viewModel.delete();
    if (!mounted) return;
    showAppSnackBar(context, message: l10n.petDeleted);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dateFormatter = const DateFormatter();
    return AppScaffold(
      title: _viewModel.isEditing ? l10n.petPassportTitle : l10n.petNewTitle,
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: AppSkeleton(width: double.infinity, height: 120),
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
                title: l10n.petMainSection,
                children: [
                  AttachmentField(
                    label: l10n.petPhotoLabel,
                    path: _photoPath,
                    gateway: vm.attachments,
                    imageOnly: true,
                    emptyLabel: l10n.petPhotoEmpty,
                    pickLabel: l10n.petPickPhoto,
                    replaceLabel: l10n.petReplacePhoto,
                    removeLabel: l10n.petRemovePhoto,
                    onChanged: (path) => setState(() => _photoPath = path),
                  ),
                  AppTextField(
                    label: l10n.petNameLabel,
                    controller: _name,
                    hint: l10n.petNameHint,
                    errorText: vm.nameInvalid.value
                        ? l10n.petNameRequired
                        : null,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.petBreedLabel,
                    controller: _breed,
                    hint: l10n.petBreedHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppSelect<PetSex>(
                    label: l10n.petSexLabel,
                    value: _sex,
                    items: [
                      AppSelectItem<PetSex>(
                        value: PetSex.unknown,
                        label: l10n.petSexUnknown,
                      ),
                      AppSelectItem<PetSex>(
                        value: PetSex.male,
                        label: l10n.petSexMale,
                      ),
                      AppSelectItem<PetSex>(
                        value: PetSex.female,
                        label: l10n.petSexFemale,
                      ),
                    ],
                    onChanged: (value) => setState(() => _sex = value),
                  ),
                  AppDatePickerField(
                    label: l10n.petBirthDateLabel,
                    valueText: _birthDate == null
                        ? l10n.petBirthDateNotSet
                        : dateFormatter.format(
                            LocalDate.fromDateTime(_birthDate!),
                          ),
                    firstDate: DateTime(1990),
                    lastDate: DateTime.now(),
                    onChanged: (value) => setState(() => _birthDate = value),
                  ),
                  AppTextField(
                    label: l10n.petWeightLabel,
                    controller: _weight,
                    hint: l10n.petWeightHint,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    errorText: vm.weightInvalid.value
                        ? l10n.petWeightInvalid
                        : null,
                  ),
                  AppTextField(
                    label: l10n.petBirthWeightLabel,
                    controller: _birthWeight,
                    hint: l10n.petWeightHint,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    errorText: vm.birthWeightInvalid.value
                        ? l10n.petWeightInvalid
                        : null,
                  ),
                  AppTextField(
                    label: l10n.petTargetWeightLabel,
                    controller: _targetWeight,
                    hint: l10n.petWeightHint,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    errorText: vm.targetWeightInvalid.value
                        ? l10n.petWeightInvalid
                        : null,
                  ),
                  AppTextField(
                    label: l10n.petColorLabel,
                    controller: _color,
                    hint: l10n.petColorHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.petEmojiLabel,
                    controller: _emoji,
                    hint: l10n.petEmojiHint,
                    textInputAction: TextInputAction.next,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppFormSection(
                title: l10n.petDimensionsSection,
                children: [
                  AppTextField(
                    label: l10n.petHeightLabel,
                    controller: _height,
                    keyboardType: TextInputType.number,
                    errorText: vm.heightInvalid.value
                        ? l10n.petMeasurementInvalid
                        : null,
                  ),
                  AppTextField(
                    label: l10n.petChestLabel,
                    controller: _chest,
                    keyboardType: TextInputType.number,
                    errorText: vm.chestInvalid.value
                        ? l10n.petMeasurementInvalid
                        : null,
                  ),
                  AppTextField(
                    label: l10n.petNeckLabel,
                    controller: _neck,
                    keyboardType: TextInputType.number,
                    errorText: vm.neckInvalid.value
                        ? l10n.petMeasurementInvalid
                        : null,
                  ),
                  AppTextField(
                    label: l10n.petBackLengthLabel,
                    controller: _backLength,
                    keyboardType: TextInputType.number,
                    errorText: vm.backLengthInvalid.value
                        ? l10n.petMeasurementInvalid
                        : null,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppFormSection(
                title: l10n.petVetSection,
                children: [
                  AppSwitch(
                    value: _sterilized,
                    label: l10n.petSterilizedLabel,
                    onChanged: (value) => setState(() => _sterilized = value),
                  ),
                  AppTextField(
                    label: l10n.petChipLabel,
                    controller: _chip,
                    hint: l10n.petChipHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.petVetPassportLabel,
                    controller: _passport,
                    hint: l10n.petVetPassportHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.petAllergiesLabel,
                    controller: _allergies,
                    hint: l10n.petAllergiesHint,
                    maxLines: 2,
                  ),
                  AppTextField(
                    label: l10n.petChronicLabel,
                    controller: _chronic,
                    hint: l10n.petChronicHint,
                    maxLines: 2,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppFormSection(
                title: l10n.petCareSection,
                children: [
                  AppTextField(
                    label: l10n.petFeedingNotesLabel,
                    controller: _feedingNotes,
                    hint: l10n.petFeedingNotesHint,
                    maxLines: 2,
                  ),
                  AppTextField(
                    label: l10n.petOwnerContactLabel,
                    controller: _ownerContact,
                    hint: l10n.petOwnerContactHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.petVetContactLabel,
                    controller: _vetContact,
                    hint: l10n.petVetContactHint,
                    textInputAction: TextInputAction.next,
                  ),
                  AppTextField(
                    label: l10n.petNotesLabel,
                    controller: _notes,
                    hint: l10n.petNotesHint,
                    maxLines: 3,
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
