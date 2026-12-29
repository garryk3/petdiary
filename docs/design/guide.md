# glfuikit — developer guide

A practical, human-oriented guide to **glfuikit**: what the package contains,
how to set it up, and how to build screens with it. For exact component
signatures and design rules see the contract files linked from
[doc/README.md](README.md).

## 1. What is glfuikit?

`glfuikit` is a reusable Flutter design system built on
[`shadcn_flutter`](https://pub.dev/packages/shadcn_flutter). It provides:

- **Theming** — `AppShadcnTheme.light()` / `.dark()` with a configurable brand
  `seedColor`, plus semantic color, spacing, shape, typography and chart
  tokens read through `AppTheme.of(context)`.
- **70+ widgets** prefixed with `App*` — layout and scaffolding, lists,
  buttons, inputs and selects, overlays, loading/empty/error states, charts
  and finance presentation widgets.
- **Localization hooks** — UI chrome strings come from `UIKitStrings` with
  Russian defaults (`RuUIKitStrings`); business strings are passed as
  parameters.
- **Accessibility** — 48dp touch targets, contrast-checked color pairs,
  semantics labels, text-scale-safe layouts and reduced-motion handling.

The package is presentation-only: it has no dependency on any application's
routes, database, domain entities or localization dictionaries. Your app
passes ready-to-render strings, values and callbacks.

## 2. Requirements and installation

- Flutter stable, Dart `^3.14.0`.
- Add `shadcn_flutter` `^0.0.55` to your app as well: it provides
  `ShadcnApp`, `LucideIcons` and the underlying primitives you use directly.

```yaml
dependencies:
  glfuikit: ^0.2.1
  shadcn_flutter: ^0.0.55
```

## 3. First run

Wrap your app in `ShadcnApp`, wire the theme and register
`UIKitStrings.delegate`:

```dart
import 'package:flutter/widgets.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';

const seedColor = Color(0xFF2563EB);

ShadcnApp buildApp() => ShadcnApp(
  title: 'My App',
  theme: AppShadcnTheme.light(seedColor: seedColor),
  darkTheme: AppShadcnTheme.dark(seedColor: seedColor),
  themeMode: ThemeMode.system,
  localizationsDelegates: const [UIKitStrings.delegate],
  supportedLocales: const [Locale('ru')],
  home: const HomeScreen(),
);
```

Build a screen from the `App*` building blocks:

```dart
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Home',
      body: AppListView(
        children: [
          AppSection(
            header: 'Quick actions',
            child: AppButton(
              label: 'Save',
              icon: LucideIcons.circleCheck,
              onPressed: () => showAppSnackBar(context, message: 'Saved'),
            ),
          ),
          const AppSection(
            header: 'Summary',
            child: AppMetric(
              label: 'Balance',
              value: '12 500,00 ₽',
              tone: AppMoneyTone.neutral,
            ),
          ),
        ],
      ),
    );
  }
}
```

If your host is not `ShadcnApp` (for example a widget test or an isolated
subtree), wrap the subtree in `AppShadcnLocalTheme(child: ...)`; it installs
the shadcn theme and shadcn localizations only when they are missing above.

## 4. Core concepts

### 4.1 Theming and tokens

Theme colors come from shadcn's Zinc presets with `primary` set to the seed
you pass. Read theme roles through a single entry point — never hard-code
colors, radii, spacing or text styles in widgets:

```dart
final tokens = AppTheme.of(context);
final scheme = tokens.colorScheme; // AppColorScheme
final text = tokens.textTheme;     // AppTextTheme
```

- `AppColorScheme` — semantic roles in familiar names (`primary`,
  `onSurface`, `surfaceContainerHighest`, `error`, `outline`, ...).
- `AppSemanticColors` — money/status roles via `AppSemanticColors.of(context)`:
  `income`, `expense`, `transfer`, `success`, `archived`; `income` and `expense`
  also have `*Container`/`on*Container` roles, while `transfer`, `success` and
  `archived` are flat pairs (`transfer`/`onTransfer`, `success`/`onSuccess`,
  `archived`/`onArchived`). Helpers `resolveMoneyToneColor` /
  `resolveStatusToneColor` resolve tone colors. Expenses use the tertiary role,
  not `error`.
- `AppSpacing` — 4/8/12/16/24/32/48 scale plus layout constants
  (`minTouchTarget = 48`, `controlHeight = 36`, `contentMaxWidth`, ...).
- `AppRadii` and `AppShapes` — corner radii and `RoundedRectangleBorder`
  helpers (`card`, `input`, `sheetTop`).
- `ChartSeriesColors` — series colors (`resolve`, `categoryPalette`).

Both light and dark themes are first-class: every component must remain
legible in both.

### 4.2 Layout and responsive screens

- `AppScaffold` — screen shell: optional `title`/`appBar`, `body`,
  `floatingActionButton`, universal `bottomNavigationBar`, optional
  `breadcrumbs`. It exposes `AppScaffold.bottomContentInsetOf(context)` so
  scrolling content clears a floating nav bar / FAB.
- `AppListView` — list with consistent bottom inset handling; `AppListView.builder`
  for long lists.
- `AppAdaptiveGrid` — responsive 1/2-column grid (breakpoint 600dp).
- `AppGridView.builder` — lazy grid with your delegate.
- `AppEqualHeightRow` — row whose children get the same height.
- `AppSection` / `AppSectionHeader` — titled section rhythm.
- `AppCard`, `AppListTile`, `AppInkWell`, `AppBox`, `AppDivider` — surfaces,
  rows and helpers.

### 4.3 Universal bottom navigation

`AppNavigationBar` knows nothing about routes or app icons — pass arbitrary
destinations, icons and a callback:

```dart
AppNavigationBar(
  destinations: const [
    AppNavigationDestination(
      label: 'Home',
      icon: LucideIcons.house,
      selectedIcon: LucideIcons.star,
    ),
    AppNavigationDestination(label: 'Search', icon: LucideIcons.search),
    AppNavigationDestination(label: 'Settings', icon: LucideIcons.settings),
  ],
  selectedIndex: selectedIndex,
  onDestinationSelected: (index) => setState(() => selectedIndex = index),
)
```

It floats above content as a pill, has no labels under icons (the label is
exposed through tooltip and semantics), and highlights the selected icon.
`selectedIndex` is validated by an assert. Pass the bar to
`AppScaffold.bottomNavigationBar` to reserve the content inset automatically.

If a shell branch needs a back button without a route to pop, wrap the
subtree in `AppNavigationBackScope(onBack: ...)` and read it via
`AppNavigationBackScope.maybeOf(context)`.

### 4.4 Localization

- Strings the component renders by itself (back tooltip, dialog barrier
  label, cancel/done, default color name, period labels, and the manual-rate
  semantic label `manualRate`) come from `UIKitStrings.of(context)`. Defaults
  are Russian (`RuUIKitStrings`). `AppExchangeRateText.manualLabel` can
  override the manual-rate label for a single widget.
- Override by registering a custom `UIKitStrings` subclass and a
  `LocalizationsDelegate<UIKitStrings>` in your app.
- All business strings (`label`, `title`, `placeholder`, `semanticLabel`,
  chart labels, ...) are explicit parameters supplied by your app. The
  package never imports an app's ARB files or `AppLocalizations`.

### 4.5 Accessibility

- Touch targets are at least 48dp; icon-only actions require a tooltip or
  `semanticLabel`.
- Semantic state is not encoded by color alone (icons/labels/shape reinforce
  it).
- Contrast is verified in tests for light and dark themes.
- Layouts are tested at 320dp width and text scale 1.3; do not clamp text
  scaling or rely on `FittedBox`/ellipsis to hide overflow in components.
- Reduced motion (`MediaQuery.disableAnimationsOf`) removes/short-circuits
  animations.

## 5. Component catalog

All public APIs are exported from `package:glfuikit/glfuikit.dart`.

### 5.1 Layout, structure and content

| Component | Purpose |
|---|---|
| `AppScaffold`, `AppTopAppBar`, `AppBreadcrumbs`, `AppBottomInset` | Screen shell, top app bar, breadcrumb trail, bottom inset helpers |
| `AppListView`, `AppGridView.builder`, `AppAdaptiveGrid`, `AppEqualHeightRow` | Lists, lazy grids, responsive 1/2-column grid, equal-height rows |
| `AppSection`, `AppSectionHeader`, `AppCard`, `AppDivider`, `AppBox` | Content grouping, cards and small layout helpers |
| `AppScrollAwareArea`/`Header`/`Section`, `AppScrollAwareController` | Hide-on-scroll headers with measured content inset |
| `AppText`, `AppIcon`, `AppImage` | Themed text/icon/image wrappers (semantic labels handled) |

### 5.2 Buttons, selections and inputs

| Component | Purpose |
|---|---|
| `AppButton` (`AppButtonVariant.filled/tonal/outlined/text/destructive`), `AppIconButton`, `AppFloatingActionButton`, `AppTapRegion` | Actions with pending/disabled/semantic states |
| `AppSwitch`, `AppCheckbox`, `AppRadioListTile`, `AppSegmentedControl` | Toggles and single-choice controls |
| `AppChip`, `AppFilterChip`, `AppCategoryChip`, `AppTooltip` | Chips, removable/selectable chips, category chip, tooltips |
| `AppTextField`, `AppSearchField`, `AppAmountField`, `AppDatePickerField` | Text, search, amount and date inputs (label/helper/error) |
| `AppSelect`, `AppMultiSelect`, `AppSelectField`, `AppSelectControl` | Anchored single/multi selects, searchable popups |
| `AppFormSection` | Labeled form section with subtitle/error |
| `AppFilterBar`, `AppFilterField` | Collapsible filter chips and filter popover field |
| `AppColorPicker` + `resolveEntityColor` / `parseEntityHexColor` | Color swatch picker and entity color resolution |
| `AppCurrencySelect`, `AppCategorySelect`, `AppAssetSelect` | Finance presentation selects (disabled/archived rules) |
| `AppAmountBlur`, `AppMoneyVisibility`, `AppMoneyText`, `AppMoneyDelta`, `AppExchangeRateText` | Hidden-amount mask, money display and delta/rate rows |

### 5.3 Overlays and feedback

| Component | Purpose |
|---|---|
| `AppDialog`, `showAppDialog` | Modal dialog with title/content/actions |
| `AppConfirmDialog` | Destructive/normal confirmation dialog |
| `AppBottomSheet`, `showAppBottomSheet` | Swipeable modal bottom sheet |
| `AppPopupMenu`, `showAppAnchoredPopup`, `showAppPopupMenuFrom` | Anchored menus/popups |
| `showAppSnackBar` | Floating toast above navigation bar/FAB |
| `AppSkeleton`, `AppProgress`, `AppSpinner` | Loading placeholders (skeleton excluded from semantics) |
| `AppEmptyState`, `AppErrorState`, `AppWarningBanner` | Empty, error/retry and warning states |

### 5.4 Charts and finance cards

| Component | Purpose |
|---|---|
| `AppChartFrame`, `AppChartLegend`, `AppChartTooltip` | Chart shell, legend and tooltip |
| `AppLineChart`, `AppCashflowChart`, `AppPieChart` | Line/bar/pie charts with accessible summaries |
| `AppChartPoint`, `AppLineChartSeries`, `AppCashflowBarGroup`, `AppChartLegendItem`, `AppPieSlice` | Presentation models |
| `AppSummaryCard`, `AppCashflowSummary`, `AppMetric`, `AppGoalCard` | Summary and metric cards |
| `AppAssetListTile`, `AppOperationListTile`, `AppDateHeader` | Finance list rows and date group headers |

## 6. Common recipes

### 6.1 Confirm destructive action

```dart
Future<void> removeOperation(BuildContext context) async {
  final confirmed = await showAppDialog<bool>(
    context: context,
    builder: (dialogContext) => AppConfirmDialog(
      title: 'Delete operation?',
      message: 'This action cannot be undone.',
      confirmLabel: 'Delete',
      cancelLabel: 'Cancel',
      destructive: true,
      onConfirm: () => Navigator.of(dialogContext).pop(true),
      onCancel: () => Navigator.of(dialogContext).pop(false),
    ),
  );
  if (confirmed == true) {
    // perform deletion; show showAppSnackBar on success/error
  }
}
```

Use `showAppBottomSheet(context: ..., builder: ...)` for modal forms/pickers
and `showAppSnackBar(context, message: ..., actionLabel: ..., onAction: ...)`
for lightweight feedback.

### 6.2 Select with archived/disabled options

```dart
AppCategorySelect(
  label: 'Category',
  items: const [
    AppCategoryOption(id: 1, name: 'Groceries', colorKey: 'primary'),
    AppCategoryOption(
      id: 2,
      name: 'Old category',
      archived: true,
    ),
  ],
  valueId: selectedId,
  archivedLabel: 'Archived',
  kindLabel: 'Expense',
  errorText: error,
  onChanged: (id) => setState(() => selectedId = id),
)
```

Archived items remain visible as the current historical value but cannot be
selected. `AppCurrencySelect` shows a `disabledReason` when locked;
`AppAssetSelect` offers search and archived-item handling: archived options stay
visible but disabled and show `archivedLabel`.

### 6.3 Loading → empty → data → error

```dart
switch (state) {
  case Loading():
    return const Column(
      children: [
        AppSkeleton(width: 200, height: 20),
        AppSkeleton(width: 120, height: 16),
      ],
    );
  case Empty():
    return AppEmptyState(
      title: 'Nothing here yet',
      message: 'Create your first entry.',
      actionLabel: 'Create',
      onAction: onCreate,
    );
  case Error(:final message):
    return AppErrorState(
      title: 'Could not load data',
      message: message,
      retryLabel: 'Retry',
      onRetry: reload,
    );
  case Data(:final items):
    return AppListView(
      children: [for (final item in items) AppText(item)],
    );
}
```

### 6.4 Chart with an accessible alternative

```dart
AppChartFrame(
  title: 'Cash flow',
  accessibleSummary: 'Income 120 000 ₽, expenses 80 500 ₽, net 39 500 ₽',
  child: AppCashflowChart(
    groups: [
      AppCashflowBarGroup(
        label: 'Nov',
        income: 120000,
        expense: 80500,
        incomeText: '120 000,00 ₽',
        expenseText: '80 500,00 ₽',
        netText: '39 500,00 ₽',
      ),
    ],
    accessibleSummary: 'Income 120 000 ₽, expenses 80 500 ₽',
  ),
)
```

Charts consume presentation models with pre-formatted exact strings; raw
`double` values are never shown as labels.

### 6.5 Hidden balances

Wrap the relevant subtree with `AppMoneyVisibility` (or use
`AppMoneyVisibility.of(context)`) and use `AppMoneyText` / `AppAmountBlur` so
amounts mask consistently in light and dark themes and semantics hides the
hidden value. `AppMoneyDelta` and `AppGoalCard` keep their height when hidden.

## 7. Documentation map

- [doc/README.md](README.md) — contract index and shared rules.
- [foundations.md](foundations.md) — colors, semantic tokens, spacing, shapes,
  typography, contrast and theme tests.
- [primitives.md](primitives.md) — wrappers, layout, buttons, navigation,
  overlays, states and mandatory primitive tests.
- [inputs.md](inputs.md) — inputs, selects, filters and form sections.
- [finance.md](finance.md) — money, assets, operations, goals and summaries.
- [charts.md](charts.md) — chart models, frames, legends and accessibility.
- [patterns.md](patterns.md) — empty/error/confirm patterns and the widget-test
  matrix for new screens.

## 8. Example app

The `example/` directory contains a runnable gallery demonstrating theming,
primitives, inputs, lists, finance widgets and the universal navigation bar:

```sh
cd example
flutter pub get
flutter create --platforms=linux .   # add the platform runner if it is missing
flutter run -d linux
```

Replace `linux` with another platform (for example `android`, `ios`, `macos`,
`windows`, `web`) if needed.

`example/test/` contains a smoke test of the gallery app.

## 9. Development, testing and publishing

From the repository root:

```sh
flutter pub get
dart format --output=none --set-exit-if-changed lib test example/lib example/test
flutter analyze --fatal-infos
(cd example && flutter pub get && flutter analyze --fatal-infos && flutter test)
flutter test
dart pub publish --dry-run
```

- Public API changes update `lib/glfuikit.dart` exports, `doc/*.md`,
  `example/` and `CHANGELOG.md` in the same change.
- Breaking changes follow semantic versioning; public APIs are documented with
  `///`.
- CI runs formatting, analysis for package and example, example tests, package
  tests and `dart pub publish --dry-run`.

## 10. License

MIT — see [LICENSE](../LICENSE).
