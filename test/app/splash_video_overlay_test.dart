import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:mocktail/mocktail.dart';
import 'package:petdiary/app/splash/splash_video_overlay.dart';
import 'package:petdiary/app/theme/brand_theme.dart';
import 'package:petdiary/app/uikit_strings.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;
import 'package:video_player/video_player.dart';

class _MockVideoController extends Mock implements VideoPlayerController {}

Widget _host(Widget child) => shadcn.ShadcnApp(
  theme: AppShadcnTheme.light(palette: AppBrandTheme.palette),
  darkTheme: AppShadcnTheme.dark(palette: AppBrandTheme.palette),
  localizationsDelegates: const [
    AppLocalizations.delegate,
    AppUIKitStringsDelegate(),
  ],
  locale: const Locale('ru'),
  supportedLocales: const [Locale('ru')],
  home: AppThemePaletteScope(palette: AppBrandTheme.palette, child: child),
);

void main() {
  setUp(() {
    SplashVideoOverlay.debugResetShownInProcess();
  });

  testWidgets('видео появляется после инициализации контроллера', (
    tester,
  ) async {
    final listeners = <VoidCallback>[];
    var value = const VideoPlayerValue.uninitialized();
    final controller = _MockVideoController();
    when(() => controller.value).thenAnswer((_) => value);
    when(() => controller.playerId).thenReturn(-1);
    when(() => controller.addListener(any())).thenAnswer((invocation) {
      listeners.add(invocation.positionalArguments.first as VoidCallback);
    });
    when(() => controller.removeListener(any())).thenReturn(null);
    when(() => controller.setVolume(any())).thenAnswer((_) async {});
    when(() => controller.setLooping(any())).thenAnswer((_) async {});
    when(() => controller.play()).thenAnswer((_) async {});
    when(() => controller.pause()).thenAnswer((_) async {});
    when(() => controller.dispose()).thenAnswer((_) async {});
    when(() => controller.initialize()).thenAnswer((_) async {
      value = const VideoPlayerValue(
        duration: Duration(seconds: 2),
        size: Size(540, 960),
        isInitialized: true,
      );
      for (final listener in List<VoidCallback>.of(listeners)) {
        listener();
      }
    });

    await tester.pumpWidget(
      _host(
        SplashVideoOverlay(
          forceEnabled: true,
          controllerFactory: () => controller,
          child: const AppText('Приложение'),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byType(VideoPlayer), findsOneWidget);
    final fitted = tester.widget<FittedBox>(find.byType(FittedBox));
    expect(fitted.fit, BoxFit.cover);
    expect(fitted.alignment, Alignment.center);
    expect(find.text('Нажмите, чтобы пропустить'), findsOneWidget);
    expect(find.text('Приложение'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.runAsync(() async {
      await Future<void>.delayed(Duration.zero);
    });
  });

  testWidgets('при skip: true заставка не показывается', (tester) async {
    await tester.pumpWidget(
      _host(
        const SplashVideoOverlay(
          skip: true,
          forceEnabled: true,
          child: AppText('Приложение'),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Приложение'), findsOneWidget);
    expect(find.text('Нажмите, чтобы пропустить'), findsNothing);
    expect(find.byType(VideoPlayer), findsNothing);
  });

  testWidgets('до загрузки настройки (skip: null) показан фон заставки', (
    tester,
  ) async {
    final controller = _MockVideoController();
    await tester.pumpWidget(
      _host(
        SplashVideoOverlay(
          skip: null,
          forceEnabled: true,
          controllerFactory: () => controller,
          child: const AppText('Приложение'),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Нажмите, чтобы пропустить'), findsOneWidget);
    // Видео ещё не запускается до решения настройки.
    verifyNever(() => controller.initialize());
  });

  testWidgets('при системном запрете анимаций видео не запускается', (
    tester,
  ) async {
    final controller = _MockVideoController();
    Widget hostWith(bool? skip) => _host(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: SplashVideoOverlay(
          skip: skip,
          forceEnabled: true,
          controllerFactory: () => controller,
          child: const AppText('Приложение'),
        ),
      ),
    );
    await tester.pumpWidget(hostWith(null));
    await tester.pump();
    await tester.pumpWidget(hostWith(false));
    await tester.pump();
    expect(find.text('Нажмите, чтобы пропустить'), findsNothing);
    expect(find.text('Приложение'), findsOneWidget);
    verifyNever(() => controller.initialize());
  });

  testWidgets('тап закрывает заставку и освобождает контроллер', (
    tester,
  ) async {
    final listeners = <VoidCallback>[];
    final controller = _MockVideoController();
    when(() => controller.value)
        .thenReturn(const VideoPlayerValue.uninitialized());
    when(() => controller.playerId).thenReturn(-1);
    when(() => controller.addListener(any())).thenAnswer((invocation) {
      listeners.add(invocation.positionalArguments.first as VoidCallback);
    });
    when(() => controller.removeListener(any())).thenReturn(null);
    when(() => controller.setVolume(any())).thenAnswer((_) async {});
    when(() => controller.setLooping(any())).thenAnswer((_) async {});
    when(() => controller.play()).thenAnswer((_) async {});
    when(() => controller.pause()).thenAnswer((_) async {});
    when(() => controller.dispose()).thenAnswer((_) async {});
    when(() => controller.initialize()).thenAnswer((_) async {});

    await tester.pumpWidget(
      _host(
        SplashVideoOverlay(
          forceEnabled: true,
          controllerFactory: () => controller,
          child: const AppText('Приложение'),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('Нажмите, чтобы пропустить'));
    await tester.pump();

    expect(find.text('Нажмите, чтобы пропустить'), findsNothing);
    verify(() => controller.dispose()).called(1);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
