import 'package:collection/collection.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/home/ui/home_view_model.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/notifications/ui/notification_bell.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/procedures/ui/missed_procedures_section.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_section.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_view_model.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:petdiary/core/presentation/attachment_preview.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/labels.dart';
import 'package:petdiary/core/presentation/procedure_category_icons.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Главная: приветствие, сводка дня, процедуры, забота, напоминания и записи.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.viewModel,
    required this.attachments,
    required this.todayViewModel,
    this.notificationRepository,
  });

  final HomeViewModel viewModel;
  final AttachmentGateway attachments;
  final ProceduresTodayViewModel todayViewModel;
  final NotificationRepository? notificationRepository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeViewModel _viewModel = widget.viewModel;
  late ProceduresTodayViewModel _todayViewModel = widget.todayViewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
    _todayViewModel.init();
  }

  @override
  void didUpdateWidget(covariant HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.dispose();
      _viewModel = widget.viewModel..init();
    }
    if (!identical(oldWidget.todayViewModel, widget.todayViewModel)) {
      oldWidget.todayViewModel.dispose();
      _todayViewModel = widget.todayViewModel..init();
    }
  }

  @override
  void dispose() {
    _viewModel.dispose();
    _todayViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      appBar: AppTopAppBar(
        title: l10n.navHome,
        actions: [
          if (widget.notificationRepository case final repository?)
            NotificationBell(repository: repository),
        ],
      ),
      floatingActionButton: AppFloatingActionButton(
        icon: shadcn.LucideIcons.plus,
        tooltip: l10n.homeQuickAdd,
        onPressed: () => context.push(AppRoutes.entryNew),
      ),
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppSkeleton(width: double.infinity, height: 96),
                  SizedBox(height: AppSpacing.sm),
                  AppSkeleton(width: double.infinity, height: 120),
                  SizedBox(height: AppSpacing.sm),
                  AppSkeleton(width: double.infinity, height: 64),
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
          final pet = vm.primaryPet;
          if (pet == null && vm.entries.value.isEmpty) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.pawPrint,
              title: l10n.homeEmptyTitle,
              message: l10n.homeEmptyMessage,
              actionLabel: l10n.homeEmptyAction,
              onAction: () => context.push(AppRoutes.petNew),
            );
          }
          return AppListView(
            padding: const EdgeInsets.only(
              top: AppSpacing.sm,
              bottom: AppSpacing.xl,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: _greetingCard(context, l10n, vm, pet),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.homeTodaySummary,
                child: AppCard(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      const columns = 2;
                      final width =
                          (constraints.maxWidth -
                              AppSpacing.sm * (columns - 1)) /
                          columns;
                      return Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: [
                          _metric(
                            context,
                            width: width,
                            icon: shadcn.LucideIcons.bookHeart,
                            label: l10n.homeEntriesToday,
                            value: '${vm.todayEntries.length}',
                          ),
                          _metric(
                            context,
                            width: width,
                            icon: shadcn.LucideIcons.footprints,
                            label: l10n.homeWalksToday,
                            value: '${vm.walksToday}',
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ProceduresTodaySection(viewModel: _todayViewModel),
              const SizedBox(height: AppSpacing.md),
              MissedProceduresSection(viewModel: _todayViewModel),
              const SizedBox(height: AppSpacing.md),
              _upcomingProceduresSection(context, l10n),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.homeCareSection,
                child: AppCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppListTile(
                        title: l10n.petPassportTitle,
                        subtitle: l10n.homePassportSubtitle,
                        leading: const AppIcon(
                          shadcn.LucideIcons.clipboardList,
                        ),
                        trailing: const AppIcon(
                          shadcn.LucideIcons.chevronRight,
                        ),
                        onTap: () => context.push(
                          pet == null
                              ? AppRoutes.petNew
                              : AppRoutes.petEditPath(pet.id),
                        ),
                      ),
                      const AppDivider(
                        indent: AppSpacing.md,
                        endIndent: AppSpacing.md,
                      ),
                      AppListTile(
                        title: l10n.healthPageTitle,
                        leading: const AppIcon(shadcn.LucideIcons.stethoscope),
                        trailing: const AppIcon(
                          shadcn.LucideIcons.chevronRight,
                        ),
                        onTap: () => context.push(AppRoutes.health),
                      ),
                      const AppDivider(
                        indent: AppSpacing.md,
                        endIndent: AppSpacing.md,
                      ),
                      AppListTile(
                        title: l10n.homeFeedingTile,
                        subtitle: _feedingSubtitle(l10n, vm),
                        leading: const AppIcon(shadcn.LucideIcons.utensils),
                        trailing: const AppIcon(
                          shadcn.LucideIcons.chevronRight,
                        ),
                        onTap: () => context.push(AppRoutes.feeding),
                      ),
                      const AppDivider(
                        indent: AppSpacing.md,
                        endIndent: AppSpacing.md,
                      ),
                      AppListTile(
                        title: l10n.homeDocumentsTile,
                        subtitle: l10n.homeDocumentsCount(
                          vm.documentsCountForPrimary,
                        ),
                        leading: const AppIcon(shadcn.LucideIcons.folderOpen),
                        trailing: const AppIcon(
                          shadcn.LucideIcons.chevronRight,
                        ),
                        onTap: () => context.push(AppRoutes.documents),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.homeRecentEntries,
                child: vm.recentEntries.isEmpty
                    ? AppCard(child: AppText(l10n.homeNoEntries))
                    : AppCard(
                        padding: EdgeInsets.zero,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (
                              var i = 0;
                              i < vm.recentEntries.length;
                              i++
                            ) ...[
                              if (i > 0)
                                const AppDivider(
                                  indent: AppSpacing.md,
                                  endIndent: AppSpacing.md,
                                ),
                              _entryTile(context, l10n, vm, i),
                            ],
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

  Widget _upcomingProceduresSection(
    BuildContext context,
    AppLocalizations l10n,
  ) => SignalBuilder(
    builder: (context) {
      final vm = _todayViewModel;
      final items = vm.upcomingItems;
      final formatter = const DateFormatter();
      final Widget content;
      if (vm.failed.value) {
        content = AppErrorState(
          compact: true,
          title: l10n.errorStateTitle,
          message: l10n.errorStateMessage,
          retryLabel: l10n.retry,
          onRetry: vm.init,
          errorLabel: l10n.errorStateTitle,
        );
      } else if (vm.loading.value) {
        content = const AppSkeleton(width: double.infinity, height: 64);
      } else {
        content = AppCard(
          padding: EdgeInsets.zero,
          child: items.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: AppText(l10n.homeUpcomingProceduresEmpty),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0)
                        const AppDivider(
                          indent: AppSpacing.md,
                          endIndent: AppSpacing.md,
                        ),
                      AppListTile(
                        title: items[i].procedure.title,
                        subtitle: [
                          formatter.formatDateTime(
                            items[i].occurrence.scheduledAt,
                          ),
                          items[i].category.name,
                          if (items[i].pet != null)
                            '${items[i].pet!.emoji} ${items[i].pet!.name}',
                        ].join(' · '),
                        leading: AppIcon(
                          ProcedureCategoryIcons.iconFor(
                            items[i].category.iconKey,
                          ),
                          color: AppTheme.of(context).colorScheme.primary,
                        ),
                        trailing: const AppIcon(
                          shadcn.LucideIcons.chevronRight,
                        ),
                        onTap: () => context.push(
                          AppRoutes.procedureEditPath(items[i].procedure.id),
                        ),
                      ),
                    ],
                  ],
                ),
        );
      }
      return AppSection(header: l10n.homeUpcomingProcedures, child: content);
    },
  );

  String _feedingSubtitle(AppLocalizations l10n, HomeViewModel vm) {
    final norm = vm.feedingNormForPrimary;
    if (norm?.gramsPerDay != null) {
      final grams = norm!.gramsPerDay!;
      final text = grams == grams.roundToDouble()
          ? grams.toStringAsFixed(0)
          : grams.toStringAsFixed(1);
      return l10n.feedingNormGrams(text);
    }
    return l10n.feedingPlanSection;
  }

  Widget _greetingCard(
    BuildContext context,
    AppLocalizations l10n,
    HomeViewModel vm,
    Pet? pet,
  ) {
    final theme = AppTheme.of(context);
    final name = pet?.name;
    final emoji = pet?.emoji ?? '🐾';
    final birthday = pet != null && vm.isBirthdayToday(pet);
    final pets = vm.allPets;
    final String subtitle;
    if (pet == null) {
      subtitle = l10n.homeSubtitle;
    } else {
      final birth = pet.birthDate;
      final age = petAgeLabel(
        l10n,
        birth == null ? null : DateTime(birth.year, birth.month, birth.day),
        vm.now,
      );
      final weightGrams = vm.latestWeightGramsForPrimary;
      final weight = weightGrams == null
          ? l10n.petWeightUnknown
          : l10n.petWeightValue(formatKgFromGrams(weightGrams));
      final meta = l10n.homePetMeta(age, weight);
      subtitle = birthday ? '$meta · ${l10n.petBirthdayToday}' : meta;
    }
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          PetAvatar(
            gateway: widget.attachments,
            photoPath: pet?.photoPath,
            emoji: emoji,
            size: 56,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  name == null
                      ? l10n.homeGreetingNoPet
                      : l10n.homeGreeting(name),
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.xxs),
                AppText(subtitle, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          if (pets.length > 1)
            AppIconButton(
              icon: shadcn.LucideIcons.arrowUpDown,
              tooltip: l10n.homeSwitchPetTooltip,
              onPressed: () => _showPetPicker(l10n, vm),
            ),
        ],
      ),
    );
  }

  Future<void> _showPetPicker(AppLocalizations l10n, HomeViewModel vm) async {
    await showAppDialog<void>(
      context: context,
      builder: (dialogContext) => AppDialog(
        title: AppText(
          l10n.homeSwitchPetTitle,
          style: AppTheme.of(dialogContext).textTheme.titleLarge,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final pet in vm.allPets)
              AppListTile(
                title: '${pet.emoji} ${pet.name}',
                selected: pet.id == vm.activePetId,
                trailing: pet.id == vm.activePetId
                    ? AppIcon(
                        shadcn.LucideIcons.check,
                        color: AppTheme.of(dialogContext).colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  vm.selectPet(pet.id);
                  Navigator.of(dialogContext).pop();
                },
              ),
          ],
        ),
        actions: [
          AppButton(
            label: l10n.commonCancel,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
        ],
      ),
    );
  }

  Widget _metric(
    BuildContext context, {
    required double width,
    required IconData icon,
    required String label,
    required String value,
  }) => SizedBox(
    width: width,
    child: AppMetric(icon: icon, label: label, value: value),
  );

  Widget _entryTile(
    BuildContext context,
    AppLocalizations l10n,
    HomeViewModel vm,
    int index,
  ) {
    final entry = vm.recentEntries[index];
    final pet = vm.pets.value.where((p) => p.id == entry.petId).firstOrNull;
    final date = const DateFormatter().formatDateTime(entry.occurredAt);
    return AppListTile(
      title: entry.title.isEmpty
          ? diaryKindLabel(l10n, entry.kind)
          : entry.title,
      subtitle: [
        if (pet != null) '${pet.emoji} ${pet.name}',
        diaryKindLabel(l10n, entry.kind),
        date,
      ].join(' · '),
      leading: const AppIcon(shadcn.LucideIcons.bookHeart),
      trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
      onTap: () => context.push(AppRoutes.entryEditPath(entry.id)),
    );
  }
}
