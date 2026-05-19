import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:country_flags/country_flags.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const _fieldTextColor = Colors.white;
const _fieldLabelColor = Color(0xCCFFFFFF);
const _fieldFillColor = Color(0x30FFFFFF);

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
    super.key,
  });

  final Country country;
  final String label;
  final bool showPhoneCode;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final textStyle = AppTheme.outfit(
      Theme.of(context).textTheme.bodyLarge,
    ).copyWith(color: _fieldTextColor, fontWeight: FontWeight.w500);

    return Semantics(
      button: true,
      label: label,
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
          onTap: onPressed,
          child: Ink(
            decoration: appFormFieldBoxDecoration,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 17.h),
              child: Row(
                children: [
                  AppCountryFlag(countryCode: country.countryCode),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      showPhoneCode
                          ? '${country.name} (+${country.phoneCode})'
                          : country.name,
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
    );
  }
}

class AppCountryFlag extends StatelessWidget {
  const AppCountryFlag({
    required this.countryCode,
    this.width = 28,
    this.height = 20,
    this.radius = 3,
    super.key,
  });

  final String countryCode;
  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CountryFlag.fromCountryCode(
        countryCode.toUpperCase(),
        theme: ImageTheme(
          width: width.w,
          height: height.h,
          shape: RoundedRectangle(radius.r),
        ),
      ),
    );
  }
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
    contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 17.h),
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
