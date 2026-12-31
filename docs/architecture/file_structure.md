# Структура файлов PetDiary

```text
lib/
├── main.dart                         # main, buildAppLocator, DI-фабрики, события backup/update
├── app/
│   ├── app.dart                      # PetDiaryApp: ShadcnApp.router, тема, локаль, init уведомлений
│   ├── app_restart.dart              # AppRestartHost, restartApp, appRestartTick
│   ├── router.dart                   # go_router: 6 веток shell + secondary routes
│   ├── routes.dart                   # пути/имена/хелперы
│   ├── shell_screen.dart             # AppNavigationBar + история веток
│   ├── uikit_strings.dart            # UIKitStrings → app_ru.arb
│   ├── splash/
│   │   └── splash_video_overlay.dart # видео-заставка холодного старта
│   └── theme/
│       ├── brand_theme.dart          # AppBrandTheme.palette = AppThemePalette.cheerful
│       ├── app_theme_mode.dart       # AppThemePreference → shadcn ThemeMode
│       └── splash_theme.dart         # цвета стартовой заставки Android
├── l10n/
│   ├── app_ru.arb                    # все видимые строки (ru)
│   └── app_localizations*.dart       # generated (commit)
└── core/
    ├── database/
    │   ├── app_database.dart / .g.dart
    │   ├── app_database_path.dart
    │   ├── converters/{utc_timestamp_converter,local_date_converter}.dart
    │   ├── tables/{pets,diary_entries,notifications,app_settings,health_records,weight_entries,feeding_plans,documents,attachments,procedure_categories,procedures,procedure_occurrences,medicines}.dart
    │   └── daos/{pets,diary,notifications,settings,health,weight,feeding,documents,attachments,procedure_categories,procedures,procedure_occurrences}_dao.dart (+ .g.dart)
    ├── di/{service_locator,register_core_services}.dart
    ├── domain/local_date.dart
    ├── notifications/
    │   ├── system_notification_service.dart
    │   ├── battery_optimization.dart
    │   └── notification_log.dart
    ├── media/attachment_service.dart # вложения в БД (db:<id>) + чтение legacy-путей
    ├── presentation/{date_formatter,labels,attachment_preview,procedure_category_icons}.dart
    └── features/
        ├── pets/{domain,data,logic,ui}   # logic: ActivePetController
        ├── diary/{domain,data,logic,ui}
        ├── health/{domain,data,logic,ui}
        ├── weight/{domain,data,ui}
        ├── feeding/{domain,data,ui}
        ├── documents/{domain,data,ui}
        ├── procedures/{domain,data,logic,ui}
        ├── home/{domain,data,logic,ui}
        ├── analytics/{domain,data,logic,ui}
        ├── notifications/{domain,data,logic,ui}
        ├── onboarding/
        ├── backup/{domain,data,logic,ui}
        ├── settings/{domain,data,logic,ui,widgets}
        └── app_info/{domain,data,logic,ui}

assets/
└── video/splash.mp4                    # видеозаставка холодного старта

test/
├── app/{test_app_locator,app_smoke_test,care_flow_test,settings_screen_test}.dart
├── core/database|media|notifications|features/...  # зеркало lib/core
├── generated_migrations/               # schema_v1…v7 и helper миграционных тестов
└── ...

integration_test/                     # e2e (локально на Linux, не в CI)
tool/                                 # служебные утилиты (пока README)
vendor/restrict_raw_flutter/          # вендорный форк analyzer-плагина (Dart 3.14)
drift_schemas/                        # JSON-дампы схемы (drift_schema_v1.json … drift_schema_v7.json)
docs/                                 # процессные и архитектурные документы
.agents/                              # rules, skills, agents (opencode симлинки в .opencode/agents)
```

Пакет темы/UI — внешний `glfuikit: ^0.4.0` (pub.dev). App-специфичные цвета — только `lib/app/theme/` (палитра выбирается из `glfuikit`, литералов hex в feature UI нет).
