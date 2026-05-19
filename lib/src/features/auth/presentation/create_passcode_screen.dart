import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CreatePasscodeScreen extends StatefulWidget {
  const CreatePasscodeScreen({
    this.onBackPressed,
    this.onPasscodeCreated,
    super.key,
  });

  final VoidCallback? onBackPressed;
  final ValueChanged<String>? onPasscodeCreated;

  @override
  State<CreatePasscodeScreen> createState() => _CreatePasscodeScreenState();
}

class _CreatePasscodeScreenState extends State<CreatePasscodeScreen>
    with TickerProviderStateMixin {
  static const _passcodeLength = 6;

  var _passcode = '';
  var _confirming = false;
  var _firstPasscode = '';
  var _shakeTriggered = false;

  late final AnimationController _shakeController;
  late final Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _shakeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: -10), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -10, end: 10), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 10, end: -8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -8, end: 8), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 8, end: 0), weight: 1),
    ]).animate(CurvedAnimation(parent: _shakeController, curve: Curves.linear));
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _onKeyTap(String digit) {
    if (_passcode.length >= _passcodeLength) return;
    HapticFeedback.lightImpact();
    setState(() {
      _passcode += digit;
    });
    if (_passcode.length == _passcodeLength) {
      _onPasscodeComplete();
    }
  }

  void _onDelete() {
    if (_passcode.isEmpty) return;
    HapticFeedback.lightImpact();
    setState(() {
      _passcode = _passcode.substring(0, _passcode.length - 1);
    });
  }

  void _onPasscodeComplete() {
    if (!_confirming) {
      // Move to confirm step.
      Future.delayed(const Duration(milliseconds: 180), () {
        if (!mounted) return;
        setState(() {
          _firstPasscode = _passcode;
          _passcode = '';
          _confirming = true;
        });
      });
    } else {
      // Validate confirmation.
      Future.delayed(const Duration(milliseconds: 180), () {
        if (!mounted) return;
        if (_passcode == _firstPasscode) {
          HapticFeedback.mediumImpact();
          widget.onPasscodeCreated?.call(_passcode);
        } else {
          HapticFeedback.heavyImpact();
          _shakeController.forward(from: 0);
          setState(() {
            _shakeTriggered = true;
            _passcode = '';
          });
          Future.delayed(const Duration(milliseconds: 520), () {
            if (!mounted) return;
            setState(() => _shakeTriggered = false);
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: _BackButton(
          onPressed:
              widget.onBackPressed ?? () => Navigator.of(context).maybePop(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 0, 24.w, 24.h),
        child: Column(
          children: [
            SizedBox(height: 24.h),

                  // Brand mark (matches OTP — dark navy tint)
                  Image.asset(
                    'assets/branding/brand_mark.png',
                    width: 52.r,
                    height: 52.r,
                    fit: BoxFit.contain,
                    color: const Color(0xFF1C3142),
                  ),

                  SizedBox(height: 32.h),

                  // Title + subtitle
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    switchInCurve: Curves.easeOutCubic,
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.06),
                            end: Offset.zero,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: _confirming
                        ? _HeaderText(
                            key: const ValueKey('confirm'),
                            title: 'Confirm passcode',
                            subtitle: 'Enter your 6-digit passcode again',
                          )
                        : _HeaderText(
                            key: const ValueKey('create'),
                            title: 'Create passcode',
                            subtitle:
                                'Choose a 6-digit code to secure your account',
                          ),
                  ),

                  SizedBox(height: 44.h),

                  // Dot indicators with shake
                  AnimatedBuilder(
                    animation: _shakeAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(_shakeAnimation.value, 0),
                        child: child,
                      );
                    },
                    child: _PasscodeDots(
                      filled: _passcode.length,
                      total: _passcodeLength,
                      hasError: _shakeTriggered,
                    ),
                  ),

                  // Error label
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: _shakeTriggered
                        ? Padding(
                            key: const ValueKey('err'),
                            padding: EdgeInsets.only(top: 14.h),
                            child: Text(
                              'Passcodes don\'t match. Try again.',
                              style: AppTheme.outfit(
                                Theme.of(context).textTheme.bodySmall,
                              ).copyWith(
                                color: const Color(0xFFD04B55),
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0,
                              ),
                            ),
                          )
                        : SizedBox(key: const ValueKey('no-err'), height: 14.h),
                  ),

                  const Spacer(),

                  // Custom keyboard
                  _PasscodeKeyboard(
                    onDigitTap: _onKeyTap,
                    onDelete: _onDelete,
                    canDelete: _passcode.isNotEmpty,
                  ),
          ],
        ),
      ),
    );
  }
}

// ─── Header ──────────────────────────────────────────────────────────────────

