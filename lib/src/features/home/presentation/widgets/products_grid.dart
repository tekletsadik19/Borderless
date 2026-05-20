import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({super.key});

  static const _features = <_Feature>[
    _Feature('Request', Iconsax.money_recive),
    _Feature('Send', Iconsax.money_send),
    _Feature('Exchange', Iconsax.convert),
    _Feature('Top Up', Iconsax.wallet_add),
    _Feature('Mobile Top Up', Iconsax.mobile),
    _Feature('Statement', Iconsax.document_text),
    _Feature('Limits', Iconsax.shield_tick),
    _Feature('Help', Iconsax.message_question),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(14.w, 14.h, 14.w, 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: _features
                .take(4)
                .map((f) => Expanded(child: _FeatureItem(feature: f)))
                .toList(),
          ),
          SizedBox(height: 14.h),
          Row(
            children: _features
                .skip(4)
                .take(4)
                .map((f) => Expanded(child: _FeatureItem(feature: f)))
                .toList(),
          ),
          SizedBox(height: 8.h),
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
          width: 46.r,
          height: 46.r,
          decoration: BoxDecoration(
            color: AppTheme.softSurface,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(feature.icon, size: 20.r, color: const Color(0xFF1C3142)),
        ),
        SizedBox(height: 4.h),
        Text(
          feature.label,
          style: AppTheme.outfit(
            TextStyle(
              fontSize: 11.sp,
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
