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

enum AppFormFieldTone { dark, light }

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
    this.tone = AppFormFieldTone.dark,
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
  final AppFormFieldTone tone;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    final colors = _colorsFor(tone);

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
              cursorColor: colors.text,
              style: AppTheme.outfit(
                Theme.of(context).textTheme.bodyLarge,
              ).copyWith(color: colors.text, fontWeight: FontWeight.w500),
              decoration: appFormFieldDecoration(
                context,
                label,
                tone: tone,
              ).copyWith(prefixIcon: prefixIcon, suffixIcon: suffixIcon),
            ),
            if (field.hasError) ...[
              SizedBox(height: 6.h),
              Padding(
                padding: EdgeInsets.only(left: 18.w),
                child: Text(
                  field.errorText ?? '',
                  style: appFormFieldErrorStyle(tone: tone),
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
    this.tone = AppFormFieldTone.dark,
    this.validator,
    super.key,
  });

  final Country? country;
  final String label;
  final bool showPhoneCode;
  final Future<void> Function() onPressed;
  final AppFormFieldTone tone;
  final FormFieldValidator<Country?>? validator;

  @override
  Widget build(BuildContext context) {
    final selectedCountry = country;
    final colors = _colorsFor(tone);
    final textStyle = AppTheme.outfit(Theme.of(context).textTheme.bodyLarge)
        .copyWith(
          color: selectedCountry == null ? colors.label : colors.text,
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
                    decoration: appFormFieldBoxDecoration(tone: tone),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: _fieldHorizontalPadding.w,
                        vertical: _fieldVerticalPadding.h,
                      ),
                      child: Row(
                        children: [
                          if (selectedCountry == null)
                            Icon(
                              Icons.public_rounded,
                              color: colors.text,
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
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: colors.text,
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
                  style: appFormFieldErrorStyle(tone: tone),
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
    this.tone = AppFormFieldTone.dark,
    this.validator,
    super.key,
  });

  final DateTime? value;
  final String label;
  final Future<DateTime?> Function() onPressed;
  final AppFormFieldTone tone;
  final FormFieldValidator<DateTime>? validator;

  @override
  Widget build(BuildContext context) {
    final selectedValue = value;
    final colors = _colorsFor(tone);
    final textStyle = AppTheme.outfit(Theme.of(context).textTheme.bodyLarge)
        .copyWith(
          color: selectedValue == null ? colors.label : colors.text,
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
                    decoration: appFormFieldBoxDecoration(tone: tone),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: _fieldHorizontalPadding.w,
                        vertical: _fieldVerticalPadding.h,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_month_rounded,
                            color: colors.text,
                            size: 22,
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
                          Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: colors.text,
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
                  style: appFormFieldErrorStyle(tone: tone),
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

BoxDecoration appFormFieldBoxDecoration({
  AppFormFieldTone tone = AppFormFieldTone.dark,
}) {
  final colors = _colorsFor(tone);

  return BoxDecoration(
    color: colors.fill,
    borderRadius: BorderRadius.circular(_fieldRadius.r),
  );
}

InputDecoration appFormFieldDecoration(
  BuildContext context,
  String label, {
  AppFormFieldTone tone = AppFormFieldTone.dark,
}) {
  final colors = _colorsFor(tone);
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(_fieldRadius.r),
    borderSide: BorderSide.none,
  );

  return InputDecoration(
    hintText: label,
    hintStyle: AppTheme.outfit(
      Theme.of(context).textTheme.bodyLarge,
    ).copyWith(color: colors.label, fontWeight: FontWeight.w500),
    floatingLabelBehavior: FloatingLabelBehavior.never,
    filled: true,
    fillColor: colors.fill,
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

TextStyle appFormFieldErrorStyle({
  AppFormFieldTone tone = AppFormFieldTone.dark,
}) {
  final colors = _colorsFor(tone);

  return AppTheme.outfit(
    TextStyle(
      color: colors.error,
      fontSize: 12.sp,
      fontWeight: FontWeight.w500,
      height: 1.2,
    ),
  );
}

class _AppFormFieldColors {
  const _AppFormFieldColors({
    required this.text,
    required this.label,
    required this.fill,
    required this.error,
  });

  final Color text;
  final Color label;
  final Color fill;
  final Color error;
}

_AppFormFieldColors _colorsFor(AppFormFieldTone tone) {
  return switch (tone) {
    AppFormFieldTone.dark => const _AppFormFieldColors(
      text: _fieldTextColor,
      label: _fieldLabelColor,
      fill: _fieldFillColor,
      error: Color(0xFFFFD0D0),
    ),
    AppFormFieldTone.light => const _AppFormFieldColors(
      text: Color(0xFF1C3142),
      label: Color(0xFF8FA5B5),
      fill: Color(0xFFEFF2F5),
      error: Color(0xFFD04444),
    ),
  };
}
