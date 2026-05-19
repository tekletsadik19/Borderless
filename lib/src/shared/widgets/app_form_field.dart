import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:country_flags/country_flags.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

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
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      obscureText: obscureText,
      validator: validator,
      cursorColor: _fieldTextColor,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        fontFamily: AppTheme.buttonFontFamily,
        color: _fieldTextColor,
        fontWeight: FontWeight.w700,
      ),
      decoration: appFormFieldDecoration(
        context,
        label,
      ).copyWith(prefixIcon: prefixIcon, suffixIcon: suffixIcon),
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
    final textStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontFamily: AppTheme.buttonFontFamily,
      color: _fieldTextColor,
      fontWeight: FontWeight.w700,
    );

    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(_fieldRadius),
          onTap: onPressed,
          child: Ink(
            decoration: appFormFieldBoxDecoration,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
              child: Row(
                children: [
                  AppCountryFlag(countryCode: country.countryCode),
                  const SizedBox(width: 12),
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
                  const SizedBox(width: 12),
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
          width: width,
          height: height,
          shape: RoundedRectangle(radius),
        ),
      ),
    );
  }
}

const _fieldRadius = 24.0;

BoxDecoration get appFormFieldBoxDecoration {
  return BoxDecoration(
    color: _fieldFillColor,
    borderRadius: BorderRadius.circular(_fieldRadius),
  );
}

InputDecoration appFormFieldDecoration(BuildContext context, String label) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(_fieldRadius),
    borderSide: BorderSide.none,
  );

  return InputDecoration(
    hintText: label,
    hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
      fontFamily: AppTheme.buttonFontFamily,
      color: _fieldLabelColor,
      fontWeight: FontWeight.w700,
    ),
    floatingLabelBehavior: FloatingLabelBehavior.never,
    filled: true,
    fillColor: _fieldFillColor,
    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
    errorMaxLines: 2,
    errorStyle: const TextStyle(
      fontFamily: AppTheme.buttonFontFamily,
      color: Color(0xFFFFD0D0),
      fontSize: 12,
      fontWeight: FontWeight.w700,
      height: 1.2,
    ),
    border: border,
    enabledBorder: border,
    focusedBorder: border,
    errorBorder: border,
    focusedErrorBorder: border,
  );
}
