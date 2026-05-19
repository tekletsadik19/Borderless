import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_country_picker_sheet.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_gradient_shell.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:borderless/src/shared/widgets/app_form_field.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(24.w, 88.h, 24.w, 116.h),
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
                  width: 54.r,
                  height: 54.r,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 18.h),
            Text(
              'Create your account',
              style: AppTheme.outfit(textTheme.headlineMedium).copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              'Start with the essentials. We will verify identity before you move money.',
              style: AppTheme.outfit(textTheme.bodyLarge).copyWith(
                color: const Color(0xD9FFFFFF),
                fontWeight: FontWeight.w400,
                height: 1.25,
              ),
            ),
            SizedBox(height: 22.h),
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
            SizedBox(height: 10.h),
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
            SizedBox(height: 10.h),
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
            SizedBox(height: 10.h),
            AppCountryPickerField(
              country: residenceCountry,
              label: 'Country of residence',
              onPressed: onResidenceCountryPressed,
            ),
            SizedBox(height: 20.h),
            AppActionButton.primary(
              label: 'Create account',
              onPressed: onSubmit,
            ),
            SizedBox(height: 18.h),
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
