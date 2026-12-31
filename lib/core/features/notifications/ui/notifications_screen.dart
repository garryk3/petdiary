import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/features/notifications/domain/notification.dart';
import 'package:petdiary/core/features/notifications/ui/notifications_view_model.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Экран ленты уведомлений: непрочитанные отмечаются при просмотре, после
/// ухода лента мягко очищается.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key, required this.viewModel});

  final NotificationsViewModel viewModel;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late NotificationsViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant NotificationsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel..init();
    }
  }

  @override
  void dispose() {
    unawaited(_viewModel.clearAll());
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.notificationsTitle,
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppSkeleton(width: double.infinity, height: 56),
                  SizedBox(height: AppSpacing.sm),
                  AppSkeleton(width: double.infinity, height: 56),
                  SizedBox(height: AppSpacing.sm),
                  AppSkeleton(width: double.infinity, height: 56),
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
          final items = vm.items.value;
          if (items.isEmpty) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.bellOff,
              title: l10n.notificationsEmptyTitle,
              message: l10n.notificationsEmptyMessage,
            );
          }
          final hasUnread = items.any((item) => item.isUnread);
          return Column(
            children: [
              if (hasUnread)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: AppButton(
                      label: l10n.notificationsMarkAllRead,
                      variant: AppButtonVariant.text,
                      onPressed: () => unawaited(vm.markAllRead()),
                    ),
                  ),
                ),
              Expanded(
                child: AppListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _tile(context, l10n, vm, items[index]),
                      if (index < items.length - 1)
                        const AppDivider(
                          indent: AppSpacing.md,
                          endIndent: AppSpacing.md,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    AppLocalizations l10n,
    NotificationsViewModel vm,
    AppNotification notification,
  ) {
    final theme = AppTheme.of(context);
    final scheme = theme.colorScheme;
    final unread = notification.isUnread;
    final date = const DateFormatter().format(notification.occurredOn);
    final title = _title(l10n, notification);
    final icon = switch (notification.type) {
      AppNotificationType.petAdded => shadcn.LucideIcons.pawPrint,
      AppNotificationType.entryAdded => shadcn.LucideIcons.notebookPen,
      AppNotificationType.reminderCreated => shadcn.LucideIcons.alarmClock,
      AppNotificationType.procedureCreated => shadcn.LucideIcons.listChecks,
      AppNotificationType.healthAdded => shadcn.LucideIcons.syringe,
      AppNotificationType.backupSaved ||
      AppNotificationType.backupImported => shadcn.LucideIcons.archive,
      AppNotificationType.updateAvailable => shadcn.LucideIcons.sparkles,
    };
    return AppListTile(
      title: title,
      subtitle: date,
      leading: AppIcon(
        icon,
        color: unread ? scheme.primary : scheme.onSurfaceVariant,
      ),
      selected: unread,
      onTap: () => unawaited(vm.markRead(notification.id)),
    );
  }

  static String _title(
    AppLocalizations l10n,
    AppNotification notification,
  ) => switch (notification.type) {
    AppNotificationType.petAdded => l10n.notificationsPetAdded(
      notification.stringPayload('name') ?? '',
    ),
    AppNotificationType.entryAdded => l10n.notificationsEntryAdded(
      notification.stringPayload('title') ?? '',
    ),
    AppNotificationType.reminderCreated => l10n.notificationsReminderCreated(
      notification.stringPayload('title') ?? '',
    ),
    AppNotificationType.procedureCreated => l10n.notificationsProcedureCreated(
      notification.stringPayload('title') ?? '',
    ),
    AppNotificationType.healthAdded => l10n.notificationsHealthAdded(
      notification.stringPayload('title') ?? '',
    ),
    AppNotificationType.backupSaved => l10n.notificationsBackupSaved,
    AppNotificationType.backupImported => l10n.notificationsBackupImported,
    AppNotificationType.updateAvailable => l10n.notificationsUpdateAvailable(
      notification.stringPayload('tag') ?? '',
    ),
  };
}
