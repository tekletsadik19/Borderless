import 'dart:async';

import 'package:borderless/src/app/localization/app_locale.dart';
import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

class AuthOptionsScreen extends StatefulWidget {
  const AuthOptionsScreen({
    this.onLoginPressed,
    this.onSignUpPressed,
    super.key,
  });

  static const backgroundVideoAsset = 'assets/videos/background_video.mp4';
  static const brandMarkAsset = 'assets/branding/brand_mark.png';

  final VoidCallback? onLoginPressed;
  final VoidCallback? onSignUpPressed;

  @override
  State<AuthOptionsScreen> createState() => _AuthOptionsScreenState();
}

class _AuthOptionsScreenState extends State<AuthOptionsScreen> {
  VideoPlayerController? _videoController;
  var _isVideoReady = false;
  var _selectedLanguageCode = AppLocale.fallback.toUpperCase();

  static const _languageOptions = <_LanguageOption>[
    _LanguageOption(code: 'EN', label: 'English'),
    _LanguageOption(code: 'PT', label: 'Portuguese'),
    _LanguageOption(code: 'ES', label: 'Spanish'),
  ];

  @override
  void initState() {
    super.initState();
    _prepareVideo();
  }

  Future<void> _prepareVideo() async {
    final controller = VideoPlayerController.asset(
      AuthOptionsScreen.backgroundVideoAsset,
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );
    _videoController = controller;

    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      await controller.play();

      if (!mounted) {
        return;
      }

      setState(() {
        _isVideoReady = true;
      });
    } catch (_) {
      await _disposeVideoController(controller);

      if (!mounted) {
        return;
      }

      setState(() {
        if (identical(_videoController, controller)) {
          _videoController = null;
        }
        _isVideoReady = false;
      });
    }
  }

  Future<void> _disposeVideoController(VideoPlayerController controller) async {
    try {
      await controller.dispose();
    } catch (_) {
      // The platform video implementation may be unavailable in widget tests.
    }
  }

  @override
  void dispose() {
    final controller = _videoController;
    if (controller != null) {
      unawaited(_disposeVideoController(controller));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          children: [
            const Positioned.fill(child: _FallbackBackdrop()),
            Positioned.fill(
              child: _VideoBackdrop(
                controller: _videoController,
                isReady: _isVideoReady,
              ),
            ),
            const Positioned.fill(child: _VideoScrim()),
            SafeArea(
              child: Stack(
                children: [
                  Positioned(
                    top: 16,
                    right: 20,
                    child: _LanguageSelector(
                      selectedCode: _selectedLanguageCode,
                      options: _languageOptions,
                      onSelected: (code) {
                        setState(() {
                          _selectedLanguageCode = code;
                        });
                      },
                    ),
                  ),
                  Positioned.fill(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(24, 96, 24, 32),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight > 128
                                  ? constraints.maxHeight - 128
                                  : 0,
                            ),
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 420,
                                ),
                                child: _AuthContent(
                                  textTheme: textTheme,
                                  onLoginPressed:
                                      widget.onLoginPressed ?? () {},
                                  onSignUpPressed:
                                      widget.onSignUpPressed ?? () {},
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoBackdrop extends StatelessWidget {
  const _VideoBackdrop({required this.controller, required this.isReady});

  final VideoPlayerController? controller;
  final bool isReady;

  @override
  Widget build(BuildContext context) {
    final controller = this.controller;
    final videoSize = controller?.value.size ?? Size.zero;
    final shouldShowVideo =
        isReady &&
        controller != null &&
        controller.value.isInitialized &&
        videoSize.width > 0 &&
        videoSize.height > 0;

    return AnimatedOpacity(
      opacity: shouldShowVideo ? 1 : 0,
      duration: const Duration(milliseconds: 420),
      child: shouldShowVideo
          ? FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: videoSize.width,
                height: videoSize.height,
                child: VideoPlayer(controller),
              ),
            )
          : const SizedBox.expand(),
    );
  }
}

class _FallbackBackdrop extends StatelessWidget {
  const _FallbackBackdrop();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF7BC7EA), AppTheme.cityBlue, Color(0xFF265C8A)],
          stops: [0, 0.46, 1],
        ),
      ),
    );
  }
}

class _VideoScrim extends StatelessWidget {
  const _VideoScrim();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x33000000), Color(0x24000000), Color(0xCC061424)],
          stops: [0, 0.48, 1],
        ),
      ),
    );
  }
}

class _LanguageSelector extends StatelessWidget {
  const _LanguageSelector({
    required this.selectedCode,
    required this.options,
    required this.onSelected,
  });

  final String selectedCode;
  final List<_LanguageOption> options;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      initialValue: selectedCode,
      tooltip: 'Change language',
      onSelected: onSelected,
      color: const Color(0xF5FFFFFF),
      surfaceTintColor: Colors.transparent,
      position: PopupMenuPosition.under,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      itemBuilder: (context) {
        return [
          for (final option in options)
            PopupMenuItem<String>(
              value: option.code,
              child: Text(option.label),
            ),
        ];
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0x2EFFFFFF),
          border: Border.all(color: const Color(0x66FFFFFF)),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.language, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                selectedCode,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 2),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Colors.white,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthContent extends StatelessWidget {
  const _AuthContent({
    required this.textTheme,
    required this.onLoginPressed,
    required this.onSignUpPressed,
  });

  final TextTheme textTheme;
  final VoidCallback onLoginPressed;
  final VoidCallback onSignUpPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Transform.translate(
            offset: const Offset(-8, 0),
            child: Image.asset(
              AuthOptionsScreen.brandMarkAsset,
              width: 72,
              height: 72,
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Borderless',
          style: textTheme.displaySmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            height: 0.98,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Move money with confidence, wherever life takes you.',
          style: textTheme.titleMedium?.copyWith(
            color: const Color(0xE6FFFFFF),
            fontWeight: FontWeight.w500,
            height: 1.25,
          ),
        ),
        const SizedBox(height: 34),
        AppActionButton.primary(label: 'Log in', onPressed: onLoginPressed),
        const SizedBox(height: 14),
        AppActionButton.secondary(label: 'Sign up', onPressed: onSignUpPressed),
      ],
    );
  }
}

class _LanguageOption {
  const _LanguageOption({required this.code, required this.label});

  final String code;
  final String label;
}
