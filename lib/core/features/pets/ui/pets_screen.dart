import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/core/features/pets/domain/pet.dart';
import 'package:petdiary/core/features/pets/ui/pets_view_model.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:petdiary/core/presentation/attachment_preview.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:signals_flutter/signals_flutter.dart';

/// Список питомцев.
class PetsScreen extends StatefulWidget {
  const PetsScreen({
    super.key,
    required this.viewModel,
    required this.attachments,
  });

  final PetsViewModel viewModel;
  final AttachmentGateway attachments;

  @override
  State<PetsScreen> createState() => _PetsScreenState();
}

class _PetsScreenState extends State<PetsScreen> {
  late PetsViewModel _viewModel = widget.viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel.init();
  }

  @override
  void didUpdateWidget(covariant PetsScreen oldWidget) {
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
      title: l10n.petsTitle,
      floatingActionButton: AppFloatingActionButton(
        icon: shadcn.LucideIcons.pawPrint,
        tooltip: l10n.petsAdd,
        onPressed: () => context.push(AppRoutes.petNew),
      ),
      body: SignalBuilder(
        builder: (context) {
          final vm = _viewModel;
          if (vm.loading.value) {
            return const Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  AppSkeleton(width: double.infinity, height: 72),
                  SizedBox(height: AppSpacing.sm),
                  AppSkeleton(width: double.infinity, height: 72),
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
          final pets = vm.pets.value;
          if (pets.isEmpty) {
            return AppEmptyState(
              icon: shadcn.LucideIcons.pawPrint,
              title: l10n.petsEmptyTitle,
              message: l10n.petsEmptyMessage,
              actionLabel: l10n.petsAdd,
              onAction: () => context.push(AppRoutes.petNew),
            );
          }
          return AppListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xl,
            ),
            children: [
              for (final pet in pets) ...[
                _PetCard(
                  pet: pet,
                  attachments: widget.attachments,
                  onTap: () => context.push(AppRoutes.petEditPath(pet.id)),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _PetCard extends StatelessWidget {
  const _PetCard({
    required this.pet,
    required this.attachments,
    required this.onTap,
  });

  final Pet pet;
  final AttachmentGateway attachments;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = AppTheme.of(context);
    final details = <String>[
      if (pet.breed.isNotEmpty) pet.breed,
      if (pet.sex != PetSex.unknown)
        switch (pet.sex) {
          PetSex.male => l10n.petSexMale,
          PetSex.female => l10n.petSexFemale,
          PetSex.unknown => l10n.petSexUnknown,
        },
      if (pet.weightGrams != null)
        l10n.petWeightValue((pet.weightGrams! / 1000).toStringAsFixed(1)),
      _ageText(l10n, pet),
    ];
    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          PetAvatar(
            gateway: attachments,
            photoPath: pet.photoPath,
            emoji: pet.emoji,
            size: 48,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  pet.name,
                  style: theme.textTheme.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (details.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xxs),
                  AppText(
                    details.join(' · '),
                    style: theme.textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          AppIcon(
            shadcn.LucideIcons.chevronRight,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }

  static String _ageText(AppLocalizations l10n, Pet pet) {
    final birth = pet.birthDate;
    if (birth == null) return l10n.petAgeUnknown;
    final now = DateTime.now();
    var months = (now.year - birth.year) * 12 + (now.month - birth.month);
    if (now.day < birth.day) months--;
    if (months < 0) return l10n.petAgeUnknown;
    if (months < 12) return l10n.petAgeMonths(months);
    return l10n.petAgeYears(months ~/ 12);
  }
}
