import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;

/// «Ещё»: настройки и информация о приложении.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.moreTitle,
      body: AppListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.xl),
        children: [
          AppSection(
            header: l10n.moreCareSection,
            child: AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppListTile(
                    title: l10n.healthPageTitle,
                    leading: const AppIcon(shadcn.LucideIcons.stethoscope),
                    onTap: () => context.push(AppRoutes.health),
                  ),
                  const AppDivider(
                    indent: AppSpacing.md,
                    endIndent: AppSpacing.md,
                  ),
                  AppListTile(
                    title: l10n.procedureCategoriesTitle,
                    leading: const AppIcon(shadcn.LucideIcons.shapes),
                    onTap: () => context.push(AppRoutes.procedureCategories),
                  ),
                  const AppDivider(
                    indent: AppSpacing.md,
                    endIndent: AppSpacing.md,
                  ),
                  AppListTile(
                    title: l10n.petPassportTitle,
                    subtitle: l10n.homePassportSubtitle,
                    leading: const AppIcon(shadcn.LucideIcons.clipboardList),
                    onTap: () => context.push(AppRoutes.pets),
                  ),
                  const AppDivider(
                    indent: AppSpacing.md,
                    endIndent: AppSpacing.md,
                  ),
                  AppListTile(
                    title: l10n.homeFeedingTile,
                    leading: const AppIcon(shadcn.LucideIcons.utensils),
                    onTap: () => context.push(AppRoutes.feeding),
                  ),
                  const AppDivider(
                    indent: AppSpacing.md,
                    endIndent: AppSpacing.md,
                  ),
                  AppListTile(
                    title: l10n.homeDocumentsTile,
                    leading: const AppIcon(shadcn.LucideIcons.folderOpen),
                    onTap: () => context.push(AppRoutes.documents),
                  ),
                ],
              ),
            ),
          ),
          AppSection(
            header: l10n.moreAppSection,
            child: AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppListTile(
                    title: l10n.moreSettings,
                    leading: const AppIcon(shadcn.LucideIcons.settings),
                    onTap: () => context.push(AppRoutes.settings),
                  ),
                  const AppDivider(
                    indent: AppSpacing.md,
                    endIndent: AppSpacing.md,
                  ),
                  AppListTile(
                    title: l10n.moreAbout,
                    leading: const AppIcon(shadcn.LucideIcons.info),
                    onTap: () => context.push(AppRoutes.about),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
