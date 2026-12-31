import 'package:flutter/widgets.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:go_router/go_router.dart';
import 'package:petdiary/app/routes.dart';
import 'package:petdiary/app/shell_screen.dart';
import 'package:petdiary/core/di/service_locator.dart';
import 'package:petdiary/core/features/analytics/ui/analytics_screen.dart';
import 'package:petdiary/core/features/analytics/ui/analytics_view_model.dart';
import 'package:petdiary/core/features/app_info/ui/not_found_screen.dart';
import 'package:petdiary/core/features/backup/logic/backup_view_model.dart';
import 'package:petdiary/core/features/diary/domain/diary_entry_repository.dart';
import 'package:petdiary/core/features/diary/ui/diary_entry_form_screen.dart';
import 'package:petdiary/core/features/diary/ui/diary_entry_form_view_model.dart';
import 'package:petdiary/core/features/diary/ui/diary_screen.dart';
import 'package:petdiary/core/features/diary/ui/diary_view_model.dart';
import 'package:petdiary/core/features/documents/ui/document_form_screen.dart';
import 'package:petdiary/core/features/documents/ui/document_form_view_model.dart';
import 'package:petdiary/core/features/documents/ui/documents_screen.dart';
import 'package:petdiary/core/features/documents/ui/documents_view_model.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_history_screen.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_history_view_model.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_screen.dart';
import 'package:petdiary/core/features/feeding/ui/feeding_view_model.dart';
import 'package:petdiary/core/features/health/domain/medicine_repository.dart';
import 'package:petdiary/core/features/health/ui/health_form_screen.dart';
import 'package:petdiary/core/features/health/ui/health_form_view_model.dart';
import 'package:petdiary/core/features/health/ui/health_screen.dart';
import 'package:petdiary/core/features/health/ui/health_view_model.dart';
import 'package:petdiary/core/features/health/ui/medication_history_screen.dart';
import 'package:petdiary/core/features/health/ui/medication_history_view_model.dart';
import 'package:petdiary/core/features/health/ui/medicine_form_screen.dart';
import 'package:petdiary/core/features/health/ui/medicine_form_view_model.dart';
import 'package:petdiary/core/features/health/ui/medicines_screen.dart';
import 'package:petdiary/core/features/health/ui/medicines_view_model.dart';
import 'package:petdiary/core/features/home/ui/home_screen.dart';
import 'package:petdiary/core/features/home/ui/home_view_model.dart';
import 'package:petdiary/core/features/pets/logic/active_pet_controller.dart';
import 'package:petdiary/core/features/notifications/domain/notification_repository.dart';
import 'package:petdiary/core/features/notifications/ui/notifications_screen.dart';
import 'package:petdiary/core/features/notifications/ui/notifications_view_model.dart';
import 'package:petdiary/core/features/pets/domain/pet_repository.dart';
import 'package:petdiary/core/features/documents/domain/document_repository.dart';
import 'package:petdiary/core/features/health/domain/health_record_repository.dart';
import 'package:petdiary/core/features/weight/domain/weight_repository.dart';
import 'package:petdiary/core/features/weight/ui/weight_form_screen.dart';
import 'package:petdiary/core/features/weight/ui/weight_form_view_model.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:petdiary/core/features/pets/ui/pet_form_screen.dart';
import 'package:petdiary/core/features/pets/ui/pet_form_view_model.dart';
import 'package:petdiary/core/features/pets/ui/pets_screen.dart';
import 'package:petdiary/core/features/pets/ui/pets_view_model.dart';
import 'package:petdiary/core/features/health/logic/health_reminder_scheduler.dart';
import 'package:petdiary/core/features/procedures/domain/procedure_repositories.dart';
import 'package:petdiary/core/features/procedures/logic/procedure_scheduler.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_categories_screen.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_categories_view_model.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_category_form_screen.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_category_form_view_model.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_form_screen.dart';
import 'package:petdiary/core/features/procedures/ui/procedure_form_view_model.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_screen.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_today_view_model.dart';
import 'package:petdiary/core/features/procedures/ui/procedures_view_model.dart';
import 'package:petdiary/core/features/settings/logic/update_check_view_model.dart';
import 'package:petdiary/core/features/settings/ui/about_screen.dart';
import 'package:petdiary/core/features/settings/ui/more_screen.dart';
import 'package:petdiary/core/features/settings/ui/notification_settings_view_model.dart';
import 'package:petdiary/core/features/settings/ui/settings_screen.dart';
import 'package:petdiary/core/features/settings/ui/settings_view_model.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;

