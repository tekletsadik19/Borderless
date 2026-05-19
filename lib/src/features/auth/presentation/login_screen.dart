import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/auth/presentation/otp_screen.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_country_picker_sheet.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_gradient_shell.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:borderless/src/shared/widgets/app_form_field.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    this.onBackPressed,
    this.onSignUpPressed,
    this.onOtpRequested,
    super.key,
  });

  static const brandMarkAsset = 'assets/branding/brand_mark.png';

  final VoidCallback? onBackPressed;
  final VoidCallback? onSignUpPressed;
  final ValueChanged<AuthOtpArgs>? onOtpRequested;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  var _phoneCountry = Country.parse('US');

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    final isFormValid = _formKey.currentState?.validate() ?? false;
    if (!isFormValid) {
      return;
    }

    final phone = '+${_phoneCountry.phoneCode} ${_phoneController.text.trim()}';
    final onOtpRequested = widget.onOtpRequested;
    if (onOtpRequested != null) {
      onOtpRequested(AuthOtpArgs(flow: AuthOtpFlow.login, destination: phone));
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Verification code sent.')));
  }

  Future<void> _showPhoneCountryPicker() {
    return showAuthCountryPicker(
      context: context,
      title: 'Phone code',
      showPhoneCode: true,
      onSelect: (country) {
        setState(() {
          _phoneCountry = country;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AuthGradientShell(
      child: Stack(
        children: [
          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(24.w, 96.h, 24.w, 80.h),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight > 176
                          ? constraints.maxHeight - 176
                          : 0,
                    ),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: _LoginForm(
                          textTheme: textTheme,
                          formKey: _formKey,
                          phoneController: _phoneController,
                          phoneCountry: _phoneCountry,
                          onPhoneCountryPressed: _showPhoneCountryPicker,
                          onSubmit: _submit,
                          onSignUpPressed: widget.onSignUpPressed ?? () {},
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            top: 16,
            left: 8,
            child: _PlainBackButton(
              tooltip: 'Back',
              onPressed:
                  widget.onBackPressed ??
                  () {
                    Navigator.of(context).maybePop();
                  },
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({
    required this.textTheme,
    required this.formKey,
    required this.phoneController,
    required this.phoneCountry,
    required this.onPhoneCountryPressed,
    required this.onSubmit,
    required this.onSignUpPressed,
  });

  final TextTheme textTheme;
  final GlobalKey<FormState> formKey;
  final TextEditingController phoneController;
  final Country phoneCountry;
  final VoidCallback onPhoneCountryPressed;
  final VoidCallback onSubmit;
  final VoidCallback onSignUpPressed;

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.disabled,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Transform.translate(
                offset: const Offset(-8, 0),
                child: Image.asset(
                  LoginScreen.brandMarkAsset,
                  width: 54.r,
                  height: 54.r,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 18.h),
            Text(
              'Log in',
              style: AppTheme.outfit(textTheme.headlineMedium).copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                height: 1,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              'Enter your phone number to continue securely.',
              style: AppTheme.outfit(textTheme.bodyLarge).copyWith(
                color: const Color(0xD9FFFFFF),
                fontWeight: FontWeight.w400,
                height: 1.25,
              ),
            ),
            SizedBox(height: 22.h),
            AppTextField(
              controller: phoneController,
              label: 'Phone number',
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.telephoneNumber],
              prefixIcon: AuthPhoneCodePrefix(
                country: phoneCountry,
                onPressed: onPhoneCountryPressed,
              ),
              validator: (value) {
                final phone = (value ?? '').replaceAll(RegExp(r'\D'), '');
                if (phone.length < 7) {
                  return 'Enter a valid phone number';
                }
                return null;
              },
            ),
            SizedBox(height: 16.h),
            AppActionButton.primary(label: 'Continue', onPressed: onSubmit),
            SizedBox(height: 18.h),
            _SignUpPrompt(onPressed: onSignUpPressed),
          ],
        ),
      ),
    );
  }
}

class _SignUpPrompt extends StatelessWidget {
  const _SignUpPrompt({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'Need an account?',
          style: AppTheme.outfit(Theme.of(context).textTheme.bodyMedium)
              .copyWith(
                color: const Color(0xCCFFFFFF),
                fontWeight: FontWeight.w500,
              ),
        ),
        TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            textStyle: AppTheme.outfit(
              const TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0),
            ),
          ),
          child: const Text('Sign up'),
        ),
      ],
    );
  }
}

class _PlainBackButton extends StatelessWidget {
  const _PlainBackButton({required this.tooltip, required this.onPressed});

  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44.r,
      height: 44.r,
      child: IconButton(
        tooltip: tooltip,
        color: Colors.white,
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: onPressed,
      ),
    );
  }
}
