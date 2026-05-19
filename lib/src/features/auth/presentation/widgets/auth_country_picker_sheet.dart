import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/shared/widgets/app_form_field.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> showAuthCountryPicker({
  required BuildContext context,
  required String title,
  required bool showPhoneCode,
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
        onSelect: onSelect,
      );
    },
  );
}

class AuthCountryPickerSheet extends StatefulWidget {
  const AuthCountryPickerSheet({
    required this.title,
    required this.showPhoneCode,
    required this.onSelect,
    super.key,
  });

  final String title;
  final bool showPhoneCode;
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
    final height = MediaQuery.sizeOf(context).height * 0.74;
    final textStyle = AppTheme.outfit(
      TextStyle(
        color: Colors.white,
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
            colors: [Color(0xFF3F8DBD), Color(0xFF2F77A8), Color(0xFF245F8A)],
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
                  color: const Color(0x66FFFFFF),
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
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      color: Colors.white,
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0x24FFFFFF)),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 10.h),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  style: textStyle,
                  cursorColor: Colors.white,
                  decoration:
                      appFormFieldDecoration(
                        context,
                        widget.showPhoneCode
                            ? 'Search country or code'
                            : 'Search country',
                      ).copyWith(
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: Colors.white,
                        ),
                      ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 8.h),
                child: Divider(height: 1, color: Color(0x24FFFFFF)),
              ),
              Expanded(
                child: _CountryResultList(
                  countries: _filteredCountries(context),
                  showPhoneCode: widget.showPhoneCode,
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
    required this.onSelect,
  });

  final List<Country> countries;
  final bool showPhoneCode;
  final ValueChanged<Country> onSelect;

  @override
  Widget build(BuildContext context) {
    if (countries.isEmpty) {
      return Center(
        child: Text(
          'No countries found',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: const Color(0xCCFFFFFF),
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(16.w, 2.h, 16.w, 14.h),
      itemCount: countries.length,
      separatorBuilder: (context, index) {
        return SizedBox(height: 8.h);
      },
      itemBuilder: (context, index) {
        final country = countries[index];
        return _CountryRow(
          country: country,
          showPhoneCode: showPhoneCode,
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
    required this.onPressed,
  });

  final Country country;
  final bool showPhoneCode;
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
          decoration: appFormFieldBoxDecoration,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
            child: Row(
              children: [
                AppCountryFlag(countryCode: country.countryCode),
                if (showPhoneCode) ...[
                  SizedBox(width: 14.w),
                  SizedBox(
                    width: 54.w,
                    child: Text(
                      '+${country.phoneCode}',
                      style: AppTheme.outfit(
                        const TextStyle(
                          color: Color(0xD9FFFFFF),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ] else
                  SizedBox(width: 14.w),
                Expanded(
                  child: Text(
                    country.getTranslatedName(context) ?? country.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.outfit(
                      TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AuthPhoneCodePrefix extends StatelessWidget {
  const AuthPhoneCodePrefix({
    required this.country,
    required this.onPressed,
    super.key,
  });

  final Country country;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 8.w, right: 4.w),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          minimumSize: const Size(0, 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          textStyle: AppTheme.outfit(
            const TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppCountryFlag(countryCode: country.countryCode),
            SizedBox(width: 6.w),
            Text('+${country.phoneCode}'),
          ],
        ),
      ),
    );
  }
}

const _countryPickerFieldRadius = 24.0;