/// Единая точка маршрутизации приложения (go_router).
GoRouter buildRouter({required ServiceLocator locator}) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => ShellScreen(
          navigationShell: navigationShell,
          destinations: _destinations(context),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                name: 'home',
                builder: (context, state) => HomeScreen(
                  viewModel: locator.get<HomeViewModel>(),
                  notificationRepository: locator.get<NotificationRepository>(),
                  attachments: locator.get<AttachmentGateway>(),
                  todayViewModel: locator.get<ProceduresTodayViewModel>(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.diary,
                name: 'diary',
                builder: (context, state) => DiaryScreen(
                  key: ValueKey(state.uri.queryParameters['filter']),
                  viewModel: DiaryViewModel(
                    repository: locator.get<DiaryEntryRepository>(),
                    petRepository: locator.get<PetRepository>(),
                    medicineRepository: locator.get<MedicineRepository>(),
                    activePet: locator.get<ActivePetController>(),
                    initialHealthOnly:
                        state.uri.queryParameters['filter'] == 'health',
                  ),
                ),
                routes: [
                  GoRoute(
                    path: 'new',
                    name: 'entry-new',
                    builder: (context, state) => DiaryEntryFormScreen(
                      viewModel: DiaryEntryFormViewModel(
                        repository: locator.get<DiaryEntryRepository>(),
                        petRepository: locator.get<PetRepository>(),
                        medicineRepository: locator.get<MedicineRepository>(),
                        notifications: locator.get<NotificationRepository>(),
                        initialPetId: _initialPetId(locator, state.uri),
                      ),
                    ),
                  ),
                  GoRoute(
                    path: ':id/edit',
                    name: 'entry-edit',
                    builder: (context, state) {
                      final id = AppRoutes.parseId(state.pathParameters['id']);
                      if (id == null) return const NotFoundScreen();
                      return DiaryEntryFormScreen(
                        viewModel: DiaryEntryFormViewModel(
                          repository: locator.get<DiaryEntryRepository>(),
                          petRepository: locator.get<PetRepository>(),
                          medicineRepository: locator.get<MedicineRepository>(),
                          notifications: locator.get<NotificationRepository>(),
                          entryId: id,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.procedures,
                name: 'procedures',
                builder: (context, state) => ProceduresScreen(
                  viewModel: locator.get<ProceduresViewModel>(),
                ),
                routes: [
                  GoRoute(
                    path: 'new',
                    name: 'procedure-new',
                    builder: (context, state) =>
                        _procedureNewForm(locator, state),
                  ),
                  GoRoute(
                    path: ':id/edit',
                    name: 'procedure-edit',
                    builder: (context, state) {
                      final id = AppRoutes.parseId(state.pathParameters['id']);
                      if (id == null) return const NotFoundScreen();
                      return ProcedureFormScreen(
                        viewModel: ProcedureFormViewModel(
                          repository: locator.get<ProcedureRepository>(),
                          categoryRepository: locator
                              .get<ProcedureCategoryRepository>(),
                          petRepository: locator.get<PetRepository>(),
                          notifications: locator.get<NotificationRepository>(),
                          scheduler: locator.get<ProcedureScheduler>(),
                          medicineRepository: locator.get<MedicineRepository>(),
                          occurrenceRepository: locator
                              .get<ProcedureOccurrenceRepository>(),
                          diaryRepository: locator.get<DiaryEntryRepository>(),
                          procedureId: id,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.health,
                name: 'health',
                builder: (context, state) =>
                    HealthScreen(viewModel: locator.get<HealthViewModel>()),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.analytics,
                name: 'analytics',
                builder: (context, state) => AnalyticsScreen(
                  viewModel: locator.get<AnalyticsViewModel>(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.more,
                name: 'more',
                builder: (context, state) => const MoreScreen(),
                routes: [
                  GoRoute(
                    path: 'settings',
                    name: 'settings',
                    builder: (context, state) => SettingsScreen(
                      viewModel: locator.get<SettingsViewModel>(),
                      backupViewModel: locator.get<BackupViewModel>(),
                      updateViewModel: locator.get<UpdateCheckViewModel>(),
                      notificationViewModel: locator
                          .get<NotificationSettingsViewModel>(),
                    ),
                    routes: [
                      GoRoute(
                        path: 'medicines',
                        name: 'medicines',
                        builder: (context, state) => MedicinesScreen(
                          viewModel: locator.get<MedicinesViewModel>(),
                        ),
                        routes: [
                          GoRoute(
                            path: 'new',
                            name: 'medicine-new',
                            builder: (context, state) => MedicineFormScreen(
                              viewModel: MedicineFormViewModel(
                                repository: locator.get<MedicineRepository>(),
                              ),
                            ),
                          ),
                          GoRoute(
                            path: ':id/edit',
                            name: 'medicine-edit',
                            builder: (context, state) {
                              final id = AppRoutes.parseId(
                                state.pathParameters['id'],
                              );
                              if (id == null) return const NotFoundScreen();
                              return MedicineFormScreen(
                                viewModel: MedicineFormViewModel(
                                  repository: locator.get<MedicineRepository>(),
                                  medicineId: id,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'about',
                    name: 'about',
                    builder: (context, state) => const AboutScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.procedureCategories,
        name: 'procedure-categories',
        builder: (context, state) => ProcedureCategoriesScreen(
          viewModel: locator.get<ProcedureCategoriesViewModel>(),
        ),
        routes: [
          GoRoute(
            path: 'new',
            name: 'procedure-category-new',
            builder: (context, state) => ProcedureCategoryFormScreen(
              viewModel: ProcedureCategoryFormViewModel(
                repository: locator.get<ProcedureCategoryRepository>(),
              ),
            ),
          ),
          GoRoute(
            path: ':id/edit',
            name: 'procedure-category-edit',
            builder: (context, state) {
              final id = AppRoutes.parseId(state.pathParameters['id']);
              if (id == null) return const NotFoundScreen();
              return ProcedureCategoryFormScreen(
                viewModel: ProcedureCategoryFormViewModel(
                  repository: locator.get<ProcedureCategoryRepository>(),
                  categoryId: id,
                ),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.pets,
        name: 'pets',
        builder: (context, state) => PetsScreen(
          viewModel: locator.get<PetsViewModel>(),
          attachments: locator.get<AttachmentGateway>(),
        ),
        routes: [
          GoRoute(
            path: 'new',
            name: 'pet-new',
            builder: (context, state) => PetFormScreen(
              viewModel: PetFormViewModel(
                repository: locator.get<PetRepository>(),
                notifications: locator.get<NotificationRepository>(),
                attachments: locator.get<AttachmentGateway>(),
                procedureRepository: locator.get<ProcedureRepository>(),
                procedureScheduler: locator.get<ProcedureScheduler>(),
                healthRepository: locator.get<HealthRecordRepository>(),
                documentRepository: locator.get<DocumentRepository>(),
              ),
            ),
          ),
          GoRoute(
            path: ':id/edit',
            name: 'pet-edit',
            builder: (context, state) {
              final id = AppRoutes.parseId(state.pathParameters['id']);
              if (id == null) return const NotFoundScreen();
              return PetFormScreen(
                viewModel: PetFormViewModel(
                  repository: locator.get<PetRepository>(),
                  notifications: locator.get<NotificationRepository>(),
                  petId: id,
                  attachments: locator.get<AttachmentGateway>(),
                  procedureRepository: locator.get<ProcedureRepository>(),
                  procedureScheduler: locator.get<ProcedureScheduler>(),
                  healthRepository: locator.get<HealthRecordRepository>(),
                  documentRepository: locator.get<DocumentRepository>(),
                ),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.medicationHistory,
        name: 'medication-history',
        builder: (context, state) => MedicationHistoryScreen(
          viewModel: locator.get<MedicationHistoryViewModel>(),
        ),
      ),
      GoRoute(
        path: AppRoutes.healthHistory,
        name: 'health-history',
        builder: (context, state) => DiaryScreen(
          title: AppLocalizations.of(context).healthProceduresHistory,
          showKindFilter: false,
          entryNewPath: AppRoutes.healthHistoryNew,
          entryEditPath: AppRoutes.healthHistoryEditPath,
          viewModel: DiaryViewModel(
            repository: locator.get<DiaryEntryRepository>(),
            petRepository: locator.get<PetRepository>(),
            medicineRepository: locator.get<MedicineRepository>(),
            activePet: locator.get<ActivePetController>(),
            initialHealthOnly: true,
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.healthHistoryNew,
        name: 'health-history-new',
        builder: (context, state) => DiaryEntryFormScreen(
          viewModel: DiaryEntryFormViewModel(
            repository: locator.get<DiaryEntryRepository>(),
            petRepository: locator.get<PetRepository>(),
            medicineRepository: locator.get<MedicineRepository>(),
            notifications: locator.get<NotificationRepository>(),
            initialPetId: _initialPetId(locator, state.uri),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.healthHistoryEdit,
        name: 'health-history-edit',
        builder: (context, state) {
          final id = AppRoutes.parseId(state.pathParameters['id']);
          if (id == null) return const NotFoundScreen();
          return DiaryEntryFormScreen(
            viewModel: DiaryEntryFormViewModel(
              repository: locator.get<DiaryEntryRepository>(),
              petRepository: locator.get<PetRepository>(),
              medicineRepository: locator.get<MedicineRepository>(),
              notifications: locator.get<NotificationRepository>(),
              entryId: id,
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.healthNew,
        name: 'health-new',
        builder: (context, state) => HealthFormScreen(
          viewModel: HealthFormViewModel(
            repository: locator.get<HealthRecordRepository>(),
            petRepository: locator.get<PetRepository>(),
            notifications: locator.get<NotificationRepository>(),
            scheduler: locator.get<HealthReminderScheduler>(),
            attachments: locator.get<AttachmentGateway>(),
            initialPetId: _initialPetId(locator, state.uri),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.healthEdit,
        name: 'health-edit',
        builder: (context, state) {
          final id = AppRoutes.parseId(state.pathParameters['id']);
          if (id == null) return const NotFoundScreen();
          return HealthFormScreen(
            viewModel: HealthFormViewModel(
              repository: locator.get<HealthRecordRepository>(),
              petRepository: locator.get<PetRepository>(),
              notifications: locator.get<NotificationRepository>(),
              scheduler: locator.get<HealthReminderScheduler>(),
              attachments: locator.get<AttachmentGateway>(),
              recordId: id,
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.weightNew,
        name: 'weight-new',
        builder: (context, state) => WeightFormScreen(
          viewModel: WeightFormViewModel(
            repository: locator.get<WeightRepository>(),
            petRepository: locator.get<PetRepository>(),
            initialPetId: _initialPetId(locator, state.uri),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.weightEdit,
        name: 'weight-edit',
        builder: (context, state) {
          final id = AppRoutes.parseId(state.pathParameters['id']);
          if (id == null) return const NotFoundScreen();
          return WeightFormScreen(
            viewModel: WeightFormViewModel(
              repository: locator.get<WeightRepository>(),
              petRepository: locator.get<PetRepository>(),
              entryId: id,
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.feeding,
        name: 'feeding',
        builder: (context, state) =>
            FeedingScreen(viewModel: locator.get<FeedingViewModel>()),
      ),
      GoRoute(
        path: AppRoutes.feedingHistory,
        name: 'feeding-history',
        builder: (context, state) => FeedingHistoryScreen(
          viewModel: locator.get<FeedingHistoryViewModel>(),
        ),
      ),
      GoRoute(
        path: AppRoutes.feedingProcedureNew,
        name: 'feeding-procedure-new',
        builder: (context, state) => _procedureNewForm(locator, state),
      ),
      GoRoute(
        path: AppRoutes.documents,
        name: 'documents',
        builder: (context, state) => DocumentsScreen(
          viewModel: locator.get<DocumentsViewModel>(),
          attachments: locator.get<AttachmentGateway>(),
        ),
      ),
      GoRoute(
        path: AppRoutes.documentNew,
        name: 'document-new',
        builder: (context, state) => DocumentFormScreen(
          viewModel: DocumentFormViewModel(
            repository: locator.get<DocumentRepository>(),
            petRepository: locator.get<PetRepository>(),
            attachments: locator.get<AttachmentGateway>(),
            initialPetId: _initialPetId(locator, state.uri),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.documentEdit,
        name: 'document-edit',
        builder: (context, state) {
          final id = AppRoutes.parseId(state.pathParameters['id']);
          if (id == null) return const NotFoundScreen();
          return DocumentFormScreen(
            viewModel: DocumentFormViewModel(
              repository: locator.get<DocumentRepository>(),
              petRepository: locator.get<PetRepository>(),
              attachments: locator.get<AttachmentGateway>(),
              documentId: id,
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.notifications,
        name: 'notifications',
        builder: (context, state) => NotificationsScreen(
          viewModel: NotificationsViewModel(
            repository: locator.get<NotificationRepository>(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.notFound,
        name: 'not-found',
        builder: (context, state) => const NotFoundScreen(),
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
}

Widget _procedureNewForm(ServiceLocator locator, GoRouterState state) =>
    ProcedureFormScreen(
      viewModel: ProcedureFormViewModel(
        repository: locator.get<ProcedureRepository>(),
        categoryRepository: locator.get<ProcedureCategoryRepository>(),
        petRepository: locator.get<PetRepository>(),
        notifications: locator.get<NotificationRepository>(),
        scheduler: locator.get<ProcedureScheduler>(),
        medicineRepository: locator.get<MedicineRepository>(),
        occurrenceRepository: locator.get<ProcedureOccurrenceRepository>(),
        diaryRepository: locator.get<DiaryEntryRepository>(),
        initialCategoryKey: state.uri.queryParameters['category'],
        initialPetId: _initialPetId(locator, state.uri),
      ),
    );

int? _initialPetId(ServiceLocator locator, Uri uri) {
  final fromQuery = AppRoutes.parseId(uri.queryParameters['petId']);
  if (fromQuery != null) return fromQuery;
  return locator.get<ActivePetController>().activeId;
}

List<AppNavigationDestination> _destinations(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return [
    AppNavigationDestination(
      label: l10n.navHome,
      icon: shadcn.LucideIcons.house,
    ),
    AppNavigationDestination(
      label: l10n.navDiary,
      icon: shadcn.LucideIcons.notebookPen,
    ),
    AppNavigationDestination(
      label: l10n.navProcedures,
      icon: shadcn.LucideIcons.listChecks,
    ),
    AppNavigationDestination(
      label: l10n.healthPageTitle,
      icon: shadcn.LucideIcons.heartPulse,
    ),
    AppNavigationDestination(
      label: l10n.navAnalytics,
      icon: shadcn.LucideIcons.chartColumn,
    ),
    AppNavigationDestination(
      label: l10n.navMore,
      icon: shadcn.LucideIcons.ellipsis,
    ),
  ];
}
