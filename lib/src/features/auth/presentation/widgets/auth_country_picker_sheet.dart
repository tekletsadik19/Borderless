import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/shared/widgets/app_form_field.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> showAuthCountryPicker({
  required BuildContext context,
  required String title,
  required bool showPhoneCode,
  String? selectedCountryCode,
  required ValueChanged<Country> onSelect,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return AuthCountryPickerSheet(
        title: title,
        showPhoneCode: showPhoneCode,
        selectedCountryCode: selectedCountryCode,
        onSelect: onSelect,
      );
    },
  );
}

class AuthCountryPickerSheet extends StatefulWidget {
  const AuthCountryPickerSheet({
    required this.title,
    required this.showPhoneCode,
    this.selectedCountryCode,
    required this.onSelect,
    super.key,
  });

  final String title;
  final bool showPhoneCode;
  final String? selectedCountryCode;
  final ValueChanged<Country> onSelect;

  @override
  State<AuthCountryPickerSheet> createState() => _AuthCountryPickerSheetState();
}

class _AuthCountryPickerSheetState extends State<AuthCountryPickerSheet> {
  final _searchController = TextEditingController();
  late final List<Country> _countries;

  static const _favoriteCountryCodes = ['US', 'BR', 'PT', 'GB'];

  @override
  void initState() {
    super.initState();
    _countries = _dedupeCountries(CountryService().getAll());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Country> _dedupeCountries(List<Country> countries) {
    final seen = <String>{};
    return [
      for (final country in countries)
        if (seen.add(country.countryCode)) country,
    ];
  }

  List<Country> _filteredCountries(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final filtered = query.isEmpty
        ? _countries
        : _countries.where((country) {
            final normalizedPhoneCode = query.replaceAll('+', '');
            final translatedName = country.getTranslatedName(context);

            return country.name.toLowerCase().contains(query) ||
                (translatedName?.toLowerCase().contains(query) ?? false) ||
                country.countryCode.toLowerCase().contains(query) ||
                country.phoneCode.contains(normalizedPhoneCode);
          }).toList();

    filtered.sort((a, b) {
      final aFavorite = _favoriteCountryCodes.contains(a.countryCode);
      final bFavorite = _favoriteCountryCodes.contains(b.countryCode);

      if (aFavorite != bFavorite) {
        return aFavorite ? -1 : 1;
      }

      return a.name.compareTo(b.name);
    });

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final height = mediaQuery.size.height * 0.74;
    final textStyle = AppTheme.outfit(
      TextStyle(
        color: const Color(0xFF1C3142),
        fontWeight: FontWeight.w500,
        fontSize: 16.sp,
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Color(0xFFF7FAFC), Color(0xFFEFF4F8)],
            stops: [0, 0.55, 1],
          ),
        ),
        child: SizedBox(
          height: height,
          child: Column(
            children: [
              SizedBox(height: 10.h),
              Container(
                width: 44.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: const Color(0x331C3142),
                  borderRadius: BorderRadius.circular(999.r),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 18.h, 12.w, 12.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style:
                            AppTheme.outfit(
                              Theme.of(context).textTheme.titleMedium,
                            ).copyWith(
                              color: const Color(0xFF1C3142),
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      color: const Color(0xFF1C3142),
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0x140E2638)),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 10.h),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  style: textStyle,
                  cursorColor: AppTheme.cityBlue,
                  decoration:
                      appFormFieldDecoration(
                        context,
                        widget.showPhoneCode
                            ? 'Search country or code'
                            : 'Search country',
                        tone: AppFormFieldTone.light,
                      ).copyWith(
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: Color(0xFF1C3142),
                        ),
                      ),
                ),
              ),
              Expanded(
                child: _CountryResultList(
                  countries: _filteredCountries(context),
                  showPhoneCode: widget.showPhoneCode,
                  selectedCountryCode: widget.selectedCountryCode,
                  bottomPadding: mediaQuery.viewPadding.bottom,
                  onSelect: (country) {
                    widget.onSelect(country);
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountryResultList extends StatelessWidget {
  const _CountryResultList({
    required this.countries,
    required this.showPhoneCode,
    required this.selectedCountryCode,
    required this.bottomPadding,
    required this.onSelect,
  });

  final List<Country> countries;
  final bool showPhoneCode;
  final String? selectedCountryCode;
  final double bottomPadding;
  final ValueChanged<Country> onSelect;

  @override
  Widget build(BuildContext context) {
    if (countries.isEmpty) {
      return Center(
        child: Text(
          'No countries found',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: const Color(0xFF5A7A90),
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(16.w, 2.h, 16.w, 14.h + bottomPadding),
      itemCount: countries.length,
      separatorBuilder: (context, index) {
        return SizedBox(height: 8.h);
      },
      itemBuilder: (context, index) {
        final country = countries[index];
        return _CountryRow(
          country: country,
          showPhoneCode: showPhoneCode,
          isSelected: country.countryCode == selectedCountryCode,
          onPressed: () => onSelect(country),
        );
      },
    );
  }
}

class _CountryRow extends StatelessWidget {
  const _CountryRow({
    required this.country,
    required this.showPhoneCode,
    required this.isSelected,
    required this.onPressed,
  });

  final Country country;
  final bool showPhoneCode;
  final bool isSelected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      color: Colors.transparent,
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(_countryPickerFieldRadius.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(_countryPickerFieldRadius.r),
        onTap: onPressed,
        child: Ink(
          decoration: _countryRowDecoration(isSelected),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            child: Row(
              children: [
                AppCountryFlag(countryCode: country.countryCode),
                SizedBox(width: 14.w),
                Expanded(
                  child: Text(
                    country.getTranslatedName(context) ?? country.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: const Color(0xFF1C3142),
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
                if (showPhoneCode) ...[
                  SizedBox(width: 12.w),
                  _PhoneCodePill(phoneCode: country.phoneCode),
                ],
                if (isSelected) ...[
                  SizedBox(width: showPhoneCode ? 8.w : 12.w),
                  const _SelectedCountryMark(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PhoneCodePill extends StatelessWidget {
  const _PhoneCodePill({required this.phoneCode});

  final String phoneCode;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFE7F0F7),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        child: Text(
          '+$phoneCode',
          style: AppTheme.outfit(
            TextStyle(
              color: const Color(0xFF36576C),
              fontWeight: FontWeight.w700,
              fontSize: 13.sp,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectedCountryMark extends StatelessWidget {
  const _SelectedCountryMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30.r,
      height: 30.r,
      decoration: const BoxDecoration(
        color: AppTheme.cityBlue,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.check_rounded, color: Colors.white, size: 20.r),
    );
  }
}

class AuthPhoneCodePrefix extends StatelessWidget {
  const AuthPhoneCodePrefix({
    required this.country,
    required this.onPressed,
    this.foregroundColor = Colors.white,
    super.key,
  });

  final Country country;
  final VoidCallback onPressed;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 8.w, right: 6.w),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              foregroundColor: foregroundColor,
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 7.h),
              minimumSize: Size(0, 34.h),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999.r),
              ),
              textStyle: AppTheme.outfit(
                const TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppCountryFlag(countryCode: country.countryCode, size: 22),
                SizedBox(width: 6.w),
                Text('+${country.phoneCode}'),
                SizedBox(width: 1.w),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: foregroundColor.withValues(alpha: 0.82),
                  size: 18.r,
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 24.h,
            color: foregroundColor.withValues(alpha: 0.14),
          ),
        ],
      ),
    );
  }
}

const _countryPickerFieldRadius = 24.0;

BoxDecoration _countryRowDecoration(bool isSelected) {
  return BoxDecoration(
    color: isSelected ? const Color(0xFFE4F3FE) : const Color(0xFFEFF2F5),
    borderRadius: BorderRadius.circular(_countryPickerFieldRadius.r),
  );
}
