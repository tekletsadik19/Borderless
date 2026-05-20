import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/auth/presentation/otp_screen.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_country_picker_sheet.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_date_picker_sheet.dart';
import 'package:borderless/src/features/auth/presentation/widgets/auth_gradient_shell.dart';
import 'package:borderless/src/shared/widgets/app_action_button.dart';
import 'package:borderless/src/shared/widgets/app_form_field.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({
    this.onBackPressed,
    this.onLoginPressed,
    this.onOtpRequested,
    super.key,
  });

  static const brandMarkAsset = 'assets/branding/brand_mark.png';

  final VoidCallback? onBackPressed;
  final VoidCallback? onLoginPressed;
  final ValueChanged<AuthOtpArgs>? onOtpRequested;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  DateTime? _dateOfBirth;
  Country? _residenceCountry;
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

    final phone = '+${_phoneCountry.phoneCode} ${_phoneController.text.trim()}';
    final onOtpRequested = widget.onOtpRequested;
    if (onOtpRequested != null) {
      onOtpRequested(AuthOtpArgs(flow: AuthOtpFlow.signup, destination: phone));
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
      isLight: true,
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
                          dateOfBirth: _dateOfBirth,
                          residenceCountry: _residenceCountry,
                          phoneCountry: _phoneCountry,
                          onDateOfBirthPressed: _showBirthDatePicker,
                          onResidenceCountryPressed: () {
                            return _showCountryPicker(
                              title: 'Country of residence',
                              showPhoneCode: false,
                              selectedCountryCode:
                                  _residenceCountry?.countryCode,
                              onSelect: (country) {
                                setState(() {
                                  _residenceCountry = country;
                                });
                              },
                            );
                          },
                          onPhoneCountryPressed: () {
                            _showCountryPicker(
                              title: 'Country code',
                              showPhoneCode: true,
                              selectedCountryCode: _phoneCountry.countryCode,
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
              color: const Color(0xFF1C3142),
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
    String? selectedCountryCode,
    required ValueChanged<Country> onSelect,
  }) {
    return showAuthCountryPicker(
      context: context,
      title: title,
      showPhoneCode: showPhoneCode,
      selectedCountryCode: selectedCountryCode,
      onSelect: onSelect,
    );
  }

  Future<DateTime?> _showBirthDatePicker() async {
    final pickedDate = await showAuthDatePicker(
      context: context,
      selectedDate: _dateOfBirth,
      firstDate: DateTime(1900),
      lastDate: _latestAdultBirthDate(),
    );
    if (!mounted || pickedDate == null) {
      return null;
    }

    setState(() {
      _dateOfBirth = pickedDate;
    });
    return pickedDate;
  }
}

class _SignUpForm extends StatelessWidget {
  const _SignUpForm({
    required this.textTheme,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
    required this.dateOfBirth,
    required this.residenceCountry,
    required this.phoneCountry,
    required this.onDateOfBirthPressed,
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
  final DateTime? dateOfBirth;
  final Country? residenceCountry;
  final Country phoneCountry;
  final Future<DateTime?> Function() onDateOfBirthPressed;
  final Future<void> Function() onResidenceCountryPressed;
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
              child: Image.asset(
                SignUpScreen.brandMarkAsset,
                width: 52.r,
                height: 52.r,
                fit: BoxFit.contain,
                color: const Color(0xFF1C3142),
              ),
            ),
            SizedBox(height: 32.h),
            Text(
              'Create your account',
              style: AppTheme.outfit(textTheme.headlineMedium).copyWith(
                color: const Color(0xFF1C3142),
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              'Start with the essentials. We will verify identity before you move money.',
              style: AppTheme.outfit(textTheme.bodyLarge).copyWith(
                color: const Color(0xFF5A7A90),
                fontWeight: FontWeight.w400,
                height: 1.25,
              ),
            ),
            SizedBox(height: 22.h),
            AppTextField(
              controller: nameController,
              label: 'Full legal name',
              tone: AppFormFieldTone.light,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
              validator: (value) {
                if ((value ?? '').trim().length < 2) {
                  return 'Enter your full name';
                }
                return null;
              },
            ),
            SizedBox(height: 7.h),
            AppTextField(
              controller: emailController,
              label: 'Email address',
              tone: AppFormFieldTone.light,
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
            SizedBox(height: 7.h),
            AppTextField(
              controller: phoneController,
              label: 'Phone number',
              tone: AppFormFieldTone.light,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.telephoneNumber],
              prefixIcon: AuthPhoneCodePrefix(
                country: phoneCountry,
                onPressed: onPhoneCountryPressed,
                foregroundColor: const Color(0xFF1C3142),
              ),
              validator: (value) {
                final phone = (value ?? '').replaceAll(RegExp(r'\D'), '');
                if (phone.length < 7) {
                  return 'Enter a valid phone number';
                }
                return null;
              },
            ),
            SizedBox(height: 7.h),
            AppCountryPickerField(
              country: residenceCountry,
              label: 'Country of residence',
              tone: AppFormFieldTone.light,
              onPressed: onResidenceCountryPressed,
              validator: (value) {
                if (value == null) {
                  return 'Select your country of residence';
                }
                return null;
              },
            ),
            SizedBox(height: 7.h),
            AppDatePickerField(
              value: dateOfBirth,
              label: 'Date of birth',
              tone: AppFormFieldTone.light,
              onPressed: onDateOfBirthPressed,
              validator: (value) {
                if (value == null) {
                  return 'Select your date of birth';
                }
                if (value.isAfter(_latestAdultBirthDate())) {
                  return 'You must be at least 18';
                }
                return null;
              },
            ),
            SizedBox(height: 16.h),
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
                color: const Color(0xFF7E97A9),
                fontWeight: FontWeight.w500,
              ),
        ),
        TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            foregroundColor: AppTheme.cityBlue,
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
  const _PlainBackButton({
    required this.tooltip,
    required this.onPressed,
    required this.color,
  });

  final String tooltip;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44.r,
      height: 44.r,
      child: IconButton(
        tooltip: tooltip,
        color: color,
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: onPressed,
      ),
    );
  }
}

DateTime _latestAdultBirthDate() {
  final today = DateTime.now();
  return DateTime(today.year - 18, today.month, today.day);
}
