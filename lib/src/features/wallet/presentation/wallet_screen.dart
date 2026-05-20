import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/wallet/data/mock_wallet_data.dart';
import 'package:borderless/src/features/wallet/presentation/widgets/wallet_account_list.dart';
import 'package:borderless/src/features/wallet/presentation/widgets/wallet_card_activity_list.dart';
import 'package:borderless/src/features/wallet/presentation/widgets/wallet_card_carousel.dart';
import 'package:borderless/src/features/wallet/presentation/widgets/wallet_card_controls.dart';
import 'package:borderless/src/features/wallet/presentation/widgets/wallet_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  var _selectedCardIndex = 0;

  @override
  Widget build(BuildContext context) {
    final selectedCard = walletCards[_selectedCardIndex];
    final selectedCardActivity = walletCardActivities
        .where((a) => a.cardId == selectedCard.id)
        .toList();

    return Scaffold(
      backgroundColor: AppTheme.pageBackground,
      appBar: const WalletHeader(),
      body: CustomScrollView(
        key: const ValueKey('wallet-scroll-view'),
        slivers: [
          SliverToBoxAdapter(
            child: WalletCardCarousel(
              cards: walletCards,
              selectedIndex: _selectedCardIndex,
              onCardChanged: (i) => setState(() => _selectedCardIndex = i),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
              child: WalletCardControls(card: selectedCard),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
              child: const WalletAccountList(accounts: walletAccounts),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
              child: WalletCardActivityList(activities: selectedCardActivity),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 104.h)),
        ],
      ),
    );
  }
}
