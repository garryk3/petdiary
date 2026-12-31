import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/app_restart.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/backup/logic/backup_view_model.dart';
import 'package:petdiary/core/features/settings/domain/display_settings_repository.dart';
import 'package:petdiary/core/features/settings/logic/update_check_view_model.dart';
import 'package:petdiary/core/features/settings/ui/notification_settings_view_model.dart';
import 'package:petdiary/core/features/settings/ui/settings_view_model.dart';
import 'package:petdiary/core/features/settings/ui/widgets/backup_section.dart';
import 'package:petdiary/core/features/settings/ui/widgets/notification_settings_section.dart';
import 'package:petdiary/core/features/settings/ui/widgets/update_section.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Настройки: тема, уведомления, резервная копия и обновления.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.viewModel,
    required this.backupViewModel,
    required this.updateViewModel,
    required this.notificationViewModel,
  });

  final SettingsViewModel viewModel;
  final BackupViewModel backupViewModel;
  final UpdateCheckViewModel updateViewModel;
  final NotificationSettingsViewModel notificationViewModel;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with WidgetsBindingObserver {
  late SettingsViewModel _viewModel = widget.viewModel;
  late NotificationSettingsViewModel _notificationViewModel =
      widget.notificationViewModel;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _viewModel.init();
    widget.updateViewModel.init();
    unawaited(_notificationViewModel.load());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_notificationViewModel.load(silent: true));
    }
  }

  @override
  void didUpdateWidget(covariant SettingsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel..init();
    }
    if (!identical(oldWidget.updateViewModel, widget.updateViewModel)) {
      oldWidget.updateViewModel.dispose();
      widget.updateViewModel.init();
    }
    if (!identical(
      oldWidget.notificationViewModel,
      widget.notificationViewModel,
    )) {
      oldWidget.notificationViewModel.dispose();
      _notificationViewModel = widget.notificationViewModel;
      unawaited(_notificationViewModel.load());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _viewModel.dispose();
    widget.updateViewModel.dispose();
    _notificationViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.settingsTitle,
      body: SignalBuilder(
        builder: (context) => AppListView(
          padding: const EdgeInsets.only(bottom: AppSpacing.xl),
          children: [
            AppSection(
              header: l10n.settingsPetsSection,
              child: AppListCard(
                children: [
                  AppListTile(
                    title: l10n.petsTitle,
                    subtitle: l10n.settingsPetsSubtitle,
                    leading: const AppIcon(shadcn.LucideIcons.pawPrint),
                    onTap: () => context.push(AppRoutes.pets),
                  ),
                ],
              ),
            ),
            AppSection(
              header: l10n.settingsHealthSection,
              child: AppListCard(
                children: [
                  AppListTile(
                    title: l10n.medicinesTitle,
                    subtitle: l10n.medicinesSettingsSubtitle,
                    leading: const AppIcon(shadcn.LucideIcons.pill),
                    trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
                    onTap: () => context.push(AppRoutes.medicines),
                  ),
                ],
              ),
            ),
            AppSection(
              header: l10n.settingsDisplaySection,
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppSelect<AppThemePreference>(
                      label: l10n.settingsThemeLabel,
                      value: _viewModel.themePreference.value,
                      items: [
                        AppSelectItem<AppThemePreference>(
                          value: AppThemePreference.system,
                          label: l10n.settingsThemeSystem,
                        ),
                        AppSelectItem<AppThemePreference>(
                          value: AppThemePreference.light,
                          label: l10n.settingsThemeLight,
                        ),
                        AppSelectItem<AppThemePreference>(
                          value: AppThemePreference.dark,
                          label: l10n.settingsThemeDark,
                        ),
                      ],
                      onChanged: (value) =>
                          unawaited(_viewModel.setThemePreference(value)),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    AppSwitch(
                      label: l10n.settingsSkipSplashLabel,
                      value: _viewModel.skipSplashVideo.value,
                      onChanged: (value) =>
                          unawaited(_viewModel.setSkipSplashVideo(value)),
                    ),
                  ],
                ),
              ),
            ),
            NotificationSettingsSection(
              viewModel: _notificationViewModel,
              settingsViewModel: _viewModel,
            ),
            BackupSection(
              viewModel: widget.backupViewModel,
              onRestart: restartApp,
            ),
            UpdateSection(viewModel: widget.updateViewModel),
          ],
        ),
      ),
    );
  }
}
