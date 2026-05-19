import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_country_picker_sheet.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_gradient_shell.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_language_selector.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:borderless/src/shared/widgets/app_form_field.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({this.onBackPressed, this.onSignUpPressed, super.key});

  static const brandMarkAsset = 'assets/branding/brand_mark.png';

  final VoidCallback? onBackPressed;
  final VoidCallback? onSignUpPressed;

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
          Positioned(
            top: 16,
            left: 20,
            child: _PlainBackButton(
              tooltip: 'Back',
              onPressed:
                  widget.onBackPressed ??
                  () {
                    Navigator.of(context).maybePop();
                  },
            ),
          ),
          const Positioned(top: 16, right: 20, child: AuthLanguageSelector()),
          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 56, 24, 204),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight > 260
                          ? constraints.maxHeight - 260
                          : 0,
                    ),
                    child: Align(
                      alignment: Alignment.bottomCenter,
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
                  width: 54,
                  height: 54,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Log in',
              style: textTheme.headlineMedium?.copyWith(
                fontFamily: AppTheme.buttonFontFamily,
                color: Colors.white,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Enter your phone number to continue securely.',
              style: textTheme.bodyLarge?.copyWith(
                fontFamily: AppTheme.buttonFontFamily,
                color: const Color(0xD9FFFFFF),
                fontWeight: FontWeight.w600,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 22),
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
            const SizedBox(height: 20),
            AppActionButton.primary(label: 'Continue', onPressed: onSubmit),
            const SizedBox(height: 18),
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
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontFamily: AppTheme.buttonFontFamily,
            color: const Color(0xCCFFFFFF),
            fontWeight: FontWeight.w700,
          ),
        ),
        TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            textStyle: const TextStyle(
              fontFamily: AppTheme.buttonFontFamily,
              fontWeight: FontWeight.w800,
              letterSpacing: 0,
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
      width: 44,
      height: 44,
      child: IconButton(
        tooltip: tooltip,
        color: Colors.white,
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: onPressed,
      ),
    );
  }
}
