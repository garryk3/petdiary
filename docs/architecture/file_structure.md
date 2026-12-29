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
    │   ├── tables/{pets,diary_entries,reminders,notifications,app_settings,health_records,weight_entries,feeding_plans,documents}.dart
    │   └── daos/{pets,diary,reminders,notifications,settings,health,weight,feeding,documents}_dao.dart (+ .g.dart)
    ├── di/{service_locator,register_core_services}.dart
    ├── domain/local_date.dart
    ├── notifications/
    │   ├── system_notification_service.dart
    │   ├── battery_optimization.dart
    │   └── notification_log.dart
    ├── media/attachment_service.dart
    ├── presentation/{date_formatter,labels,attachment_preview}.dart
    └── features/
        ├── pets/{domain,data,ui}
        ├── diary/{domain,data,ui}
        ├── reminders/{domain,data,logic,ui}
        ├── health/{domain,data,ui}
        ├── weight/{domain,data,ui}
        ├── feeding/{domain,data,ui}
        ├── documents/{domain,data,ui}
        ├── home/ui
        ├── analytics/ui
        ├── notifications/{domain,data,ui}
        ├── backup/{domain,data,logic}
        ├── settings/{domain,data,logic,ui,widgets}
        └── app_info/ui

test/
├── app/{test_app_locator,app_smoke_test,settings_screen_test}.dart
├── core/database|notifications|features/...  # зеркало lib/core
└── ...

integration_test/                     # e2e (локально на Linux, не в CI)
tool/                                 # служебные утилиты (пока README)
vendor/restrict_raw_flutter/          # вендорный форк analyzer-плагина (Dart 3.14)
drift_schemas/                        # JSON-дампы схемы (drift_schema_v1.json, drift_schema_v2.json)
docs/                                 # процессные и архитектурные документы
.agents/                              # rules, skills, agents (opencode симлинки в .opencode/agents)
```

Пакет темы/UI — внешний `glfuikit: ^0.3.0` (pub.dev). App-специфичные цвета — только `lib/app/theme/` (палитра выбирается из `glfuikit`, литералов hex в feature UI нет).
