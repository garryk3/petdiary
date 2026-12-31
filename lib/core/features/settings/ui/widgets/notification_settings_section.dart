import 'dart:async';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/features/settings/ui/notification_settings_view_model.dart';
import 'package:petdiary/core/features/settings/ui/settings_view_model.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Секция «Уведомления» в настройках: разрешения, точные будильники,
/// оптимизация батареи (адаптировано из FitnessAppAI).
class NotificationSettingsSection extends StatelessWidget {
  const NotificationSettingsSection({
    super.key,
    required this.viewModel,
    required this.settingsViewModel,
  });

  final NotificationSettingsViewModel viewModel;
  final SettingsViewModel settingsViewModel;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) {
        final l10n = AppLocalizations.of(context);
        final theme = AppTheme.of(context);
        final status = viewModel.status.value;
        final error = viewModel.error.value;
        final battery = viewModel.batteryOptimizationExempt.value;
        final busy = viewModel.isLoading.value;
        final notificationsEnabled = status?.notificationsEnabled ?? false;
        final exactEnabled = status?.exactAlarmsEnabled ?? false;
        return AppSection(
          header: l10n.settingsNotificationsSection,
          child: AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppText(
                  l10n.settingsNotificationsHint,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.sm),
                AppSwitch(
                  label: l10n.settingsSilentRemindersLabel,
                  value: settingsViewModel.silentReminders.value,
                  onChanged: (value) =>
                      unawaited(settingsViewModel.setSilentReminders(value)),
                ),
                const SizedBox(height: AppSpacing.xxs),
                AppText(
                  l10n.settingsSilentRemindersHint,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.md),
                AppDivider(),
                const SizedBox(height: AppSpacing.sm),
                _statusRow(
                  context,
                  icon: notificationsEnabled
                      ? shadcn.LucideIcons.bellRing
                      : shadcn.LucideIcons.bellOff,
                  text: status == null
                      ? l10n.settingsNotificationsUnknown
                      : notificationsEnabled
                      ? l10n.settingsNotificationsEnabled
                      : l10n.settingsNotificationsDisabled,
                  ok: notificationsEnabled,
                ),
                const SizedBox(height: AppSpacing.xs),
                if (!notificationsEnabled)
                  AppButton(
                    label: l10n.settingsNotificationsRequest,
                    variant: AppButtonVariant.tonal,
                    pending: busy,
                    onPressed: busy
                        ? null
                        : () => unawaited(viewModel.requestNotifications()),
                  ),
                const SizedBox(height: AppSpacing.sm),
                _statusRow(
                  context,
                  icon: exactEnabled
                      ? shadcn.LucideIcons.alarmClockCheck
                      : shadcn.LucideIcons.alarmClockOff,
                  text: exactEnabled
                      ? l10n.settingsNotificationsExactEnabled
                      : l10n.settingsNotificationsExactDisabled,
                  ok: exactEnabled,
                ),
                const SizedBox(height: AppSpacing.xs),
                AppText(
                  l10n.settingsNotificationsExactHint,
                  style: theme.textTheme.bodySmall,
                ),
                if (!exactEnabled) ...[
                  const SizedBox(height: AppSpacing.xs),
                  AppButton(
                    label: l10n.settingsNotificationsExactRequest,
                    variant: AppButtonVariant.tonal,
                    pending: busy,
                    onPressed: busy
                        ? null
                        : () => unawaited(viewModel.requestExactAlarms()),
                  ),
                ],
                if (battery != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  AppDivider(),
                  const SizedBox(height: AppSpacing.sm),
                  _statusRow(
                    context,
                    icon: battery
                        ? shadcn.LucideIcons.batteryCharging
                        : shadcn.LucideIcons.batteryWarning,
                    text: battery
                        ? l10n.settingsNotificationsBatteryExempt
                        : l10n.settingsNotificationsBatteryEnabled,
                    ok: battery,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppText(
                    l10n.settingsNotificationsBatteryHint,
                    style: theme.textTheme.bodySmall,
                  ),
                  if (!battery) ...[
                    const SizedBox(height: AppSpacing.xs),
                    AppButton(
                      label: l10n.settingsNotificationsBatteryRequest,
                      variant: AppButtonVariant.tonal,
                      pending: busy,
                      onPressed: busy
                          ? null
                          : () => unawaited(
                              viewModel.requestBatteryOptimization(),
                            ),
                    ),
                  ],
                ],
                if (error != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Semantics(
                    liveRegion: true,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppIcon(
                          shadcn.LucideIcons.circleAlert,
                          size: 18,
                          color: theme.colorScheme.error,
                        ),
                        const SizedBox(width: AppSpacing.xxs),
                        Expanded(
                          child: AppText(
                            _errorText(l10n, error),
                            style: theme.textTheme.bodySmall.copyWith(
                              color: theme.colorScheme.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _statusRow(
    BuildContext context, {
    required IconData icon,
    required String text,
    required bool ok,
  }) {
    final theme = AppTheme.of(context);
    return Row(
      children: [
        AppIcon(
          icon,
          size: 20,
          color: ok
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: AppSpacing.xs),
        Expanded(child: AppText(text, style: theme.textTheme.bodyLarge)),
      ],
    );
  }

  static String _errorText(AppLocalizations l10n, NotificationErrorKind kind) =>
      switch (kind) {
        NotificationErrorKind.checkFailed =>
          l10n.settingsNotificationsErrorCheck,
        NotificationErrorKind.requestFailed =>
          l10n.settingsNotificationsErrorRequest,
        NotificationErrorKind.batteryRequestFailed =>
          l10n.settingsNotificationsErrorBatteryRequest,
      };
}
