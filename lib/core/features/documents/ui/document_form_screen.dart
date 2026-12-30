import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/domain/local_date.dart';
import 'package:petdiary/core/features/documents/domain/document.dart';
import 'package:petdiary/core/features/documents/ui/document_form_view_model.dart';
import 'package:petdiary/core/presentation/attachment_preview.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Форма документа питомца.
class DocumentFormScreen extends StatefulWidget {
  const DocumentFormScreen({super.key, required this.viewModel});

  final DocumentFormViewModel viewModel;

  @override
  State<DocumentFormScreen> createState() => _DocumentFormScreenState();
}

class _DocumentFormScreenState extends State<DocumentFormScreen> {
  late DocumentFormViewModel _viewModel = widget.viewModel;
  final TextEditingController _title = TextEditingController();
  final TextEditingController _notes = TextEditingController();
  DocumentKind _kind = DocumentKind.passport;
  int? _petId;
  DateTime _documentDate = DateTime.now();
  bool _hasExpires = false;
  DateTime? _expiresOn;
  String? _filePath;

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
      _filePath = existing.filePath;
      _petId = existing.petId;
      _documentDate = DateTime(
        existing.documentDate.year,
        existing.documentDate.month,
        existing.documentDate.day,
      );
      _expiresOn = existing.expiresOn == null
          ? null
          : DateTime(
              existing.expiresOn!.year,
              existing.expiresOn!.month,
              existing.expiresOn!.day,
            );
      _hasExpires = _expiresOn != null;
    }
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(covariant DocumentFormScreen oldWidget) {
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
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final ok = await _viewModel.save(
      petId: _petId,
      title: _title.text,
      kind: _kind,
      documentDate: LocalDate.fromDateTime(_documentDate),
      expiresOn: _hasExpires && _expiresOn != null
          ? LocalDate.fromDateTime(_expiresOn!)
          : null,
      filePath: _filePath,
      notes: _notes.text,
    );
    if (!mounted) return;
    if (!ok) {
      if (_viewModel.saveFailed.value) {
        showAppSnackBar(
          context,
          message: l10n.documentsSaveFailed,
          isError: true,
        );
      }
      return;
    }
    showAppSnackBar(context, message: l10n.documentsSaved);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final title = _title.text.trim().isEmpty
        ? l10n.documentsTitle
        : _title.text.trim();
    final confirmed = await showAppDialog<bool>(
      context: context,
      builder: (context) => AppConfirmDialog(
        title: l10n.documentsDeleteConfirmTitle,
        message: l10n.documentsDeleteConfirmMessage(title),
        confirmLabel: l10n.documentsDeleteConfirm,
        cancelLabel: l10n.commonCancel,
        destructive: true,
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
    if (confirmed != true) return;
    await _viewModel.delete();
    if (!mounted) return;
    showAppSnackBar(context, message: l10n.documentsDeleted);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final formatter = const DateFormatter();
    return AppScaffold(
      title: _viewModel.isEditing
          ? l10n.documentsFormEditTitle
          : l10n.documentsFormNewTitle,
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
                title: l10n.documentsTitle,
                children: [
                  if (pets.isEmpty)
                    AppWarningBanner(
                      message: l10n.documentsPetMissing,
                      icon: shadcn.LucideIcons.pawPrint,
                    )
                  else
                    AppSelect<int>(
                      label: l10n.documentsPetLabel,
                      value: _petId,
                      errorText: vm.petInvalid.value
                          ? l10n.documentsPetMissing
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
                  AppSelect<DocumentKind>(
                    label: l10n.documentsKindLabel,
                    value: _kind,
                    items: [
                      for (final kind in DocumentKind.values)
                        AppSelectItem<DocumentKind>(
                          value: kind,
                          label: _kindLabel(l10n, kind),
                        ),
                    ],
                    onChanged: (value) => setState(() => _kind = value),
                  ),
                  AppTextField(
                    label: l10n.documentsTitleLabel,
                    controller: _title,
                    hint: l10n.documentsTitleHint,
                    errorText: vm.titleInvalid.value
                        ? l10n.documentsTitleRequired
                        : null,
                    textInputAction: TextInputAction.next,
                  ),
                  AppDatePickerField(
                    label: l10n.documentsDateLabel,
                    valueText: formatter.format(
                      LocalDate.fromDateTime(_documentDate),
                    ),
                    firstDate: DateTime(1990),
                    lastDate: DateTime.now().add(const Duration(days: 3650)),
                    onChanged: (value) => setState(() => _documentDate = value),
                  ),
                  AppSwitch(
                    value: _hasExpires,
                    label: l10n.documentsExpiresEnabled,
                    onChanged: (value) => setState(() {
                      _hasExpires = value;
                      _expiresOn ??= _documentDate.add(
                        const Duration(days: 365),
                      );
                    }),
                  ),
                  if (_hasExpires)
                    AppDatePickerField(
                      label: l10n.documentsExpiresLabel,
                      valueText: _expiresOn == null
                          ? l10n.petBirthDateNotSet
                          : formatter.format(
                              LocalDate.fromDateTime(_expiresOn!),
                            ),
                      firstDate: DateTime(1990),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                      errorText: vm.expiresInvalid.value
                          ? l10n.documentsExpiresInvalid
                          : null,
                      onChanged: (value) => setState(() => _expiresOn = value),
                    ),
                  AppTextField(
                    label: l10n.documentsNotesLabel,
                    controller: _notes,
                    hint: l10n.documentsNotesHint,
                    maxLines: 2,
                  ),
                  AttachmentField(
                    label: l10n.documentsFileLabel,
                    path: _filePath,
                    gateway: vm.attachments,
                    emptyLabel: l10n.attachmentEmpty,
                    pickLabel: l10n.attachmentPick,
                    replaceLabel: l10n.attachmentReplace,
                    removeLabel: l10n.attachmentRemove,
                    onChanged: (path) => setState(() => _filePath = path),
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

  static String _kindLabel(AppLocalizations l10n, DocumentKind kind) =>
      switch (kind) {
        DocumentKind.passport => l10n.documentsKindPassport,
        DocumentKind.tests => l10n.documentsKindTests,
        DocumentKind.receipt => l10n.documentsKindReceipt,
        DocumentKind.other => l10n.documentsKindOther,
      };
}
