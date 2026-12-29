import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/documents/domain/document.dart';
import 'package:petdiary/core/features/documents/ui/documents_view_model.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:petdiary/core/presentation/attachment_preview.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Документы питомца: ветпаспорт, анализы, чеки и заметки к файлам.
class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({
    super.key,
    required this.viewModel,
    required this.attachments,
  });

  final DocumentsViewModel viewModel;
  final AttachmentGateway attachments;

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  late DocumentsViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant DocumentsScreen oldWidget) {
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
      title: l10n.documentsTitle,
      floatingActionButton: AppFloatingActionButton(
        icon: shadcn.LucideIcons.plus,
        tooltip: l10n.documentsAdd,
        onPressed: () => context.push(AppRoutes.documentNew),
      ),
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppSkeleton(width: double.infinity, height: 84),
                  SizedBox(height: AppSpacing.xs),
                  AppSkeleton(width: double.infinity, height: 84),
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
          final documents = vm.documents.value;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.sm,
                  AppSpacing.md,
                  0,
                ),
                child: AppWarningBanner(
                  message: l10n.documentsDisclaimer,
                  icon: shadcn.LucideIcons.info,
                ),
              ),
              Expanded(
                child: documents.isEmpty
                    ? AppEmptyState(
                        icon: shadcn.LucideIcons.folderOpen,
                        title: l10n.documentsEmptyTitle,
                        message: l10n.documentsEmptyMessage,
                        actionLabel: l10n.documentsAdd,
                        onAction: () => context.push(AppRoutes.documentNew),
                      )
                    : AppListView(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.md,
                          AppSpacing.sm,
                          AppSpacing.md,
                          AppSpacing.xl,
                        ),
                        children: [
                          for (final doc in documents) ...[
                            _documentCard(context, l10n, vm, doc),
                            const SizedBox(height: AppSpacing.sm),
                          ],
                        ],
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _documentCard(
    BuildContext context,
    AppLocalizations l10n,
    DocumentsViewModel vm,
    Document doc,
  ) {
    final date = const DateFormatter();
    final pet = vm.pets.value[doc.petId];
    final meta = <String>[
      if (pet != null) '${pet.emoji} ${pet.name}',
      _kindLabel(l10n, doc.kind),
      date.format(doc.documentDate),
      if (doc.expiresOn != null)
        l10n.documentsExpiresValue(date.format(doc.expiresOn!)),
    ];
    return AppCard(
      padding: EdgeInsets.zero,
      child: AppListTile(
        title: doc.title,
        subtitle: [
          meta.join(' · '),
          if (doc.notes.trim().isNotEmpty) doc.notes.trim(),
        ].join('\n'),
        leading: AttachmentPreview(
          gateway: widget.attachments,
          path: doc.filePath,
          width: 48,
          height: 48,
          fallback: AppIcon(
            shadcn.LucideIcons.fileText,
            color: AppTheme.of(context).colorScheme.primary,
          ),
        ),
        trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
        onTap: () => context.push(AppRoutes.documentEditPath(doc.id)),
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
