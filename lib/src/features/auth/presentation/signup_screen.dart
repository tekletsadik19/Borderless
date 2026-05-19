import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_country_picker_sheet.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_gradient_shell.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_language_selector.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:borderless/src/shared/widgets/app_form_field.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({this.onBackPressed, this.onLoginPressed, super.key});

  static const brandMarkAsset = 'assets/branding/brand_mark.png';

  final VoidCallback? onBackPressed;
  final VoidCallback? onLoginPressed;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  var _residenceCountry = Country.parse('US');
  var _phoneCountry = Country.parse('US');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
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
      ..showSnackBar(const SnackBar(content: Text('Signup details captured.')));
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
                  padding: const EdgeInsets.fromLTRB(24, 88, 24, 116),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight > 204
                          ? constraints.maxHeight - 204
                          : 0,
                    ),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: _SignUpForm(
                          textTheme: textTheme,
                          formKey: _formKey,
                          nameController: _nameController,
                          emailController: _emailController,
                          phoneController: _phoneController,
                          residenceCountry: _residenceCountry,
                          phoneCountry: _phoneCountry,
                          onResidenceCountryPressed: () {
                            _showCountryPicker(
                              title: 'Country of residence',
                              showPhoneCode: false,
                              onSelect: (country) {
                                setState(() {
                                  _residenceCountry = country;
                                });
                              },
                            );
                          },
                          onPhoneCountryPressed: () {
                            _showCountryPicker(
                              title: 'Phone code',
                              showPhoneCode: true,
                              onSelect: (country) {
                                setState(() {
                                  _phoneCountry = country;
                                });
                              },
                            );
                          },
                          onSubmit: _submit,
                          onLoginPressed: widget.onLoginPressed ?? () {},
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

  Future<void> _showCountryPicker({
    required String title,
    required bool showPhoneCode,
    required ValueChanged<Country> onSelect,
  }) {
    return showAuthCountryPicker(
      context: context,
      title: title,
      showPhoneCode: showPhoneCode,
      onSelect: onSelect,
    );
  }
}

class _SignUpForm extends StatelessWidget {
  const _SignUpForm({
    required this.textTheme,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.residenceCountry,
    required this.phoneCountry,
    required this.onResidenceCountryPressed,
    required this.onPhoneCountryPressed,
    required this.onSubmit,
    required this.onLoginPressed,
  });

  final TextTheme textTheme;
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final Country residenceCountry;
  final Country phoneCountry;
  final VoidCallback onResidenceCountryPressed;
  final VoidCallback onPhoneCountryPressed;
  final VoidCallback onSubmit;
  final VoidCallback onLoginPressed;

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
                  SignUpScreen.brandMarkAsset,
                  width: 54,
                  height: 54,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Create your account',
              style: textTheme.headlineMedium?.copyWith(
                fontFamily: AppTheme.buttonFontFamily,
                color: Colors.white,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Start with the essentials. We will verify identity before you move money.',
              style: textTheme.bodyLarge?.copyWith(
                fontFamily: AppTheme.buttonFontFamily,
                color: const Color(0xD9FFFFFF),
                fontWeight: FontWeight.w600,
                height: 1.25,
              ),
            ),
            const SizedBox(height: 22),
            AppTextField(
              controller: nameController,
              label: 'Full legal name',
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
              validator: (value) {
                if ((value ?? '').trim().length < 2) {
                  return 'Enter your full name';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            AppTextField(
              controller: emailController,
              label: 'Email address',
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              validator: (value) {
                final email = (value ?? '').trim();
                if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
                  return 'Enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            AppTextField(
              controller: phoneController,
              label: 'Phone number',
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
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
            const SizedBox(height: 10),
            AppCountryPickerField(
              country: residenceCountry,
              label: 'Country of residence',
              onPressed: onResidenceCountryPressed,
            ),
            const SizedBox(height: 20),
            AppActionButton.primary(
              label: 'Create account',
              onPressed: onSubmit,
            ),
            const SizedBox(height: 18),
            _LoginPrompt(onPressed: onLoginPressed),
          ],
        ),
      ),
    );
  }
}

class _LoginPrompt extends StatelessWidget {
  const _LoginPrompt({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          'Already have an account?',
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
          child: const Text('Log in'),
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
