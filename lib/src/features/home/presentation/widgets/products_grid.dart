import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({super.key});

  static const _features = <_Feature>[
    _Feature('Request',   FluentIcons.arrow_circle_down_24_filled),
    _Feature('Send',      FluentIcons.arrow_circle_up_24_filled),
    _Feature('Exchange',  FluentIcons.arrow_swap_24_filled),
    _Feature('Top Up',    FluentIcons.add_circle_24_filled),
    _Feature('Mobile Top Up', FluentIcons.phone_add_24_filled),
    _Feature('Statement', FluentIcons.document_bullet_list_24_filled),
    _Feature('Limits',    FluentIcons.shield_24_filled),
    _Feature('Help',      FluentIcons.question_circle_24_filled),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Features',
            style: AppTheme.outfit(
              TextStyle(
                color: const Color(0xFF8FA5B5),
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: 14.h),
          Row(
            children: _features
                .take(4)
                .map((f) => Expanded(child: _FeatureItem(feature: f)))
                .toList(),
          ),
          SizedBox(height: 16.h),
          Row(
            children: _features
                .skip(4)
                .take(4)
                .map((f) => Expanded(child: _FeatureItem(feature: f)))
                .toList(),
          ),
          SizedBox(height: 14.h),
          Center(
            child: Text(
              'Show more',
              style: AppTheme.outfit(
                TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF1C3142),
                ),
              ),
            ),
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  const _FeatureItem({required this.feature});

  final _Feature feature;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 54.r,
          height: 54.r,
          decoration: BoxDecoration(
            color: AppTheme.softSurface,
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Icon(feature.icon, size: 24.r, color: const Color(0xFF1C3142)),
        ),
        SizedBox(height: 6.h),
        Text(
          feature.label,
          style: AppTheme.figtree(
            TextStyle(
              fontSize: 10.5.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1C3142),
            ),
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _Feature {
  const _Feature(this.label, this.icon);

  final String label;
  final IconData icon;
}
