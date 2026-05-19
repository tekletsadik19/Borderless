import 'dart:async';

import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

class AuthVideoShell extends StatefulWidget {
  const AuthVideoShell({required this.child, super.key});

  static const backgroundVideoAsset = 'assets/videos/background_video.mp4';

  final Widget child;

  @override
  State<AuthVideoShell> createState() => _AuthVideoShellState();
}

class _AuthVideoShellState extends State<AuthVideoShell> {
  VideoPlayerController? _videoController;
  var _isVideoReady = false;

  @override
  void initState() {
    super.initState();
    _prepareVideo();
  }

  Future<void> _prepareVideo() async {
    final controller = VideoPlayerController.asset(
      AuthVideoShell.backgroundVideoAsset,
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
            SafeArea(child: widget.child),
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
          colors: [Color(0x4D000000), Color(0x33000000), Color(0xE0061424)],
          stops: [0, 0.42, 1],
        ),
      ),
    );
  }
}
