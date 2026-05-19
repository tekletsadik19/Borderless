import 'package:borderless/src/features/auth/presentation/widgets/auth_language_selector.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_video_shell.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:flutter/material.dart';

class AuthOptionsScreen extends StatelessWidget {
  const AuthOptionsScreen({
    this.onLoginPressed,
    this.onSignUpPressed,
    super.key,
  });

  static const brandMarkAsset = 'assets/branding/brand_mark.png';

  final VoidCallback? onLoginPressed;
  final VoidCallback? onSignUpPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AuthVideoShell(
      child: Stack(
        children: [
          const Positioned(top: 16, right: 20, child: AuthLanguageSelector()),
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
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: _AuthContent(
                          textTheme: textTheme,
                          onLoginPressed: onLoginPressed ?? () {},
                          onSignUpPressed: onSignUpPressed ?? () {},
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
