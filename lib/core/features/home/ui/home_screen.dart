import 'package:collection/collection.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/home/ui/home_view_model.dart';
import 'package:petdiary/core/features/health/domain/health_record.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/notifications/ui/notification_bell.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_section.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_view_model.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:petdiary/core/presentation/attachment_preview.dart';
import 'package:petdiary/core/presentation/date_formatter.dart';
import 'package:petdiary/core/presentation/labels.dart';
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

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant HomeScreen oldWidget) {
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
                      final columns = constraints.maxWidth >= 560 ? 3 : 2;
                      final width =
                          (constraints.maxWidth -
                              AppSpacing.sm * (columns - 1)) /
                          columns;
                      final items = <Widget>[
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
                        _metric(
                          context,
                          width: width,
                          icon: shadcn.LucideIcons.pawPrint,
                          label: l10n.homePetsCount,
                          value: '${vm.pets.value.length}',
                        ),
                      ];
                      return Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.sm,
                        children: items,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ProceduresTodaySection(viewModel: widget.todayViewModel),
              const SizedBox(height: AppSpacing.md),
              AppSection(
                header: l10n.homeUpcomingProcedures,
                child: AppCard(
                  padding: EdgeInsets.zero,
                  child: vm.upcomingProcedures.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: AppText(l10n.homeNoProcedures),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (
                              var i = 0;
                              i < vm.upcomingProcedures.length;
                              i++
                            ) ...[
                              if (i > 0)
                                const AppDivider(
                                  indent: AppSpacing.md,
                                  endIndent: AppSpacing.md,
                                ),
                              _procedureTile(
                                context,
                                l10n,
                                vm,
                                vm.upcomingProcedures[i],
                              ),
                            ],
                          ],
                        ),
                ),
              ),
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
                AppText(
                  birthday ? l10n.petBirthdayToday : l10n.homeSubtitle,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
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

  Widget _procedureTile(
    BuildContext context,
    AppLocalizations l10n,
    HomeViewModel vm,
    HealthRecord record,
  ) {
    final theme = AppTheme.of(context);
    final pet = vm.pets.value.where((p) => p.id == record.petId).firstOrNull;
    final status = record.statusOn(vm.today);
    final tone = switch (status) {
      HealthStatus.overdue => AppStatusTone.error,
      HealthStatus.dueSoon => AppStatusTone.warning,
      HealthStatus.upcoming => AppStatusTone.neutral,
      HealthStatus.done => AppStatusTone.success,
    };
    final statusLabel = switch (status) {
      HealthStatus.overdue => l10n.healthStatusOverdue,
      HealthStatus.dueSoon => l10n.healthStatusDueSoon,
      HealthStatus.upcoming => l10n.healthStatusUpcoming,
      HealthStatus.done => l10n.healthStatusDone,
    };
    return AppListTile(
      title: record.title,
      subtitle: [
        if (pet != null) '${pet.emoji} ${pet.name}',
        if (record.nextDate != null)
          l10n.healthNextDateValue(
            const DateFormatter().format(record.nextDate!),
          ),
      ].join(' · '),
      leading: AppIcon(
        shadcn.LucideIcons.syringe,
        color: theme.colorScheme.primary,
      ),
      trailing: AppText(
        statusLabel,
        style: theme.textTheme.labelMedium.copyWith(
          color: resolveStatusToneColor(context, tone),
        ),
      ),
      onTap: () => context.push(AppRoutes.healthEditPath(record.id)),
    );
  }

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
      leading: AppIcon(shadcn.LucideIcons.bookHeart),
      trailing: const AppIcon(shadcn.LucideIcons.chevronRight),
      onTap: () => context.push(AppRoutes.entryEditPath(entry.id)),
    );
  }
}
