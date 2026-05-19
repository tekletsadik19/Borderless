import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({super.key});

  static const _products = <_Product>[
    _Product('Miles', FluentIcons.airplane_24_filled),
    _Product('Stays', FluentIcons.beach_24_filled),
    _Product('eSIM', FluentIcons.sim_24_filled),
    _Product('Shops', FluentIcons.shopping_bag_24_filled),
    _Product('Gift Cards', FluentIcons.gift_24_filled),
    _Product('Lounges', FluentIcons.couch_24_filled),
    _Product('Pocket', FluentIcons.sparkle_24_filled),
    _Product('Fast Track', FluentIcons.chevron_right_24_filled),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Products',
            style: AppTheme.figtree(
              TextStyle(
                color: const Color(0xFF8FA5B5),
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          SizedBox(height: 14.h),
          Row(
            children: _products
                .take(4)
                .map((p) => Expanded(child: _ProductItem(product: p)))
                .toList(),
          ),
          SizedBox(height: 16.h),
          Row(
            children: _products
                .skip(4)
                .take(4)
                .map((p) => Expanded(child: _ProductItem(product: p)))
                .toList(),
          ),
          SizedBox(height: 14.h),
          Center(
            child: Text(
              'Show more',
              style: AppTheme.figtree(
                TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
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

class _ProductItem extends StatelessWidget {
  const _ProductItem({required this.product});

  final _Product product;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 54.r,
          height: 54.r,
          decoration: BoxDecoration(
            color: const Color(0xFFF2F4F7),
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Icon(
            product.icon,
            size: 24.r,
            color: const Color(0xFF1C3142),
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          product.label,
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

class _Product {
  const _Product(this.label, this.icon);

  final String label;
  final IconData icon;
}
