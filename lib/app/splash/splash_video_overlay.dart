import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:glfuikit/glfuikit.dart';
import 'package:petdiary/app/theme/splash_theme.dart';
import 'package:petdiary/l10n/app_localizations.dart';
import 'package:video_player/video_player.dart';

/// Видеозаставка поверх холодного старта приложения.
///
/// Видео играет один раз за процесс, без звука; тап в любом месте закрывает
/// заставку. На desktop, в тестах и при ошибке видео сразу показывается
/// [child] без оверлея. [skip] со значением `null` означает, что настройка
/// пропуска ещё читается — оверлей ждёт решения и не мигает.
class SplashVideoOverlay extends StatefulWidget {
  const SplashVideoOverlay({
    super.key,
    required this.child,
    this.skip = false,
    @visibleForTesting this.controllerFactory,
    @visibleForTesting this.forceEnabled,
  });

  final Widget child;

  /// `true` — не показывать заставку; `null` — настройка ещё загружается.
  final bool? skip;

  final VideoPlayerController Function()? controllerFactory;

  /// Принудительно включает/выключает заставку в тестах (игнорирует платформу).
  final bool? forceEnabled;

  /// Сбрасывает флаг «показана за процесс» между widget-тестами.
  @visibleForTesting
  static void debugResetShownInProcess() {
    _SplashVideoOverlayState._shownInProcess = false;
  }

  @override
  State<SplashVideoOverlay> createState() => _SplashVideoOverlayState();
}

class _SplashVideoOverlayState extends State<SplashVideoOverlay> {
  static const String _asset = 'assets/video/splash.mp4';
  static const Duration _maxDuration = Duration(seconds: 8);
  static bool _shownInProcess = false;

  VideoPlayerController? _controller;
  Timer? _fallbackTimer;
  bool _visible = false;
  bool _started = false;
  bool _finished = false;
  bool _disableAnimations = false;

  bool get _supported {
    final override = widget.forceEnabled;
    if (override != null) return override;
    if (kIsWeb) return false;
    if (Platform.environment['FLUTTER_TEST'] == 'true') return false;
    return Platform.isAndroid || Platform.isIOS;
  }

  @override
  void initState() {
    super.initState();
    _maybeStart();
  }

  @override
  void didUpdateWidget(covariant SplashVideoOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.skip != oldWidget.skip) {
      _maybeStart();
    }
  }

  void _maybeStart() {
    if (_started || _finished) return;
    final skip = widget.skip;
    if (skip == null) return;
    if (skip || _disableAnimations || _shownInProcess || !_supported) {
      _finished = true;
      return;
    }
    _started = true;
    _shownInProcess = true;
    _visible = true;
    unawaited(_start());
  }

  Future<void> _start() async {
    final controller =
        widget.controllerFactory?.call() ?? VideoPlayerController.asset(_asset);
    _controller = controller;
    controller.addListener(_onVideoChanged);
    try {
      await controller.initialize();
      if (!mounted || _finished) return;
      await controller.setVolume(0);
      if (!mounted || _finished) return;
      await controller.setLooping(false);
      if (!mounted || _finished) return;
      await controller.play();
      if (!mounted || _finished) return;
      _fallbackTimer = Timer(_maxDuration, _close);
    } catch (_) {
      _close();
    }
  }

  void _onVideoChanged() {
    final controller = _controller;
    if (controller == null) return;
    final value = controller.value;
    if (value.hasError) {
      _close();
      return;
    }
    if (value.isInitialized && value.isCompleted) {
      _close();
    }
  }

  void _close() {
    if (_finished) return;
    _finished = true;
    _fallbackTimer?.cancel();
    _fallbackTimer = null;
    final controller = _controller;
    _controller = null;
    if (controller != null) {
      controller.removeListener(_onVideoChanged);
      unawaited(controller.pause());
      unawaited(controller.dispose());
    }
    if (mounted) {
      setState(() => _visible = false);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _disableAnimations = MediaQuery.disableAnimationsOf(context);
    if (_visible && _disableAnimations) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _close();
      });
    }
  }

  @override
  void dispose() {
    _fallbackTimer?.cancel();
    _fallbackTimer = null;
    final controller = _controller;
    _controller = null;
    if (controller != null) {
      controller.removeListener(_onVideoChanged);
      unawaited(controller.dispose());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final child = widget.child;
    // Пока настройка пропуска ещё читается, показываем фон заставки, а не
    // приложение, чтобы не мигал скелетон Главной перед стартом видео.
    final waiting =
        widget.skip == null && !_finished && !_started && _supported;
    if (!_visible && !waiting) return child;
    final l10n = AppLocalizations.of(context);
    final controller = _controller;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSplashTheme.overlayStyle,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ExcludeSemantics(excluding: _visible || waiting, child: child),
          Positioned.fill(
            child: AppTapRegion(
              semanticLabel: l10n.splashSkip,
              onTap: _close,
              child: AppBox(
                color: AppSplashTheme.background,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (controller != null)
                      ValueListenableBuilder<VideoPlayerValue>(
                        valueListenable: controller,
                        builder: (context, value, _) {
                          if (!value.isInitialized || value.size.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return SizedBox.expand(
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: SizedBox(
                                width: value.size.width,
                                height: value.size.height,
                                child: VideoPlayer(controller),
                              ),
                            ),
                          );
                        },
                      ),
                    Positioned(
                      left: AppSpacing.md,
                      right: AppSpacing.md,
                      bottom: AppSpacing.xl,
                      child: ExcludeSemantics(
                        child: AppText(
                          l10n.splashSkip,
                          textAlign: TextAlign.center,
                          style: AppTheme.of(context).textTheme.bodySmall
                              .copyWith(color: AppSplashTheme.hintColor),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