class _HeaderText extends StatelessWidget {
  const _HeaderText({
    required this.title,
    required this.subtitle,
    super.key,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTheme.outfit(textTheme.titleLarge).copyWith(
            color: const Color(0xFF172A3A),
            fontWeight: FontWeight.w700,
            fontSize: 26.sp,
            letterSpacing: 0,
            height: 1.1,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: AppTheme.outfit(textTheme.bodyMedium).copyWith(
            color: const Color(0xFF6C7782),
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

// ─── Dot Indicators ──────────────────────────────────────────────────────────

class _PasscodeDots extends StatelessWidget {
  const _PasscodeDots({
    required this.filled,
    required this.total,
    required this.hasError,
  });

  final int filled;
  final int total;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < total; i++) ...[
          _PasscodeDot(
            isFilled: i < filled,
            hasError: hasError,
            index: i,
          ),
          if (i != total - 1) SizedBox(width: 20.w),
        ],
      ],
    );
  }
}

class _PasscodeDot extends StatelessWidget {
  const _PasscodeDot({
    required this.isFilled,
    required this.hasError,
    required this.index,
  });

  final bool isFilled;
  final bool hasError;
  final int index;

  @override
  Widget build(BuildContext context) {
    final color = hasError
        ? const Color(0xFFD04B55)
        : isFilled
        ? AppTheme.cityBlue
        : const Color(0xFFE4E6E8);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutBack,
      width: isFilled ? 18.r : 16.r,
      height: isFilled ? 18.r : 16.r,
      decoration: BoxDecoration(
        color: isFilled ? color : Colors.transparent,
        shape: BoxShape.circle,
        border: isFilled
            ? null
            : Border.all(color: const Color(0xFFBCC5CC), width: 2),
      ),
    );
  }
}

// ─── Custom Keyboard ─────────────────────────────────────────────────────────

class _PasscodeKeyboard extends StatelessWidget {
  const _PasscodeKeyboard({
    required this.onDigitTap,
    required this.onDelete,
    required this.canDelete,
  });

  final ValueChanged<String> onDigitTap;
  final VoidCallback onDelete;
  final bool canDelete;

  static const _digits = [
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
  ];

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 320),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final row in _digits) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: row
                  .map(
                    (digit) => _KeyButton(
                      label: digit,
                      onTap: () => onDigitTap(digit),
                    ),
                  )
                  .toList(),
            ),
            SizedBox(height: 14.h),
          ],
          // Bottom row: empty | 0 | delete
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Biometric placeholder (empty slot)
              SizedBox(width: 88.r, height: 88.r),
              _KeyButton(label: '0', onTap: () => onDigitTap('0')),
              _DeleteButton(onTap: onDelete, enabled: canDelete),
            ],
          ),
        ],
      ),
    );
  }
}

class _KeyButton extends StatefulWidget {
  const _KeyButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_KeyButton> createState() => _KeyButtonState();
}

class _KeyButtonState extends State<_KeyButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      reverseDuration: const Duration(milliseconds: 200),
      value: 1.0,
      lowerBound: 0.88,
      upperBound: 1.0,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _handleTapDown(_) {
    _scaleController.reverse();
  }

  void _handleTapUp() {
    _scaleController.forward();
    widget.onTap();
  }

  void _handleTapCancel() {
    _scaleController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: _handleTapDown,
      onTapUp: (_) => _handleTapUp(),
      onTapCancel: _handleTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: SizedBox(
          width: 88.r,
          height: 88.r,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: Color(0xFFF5F5F6),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                widget.label,
                style: AppTheme.outfit(
                  Theme.of(context).textTheme.headlineSmall,
                ).copyWith(
                  color: const Color(0xFF172A3A),
                  fontWeight: FontWeight.w500,
                  fontSize: 28.sp,
                  letterSpacing: 0,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DeleteButton extends StatefulWidget {
  const _DeleteButton({required this.onTap, required this.enabled});

  final VoidCallback onTap;
  final bool enabled;

  @override
  State<_DeleteButton> createState() => _DeleteButtonState();
}

class _DeleteButtonState extends State<_DeleteButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scaleController;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      reverseDuration: const Duration(milliseconds: 200),
      value: 1.0,
      lowerBound: 0.88,
      upperBound: 1.0,
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: widget.enabled ? (_) => _scaleController.reverse() : null,
      onTapUp: widget.enabled
          ? (_) {
              _scaleController.forward();
              widget.onTap();
            }
          : null,
      onTapCancel: widget.enabled ? () => _scaleController.forward() : null,
      child: ScaleTransition(
        scale: CurvedAnimation(
          parent: _scaleController,
          curve: Curves.easeOutCubic,
        ),
        child: SizedBox(
          width: 88.r,
          height: 88.r,
          child: Center(
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 150),
              opacity: widget.enabled ? 1.0 : 0.3,
              child: Icon(
                Icons.backspace_outlined,
                color: const Color(0xFF6C7782),
                size: 26.r,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Back Button ─────────────────────────────────────────────────────────────

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44.r,
      height: 44.r,
      child: IconButton(
        tooltip: 'Back',
        color: const Color(0xFF223647),
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: onPressed,
      ),
    );
  }
}
