import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/app/localization/app_locale.dart';
import 'package:flutter/material.dart';

class AuthLanguageSelector extends StatefulWidget {
  const AuthLanguageSelector({super.key});

  @override
  State<AuthLanguageSelector> createState() => _AuthLanguageSelectorState();
}

class _AuthLanguageSelectorState extends State<AuthLanguageSelector> {
  var _selectedLanguageCode = AppLocale.fallback.toUpperCase();

  static const _languageOptions = <_LanguageOption>[
    _LanguageOption(code: 'EN', label: 'English'),
    _LanguageOption(code: 'PT', label: 'Portuguese'),
    _LanguageOption(code: 'ES', label: 'Spanish'),
  ];

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      initialValue: _selectedLanguageCode,
      tooltip: 'Change language',
      onSelected: (code) {
        setState(() {
          _selectedLanguageCode = code;
        });
      },
      color: const Color(0xF5FFFFFF),
      surfaceTintColor: Colors.transparent,
      position: PopupMenuPosition.under,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      itemBuilder: (context) {
        return [
          for (final option in _languageOptions)
            PopupMenuItem<String>(
              value: option.code,
              child: Text(
                option.label,
                style: const TextStyle(fontFamily: AppTheme.buttonFontFamily),
              ),
            ),
        ];
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0x2EFFFFFF),
          border: Border.all(color: const Color(0x66FFFFFF)),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.language, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                _selectedLanguageCode,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontFamily: AppTheme.buttonFontFamily,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 2),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Colors.white,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageOption {
  const _LanguageOption({required this.code, required this.label});

  final String code;
  final String label;
}
