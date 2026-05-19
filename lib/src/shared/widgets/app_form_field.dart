import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:country_flags/country_flags.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const _fieldTextColor = Colors.white;
const _fieldLabelColor = Color(0xCCFFFFFF);
const _fieldFillColor = Color(0x30FFFFFF);
const _fieldHorizontalPadding = 18.0;
const _fieldVerticalPadding = 13.0;

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.controller,
    required this.label,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: (value) => validator?.call(controller.text),
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller,
              keyboardType: keyboardType,
              textInputAction: textInputAction,
              autofillHints: autofillHints,
              obscureText: obscureText,
              onChanged: (_) {
                if (field.hasError) {
                  field.validate();
                }
              },
              cursorColor: _fieldTextColor,
              style: AppTheme.outfit(
                Theme.of(context).textTheme.bodyLarge,
              ).copyWith(color: _fieldTextColor, fontWeight: FontWeight.w500),
              decoration: appFormFieldDecoration(
                context,
                label,
              ).copyWith(prefixIcon: prefixIcon, suffixIcon: suffixIcon),
            ),
            if (field.hasError) ...[
              SizedBox(height: 6.h),
              Padding(
                padding: EdgeInsets.only(left: 18.w),
                child: Text(
                  field.errorText ?? '',
                  style: appFormFieldErrorStyle,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class AppCountryPickerField extends StatelessWidget {
  const AppCountryPickerField({
    required this.country,
    required this.label,
    this.showPhoneCode = false,
    required this.onPressed,
    this.validator,
    super.key,
  });

  final Country? country;
  final String label;
  final bool showPhoneCode;
  final Future<void> Function() onPressed;
  final FormFieldValidator<Country?>? validator;

  @override
  Widget build(BuildContext context) {
    final selectedCountry = country;
    final textStyle = AppTheme.outfit(Theme.of(context).textTheme.bodyLarge)
        .copyWith(
          color: selectedCountry == null ? _fieldLabelColor : _fieldTextColor,
          fontWeight: FontWeight.w500,
        );

    return FormField<Country?>(
      validator: (_) => validator?.call(country),
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              button: true,
              label: label,
              value: selectedCountry?.name,
              child: Material(
                type: MaterialType.transparency,
                color: Colors.transparent,
                elevation: 0,
                shadowColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(_fieldRadius.r),
                child: InkWell(
                  borderRadius: BorderRadius.circular(_fieldRadius.r),
                  onTap: () async {
                    await onPressed();
                    if (!context.mounted || !field.hasError) {
                      return;
                    }

                    field.validate();
                  },
                  child: Ink(
                    decoration: appFormFieldBoxDecoration,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: _fieldHorizontalPadding.w,
                        vertical: _fieldVerticalPadding.h,
                      ),
                      child: Row(
                        children: [
                          if (selectedCountry == null)
                            const Icon(
                              Icons.public_rounded,
                              color: _fieldTextColor,
                              size: 22,
                            )
                          else
                            AppCountryFlag(
                              countryCode: selectedCountry.countryCode,
                            ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Text(
                              selectedCountry == null
                                  ? label
                                  : showPhoneCode
                                  ? '${selectedCountry.name} (+${selectedCountry.phoneCode})'
                                  : selectedCountry.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textStyle,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: _fieldTextColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (field.hasError) ...[
              SizedBox(height: 6.h),
              Padding(
                padding: EdgeInsets.only(left: 18.w),
                child: Text(
                  field.errorText ?? '',
                  style: appFormFieldErrorStyle,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class AppDatePickerField extends StatelessWidget {
  const AppDatePickerField({
    required this.value,
    required this.label,
    required this.onPressed,
    this.validator,
    super.key,
  });

  final DateTime? value;
  final String label;
  final Future<DateTime?> Function() onPressed;
  final FormFieldValidator<DateTime>? validator;

  @override
  Widget build(BuildContext context) {
    final selectedValue = value;
    final textStyle = AppTheme.outfit(Theme.of(context).textTheme.bodyLarge)
        .copyWith(
          color: selectedValue == null ? _fieldLabelColor : _fieldTextColor,
          fontWeight: FontWeight.w500,
        );

    return FormField<DateTime>(
      initialValue: selectedValue,
      validator: validator,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              button: true,
              label: label,
              value: selectedValue == null
                  ? null
                  : _formattedDate(selectedValue),
              child: Material(
                type: MaterialType.transparency,
                color: Colors.transparent,
                elevation: 0,
                shadowColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(_fieldRadius.r),
                child: InkWell(
                  borderRadius: BorderRadius.circular(_fieldRadius.r),
                  onTap: () async {
                    final pickedDate = await onPressed();
                    if (!context.mounted || pickedDate == null) {
                      return;
                    }

                    field.didChange(pickedDate);
                    if (field.hasError) {
                      field.validate();
                    }
                  },
                  child: Ink(
                    decoration: appFormFieldBoxDecoration,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: _fieldHorizontalPadding.w,
                        vertical: _fieldVerticalPadding.h,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_rounded,
                            color: _fieldTextColor,
                            size: 20,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Text(
                              selectedValue == null
                                  ? label
                                  : _formattedDate(selectedValue),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textStyle,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: _fieldTextColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (field.hasError) ...[
              SizedBox(height: 6.h),
              Padding(
                padding: EdgeInsets.only(left: 18.w),
                child: Text(
                  field.errorText ?? '',
                  style: appFormFieldErrorStyle,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class AppCountryFlag extends StatelessWidget {
  const AppCountryFlag({required this.countryCode, this.size = 24, super.key});

  final String countryCode;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CountryFlag.fromCountryCode(
        countryCode.toUpperCase(),
        theme: ImageTheme(width: size.r, height: size.r, shape: const Circle()),
      ),
    );
  }
}

String _formattedDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}

const _fieldRadius = 24.0;

BoxDecoration get appFormFieldBoxDecoration {
  return BoxDecoration(
    color: _fieldFillColor,
    borderRadius: BorderRadius.circular(_fieldRadius.r),
  );
}

InputDecoration appFormFieldDecoration(BuildContext context, String label) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(_fieldRadius.r),
    borderSide: BorderSide.none,
  );

  return InputDecoration(
    hintText: label,
    hintStyle: AppTheme.outfit(
      Theme.of(context).textTheme.bodyLarge,
    ).copyWith(color: _fieldLabelColor, fontWeight: FontWeight.w500),
    floatingLabelBehavior: FloatingLabelBehavior.never,
    filled: true,
    fillColor: _fieldFillColor,
    contentPadding: EdgeInsets.symmetric(
      horizontal: _fieldHorizontalPadding.w,
      vertical: _fieldVerticalPadding.h,
    ),
    errorStyle: const TextStyle(fontSize: 0, height: 0),
    border: border,
    enabledBorder: border,
    focusedBorder: border,
    errorBorder: border,
    focusedErrorBorder: border,
  );
}

TextStyle get appFormFieldErrorStyle {
  return AppTheme.outfit(
    TextStyle(
      color: const Color(0xFFFFD0D0),
      fontSize: 12.sp,
      fontWeight: FontWeight.w500,
      height: 1.2,
    ),
  );
}
