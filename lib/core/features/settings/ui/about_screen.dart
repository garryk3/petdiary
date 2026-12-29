import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/l10n/app_localizations.dart';

/// О приложении: назначение, возможности и ограничения.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.aboutTitle,
      body: AppListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.xl),
        children: [
          AppSection(
            header: l10n.appTitle,
            child: AppCard(child: AppText(l10n.aboutDescription)),
          ),
          const SizedBox(height: AppSpacing.md),
          AppSection(
            header: l10n.aboutFeaturesTitle,
            child: AppCard(child: AppText(l10n.aboutFeatures)),
          ),
          const SizedBox(height: AppSpacing.md),
          AppSection(
            header: l10n.aboutDisclaimerTitle,
            child: AppCard(child: AppText(l10n.aboutDisclaimer)),
          ),
        ],
      ),
    );
  }
}
