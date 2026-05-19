import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum AuthOtpFlow { login, signup }

class AuthOtpArgs {
  const AuthOtpArgs({required this.flow, required this.destination});

  final AuthOtpFlow flow;
  final String destination;

  String get title {
    return switch (flow) {
      AuthOtpFlow.login => 'Enter verification code',
      AuthOtpFlow.signup => 'Verify your phone',
    };
  }

  String get subtitle {
    return 'We sent a 6-digit code to $destination.';
  }
}

class OtpScreen extends StatefulWidget {
  const OtpScreen({
    required this.args,
    this.onBackPressed,
    this.onVerified,
    super.key,
  });

  final AuthOtpArgs args;
  final VoidCallback? onBackPressed;
  final VoidCallback? onVerified;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _otpLength = 6;

  var _code = '';
  var _showError = false;

  void _handleCodeChanged(String value) {
    setState(() {
      _code = value;
      if (_code.length == _otpLength) {
        _showError = false;
      }
    });
  }

  void _verify() {
    if (_code.length != _otpLength) {
      setState(() {
        _showError = true;
      });
      return;
    }

    final onVerified = widget.onVerified;
    if (onVerified != null) {
      onVerified();
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Code verified.')));
  }

  void _resendCode() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('New code sent.')));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: _OtpBackButton(
          onPressed:
              widget.onBackPressed ?? () => Navigator.of(context).maybePop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 28.h),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight:
                MediaQuery.sizeOf(context).height -
                MediaQuery.paddingOf(context).vertical -
                kToolbarHeight -
                56.h,
          ),
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Image.asset(
                      'assets/branding/brand_mark.png',
                      width: 52.r,
                      height: 52.r,
                      fit: BoxFit.contain,
                      color: const Color(0xFF1C3142),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  Text(
                    widget.args.title,
                    style: AppTheme.outfit(textTheme.titleLarge).copyWith(
                      color: const Color(0xFF172A3A),
                      fontWeight: FontWeight.w700,
                      height: 1.05,
                      letterSpacing: 0,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    widget.args.subtitle,
                    style: AppTheme.outfit(textTheme.bodyMedium).copyWith(
                      color: const Color(0xFF6C7782),
                      fontWeight: FontWeight.w400,
                      height: 1.35,
                      letterSpacing: 0,
                    ),
                  ),
                  SizedBox(height: 34.h),
                  _OtpCodeInput(
                    length: _otpLength,
                    hasError: _showError,
                    onChanged: _handleCodeChanged,
                    onSubmitted: _verify,
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 160),
                    child: _showError
                        ? Padding(
                            key: const ValueKey('otp-error'),
                            padding: EdgeInsets.only(top: 10.h, left: 2.w),
                            child: Text(
                              'Enter the 6-digit code',
                              style: AppTheme.outfit(
                                textTheme.bodySmall,
                              ).copyWith(
                                color: const Color(0xFFD04B55),
                                fontWeight: FontWeight.w500,
                                height: 1.2,
                              ),
                            ),
                          )
                        : SizedBox(
                            key: const ValueKey('no-otp-error'),
                            height: 24.h,
                          ),
                  ),
                  SizedBox(height: 16.h),
                  AppActionButton.primary(label: 'Verify', onPressed: _verify),
                  SizedBox(height: 20.h),
                  _ResendCodeButton(onPressed: _resendCode),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpCodeInput extends StatefulWidget {
  const _OtpCodeInput({
    required this.length,
    required this.hasError,
    required this.onChanged,
    required this.onSubmitted,
  });

  final int length;
  final bool hasError;
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmitted;

  @override
  State<_OtpCodeInput> createState() => _OtpCodeInputState();
}

class _OtpCodeInputState extends State<_OtpCodeInput> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChanged);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChanged() {
    setState(() {});
  }

  void _requestFocus() {
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final code = _controller.text;

    return Semantics(
      textField: true,
      label: 'Verification code',
      value: code,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _requestFocus,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Row(
              children: [
                for (var index = 0; index < widget.length; index++) ...[
                  Expanded(
                    child: _OtpDigitBox(
                      digit: index < code.length ? code[index] : '',
                      isActive: _focusNode.hasFocus && index == code.length,
                      hasError: widget.hasError,
                    ),
                  ),
                  if (index != widget.length - 1) SizedBox(width: 5.w),
                ],
              ],
            ),
            Positioned.fill(
              child: Opacity(
                opacity: 0.01,
                child: TextField(
                  key: const ValueKey('otp-code-field'),
                  controller: _controller,
                  focusNode: _focusNode,
                  autofocus: true,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(widget.length),
                  ],
                  cursorColor: Colors.transparent,
                  enableInteractiveSelection: false,
                  style: const TextStyle(color: Colors.transparent),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    counterText: '',
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (value) {
                    setState(() {});
                    widget.onChanged(value);
                  },
                  onSubmitted: (_) => widget.onSubmitted(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OtpDigitBox extends StatefulWidget {
  const _OtpDigitBox({
    required this.digit,
    required this.isActive,
    required this.hasError,
  });

  final String digit;
  final bool isActive;
  final bool hasError;

  @override
  State<_OtpDigitBox> createState() => _OtpDigitBoxState();
}

class _OtpDigitBoxState extends State<_OtpDigitBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _cursor;

  @override
  void initState() {
    super.initState();
    _cursor = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 530),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _cursor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOutCubic,
      height: 58.h,
      decoration: BoxDecoration(
        color: widget.digit.isEmpty
            ? const Color(0xFFF5F5F6)
            : const Color(0xFFECECEE),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Center(
        child: widget.isActive && widget.digit.isEmpty
            ? AnimatedBuilder(
                animation: _cursor,
                builder: (context, _) => Opacity(
                  opacity: _cursor.value,
                  child: Container(
                    width: 1.5.w,
                    height: 22.h,
                    decoration: BoxDecoration(
                      color: AppTheme.cityBlue,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              )
            : Text(
                widget.digit,
                style: AppTheme.outfit(
                  Theme.of(context).textTheme.titleLarge,
                ).copyWith(
                  color: const Color(0xFF182E3F),
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w600,
                  height: 1,
                  letterSpacing: 0,
                ),
              ),
      ),
    );
  }
}

class _OtpBackButton extends StatelessWidget {
  const _OtpBackButton({required this.onPressed});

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

class _ResendCodeButton extends StatelessWidget {
  const _ResendCodeButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFF45677F),
          textStyle: AppTheme.outfit(
            Theme.of(context).textTheme.bodyMedium,
          ).copyWith(fontWeight: FontWeight.w600, letterSpacing: 0),
        ),
        child: const Text('Resend code'),
      ),
    );
  }
}
