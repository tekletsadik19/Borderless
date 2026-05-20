import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/activity/presentation/activity_screen.dart';
import 'package:borderless/src/features/home/presentation/widgets/home_bottom_nav_bar.dart';
import 'package:iconsax/iconsax.dart';
import 'package:borderless/src/features/home/presentation/widgets/home_hero_section.dart';
import 'package:borderless/src/features/activity/presentation/activity_transaction.dart';
import 'package:borderless/src/features/activity/presentation/widgets/activity_transaction_list.dart';
import 'package:borderless/src/features/home/presentation/widgets/exchange_rates_section.dart';
import 'package:borderless/src/features/home/presentation/widgets/products_grid.dart';
import 'package:borderless/src/features/home/presentation/widgets/recent_recipients_section.dart';
import 'package:borderless/src/features/home/presentation/widgets/promo_carousel.dart';
import 'package:borderless/src/features/payments/presentation/send_screen.dart';
import 'package:borderless/src/features/profile/presentation/profile_screen.dart';
import 'package:borderless/src/features/wallet/presentation/wallet_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const screenKey = ValueKey('home-screen');

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: HomeScreen.screenKey,
      extendBody: true,
      backgroundColor: AppTheme.pageBackground,
      body: Stack(
        children: [
          const Positioned.fill(child: _HomeBackground()),
          Positioned.fill(
            child: IndexedStack(
              index: _selectedIndex,
              children: const [
                _HomeTab(),
                WalletScreen(),
                SendScreen(),
                ActivityScreen(),
                ProfileScreen(),
              ],
            ),
          ),
          Positioned(
            left: 18.w,
            right: 18.w,
            bottom: 3.h,
            child: SafeArea(
              top: false,
              child: HomeBottomNavBar(
                selectedIndex: _selectedIndex,
                onSelected: (index) {
                  setState(() => _selectedIndex = index);
                },
              ),
            ),
          ),
          Positioned(
            right: 28.w,
            bottom: 70.h,
            child: SafeArea(
              top: false,
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  width: 52.r,
                  height: 52.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF6CABDD),
                  ),
                  child: Icon(
                    Iconsax.scan_barcode,
                    size: 22.r,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Home tab
// ─────────────────────────────────────────────

class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: _HeroWithPromoSection()),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
            child: const ProductsGrid(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
            child: const RecentRecipientsSection(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
            child: ActivityTransactionList(
              transactions: activityTransactions
                  .where((t) => t.dateGroup == 'Today')
                  .toList(),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
            child: const ExchangeRatesSection(),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 96.h)),
      ],
    );
  }
}

class _HeroWithPromoSection extends StatelessWidget {
  const _HeroWithPromoSection();

  @override
  Widget build(BuildContext context) {
    return HomePremiumBackground(
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.74, 1],
                  colors: [
                    Colors.transparent,
                    AppTheme.pageBackground.withValues(alpha: 0.10),
                    AppTheme.pageBackground,
                  ],
                ),
              ),
            ),
          ),
          Column(
            children: [
              const HomeHeroSection(includeBackground: false),
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 8.h),
                child: const PromoCarousel(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Shared background (visible on other tabs)
// ─────────────────────────────────────────────

class _HomeBackground extends StatelessWidget {
  const _HomeBackground();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(color: AppTheme.pageBackground);
  }
}
