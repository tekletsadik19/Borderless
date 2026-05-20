import 'package:borderless/src/app/theme/app_theme.dart';
import 'package:borderless/src/features/payments/presentation/widgets/load_wallet/load_wallet_amount_card.dart';
import 'package:borderless/src/features/payments/presentation/widgets/load_wallet/load_wallet_app_bar.dart';
import 'package:borderless/src/features/payments/presentation/widgets/load_wallet/load_wallet_bottom_bar.dart';
import 'package:borderless/src/features/payments/presentation/widgets/load_wallet/load_wallet_review_card.dart';
import 'package:borderless/src/features/wallet/data/mock_wallet_data.dart';
import 'package:borderless/src/features/wallet/domain/wallet_models.dart';
import 'package:borderless/src/features/wallet/presentation/wallet_money_formatter.dart';
import 'package:borderless/src/shared/domain/money.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoadWalletScreen extends StatefulWidget {
  const LoadWalletScreen({super.key});

  @override
  State<LoadWalletScreen> createState() => _LoadWalletScreenState();
}

class _LoadWalletScreenState extends State<LoadWalletScreen> {
  static const _checkoutTitle = 'MPGS Web Checkout';

  final _amountController = LoadWalletAmountController(text: '100.00');

  WalletCurrencyAccount get _selectedAccount {
    return walletAccounts.firstWhere((a) => a.currency.value == 'USD');
  }

  double get _amount =>
      double.tryParse(_amountController.text.replaceAll(',', '').trim()) ?? 0;

  bool get _canContinue => _amount > 0;

  String get _amountLabel => WalletMoneyFormatter.amountWithCurrency(
    Money(
      currency: _selectedAccount.currency,
      amountMinor: (_amount * 100).round(),
    ),
  );

  @override
  void initState() {
    super.initState();
    _amountController.addListener(_onAmountChanged);
  }

  @override
  void dispose() {
    _amountController
      ..removeListener(_onAmountChanged)
      ..dispose();
    super.dispose();
  }

  void _onAmountChanged() => setState(() {});

  void _continueToCheckout() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('Opening MPGS web checkout for $_amountLabel'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pageBackground,
      appBar: const LoadWalletAppBar(),
      bottomNavigationBar: LoadWalletBottomBar(
        onPressed: _canContinue ? _continueToCheckout : null,
      ),
      body: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
              child: LoadWalletAmountCard(
                account: _selectedAccount,
                controller: _amountController,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0),
              child: LoadWalletReviewCard(
                account: _selectedAccount,
                amountLabel: _amountLabel,
                channelTitle: _checkoutTitle,
                usdAmount: _amount,
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 110.h)),
        ],
      ),
    );
  }
}
