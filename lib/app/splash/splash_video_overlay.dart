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
/// [child] без оверлея.
class SplashVideoOverlay extends StatefulWidget {
  const SplashVideoOverlay({super.key, required this.child});

  final Widget child;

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
  bool _finished = false;

  bool get _supported {
    if (kIsWeb) return false;
    if (Platform.environment['FLUTTER_TEST'] == 'true') return false;
    return Platform.isAndroid || Platform.isIOS;
  }

  @override
  void initState() {
    super.initState();
    if (_shownInProcess || !_supported) {
      _finished = true;
      return;
    }
    _shownInProcess = true;
    _visible = true;
    unawaited(_start());
  }

  Future<void> _start() async {
    final controller = VideoPlayerController.asset(_asset);
    _controller = controller;
    try {
      await controller.initialize();
      if (!mounted || _finished) return;
      await controller.setVolume(0);
      await controller.setLooping(false);
      controller.addListener(_onVideoChanged);
      await controller.play();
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
    if (_visible && MediaQuery.disableAnimationsOf(context)) {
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
    if (!_visible) return child;
    final l10n = AppLocalizations.of(context);
    final controller = _controller;
    final initialized = controller != null && controller.value.isInitialized;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppSplashTheme.overlayStyle,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ExcludeSemantics(excluding: _visible, child: child),
          Positioned.fill(
            child: AppTapRegion(
              semanticLabel: l10n.splashSkip,
              onTap: _close,
              child: AppBox(
                color: AppSplashTheme.background,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (initialized)
                      SizedBox.expand(
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: SizedBox(
                            width: controller.value.size.width,
                            height: controller.value.size.height,
                            child: VideoPlayer(controller),
                          ),
                        ),
                      ),
                    Positioned(
                      left: AppSpacing.md,
                      right: AppSpacing.md,
                      bottom: AppSpacing.xl,
                      child: AppText(
                        l10n.splashSkip,
                        textAlign: TextAlign.center,
                        style: AppTheme.of(context).textTheme.bodySmall
                            .copyWith(color: AppSplashTheme.hintColor),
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
