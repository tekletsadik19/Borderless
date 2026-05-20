import 'package:borderless/src/shared/domain/money.dart';

enum WalletCardStatus { active, frozen, pendingActivation }

enum WalletCardType { virtual, physical }

enum WalletCardActivityStatus { approved, pending, declined }

class WalletSnapshot {
  const WalletSnapshot({
    required this.totalValueLabel,
    required this.availableValueLabel,
    required this.reservedValueLabel,
    required this.refreshLabel,
  });

  final String totalValueLabel;
  final String availableValueLabel;
  final String reservedValueLabel;
  final String refreshLabel;
}

class WalletCurrencyAccount {
  const WalletCurrencyAccount({
    required this.id,
    required this.currency,
    required this.name,
    required this.countryCode,
    required this.availableBalance,
    required this.reservedBalance,
    required this.ledgerBalance,
  });

  final String id;
  final CurrencyCode currency;
  final String name;
  final String countryCode;
  final Money availableBalance;
  final Money reservedBalance;
  final Money ledgerBalance;
}

class WalletPaymentCard {
  const WalletPaymentCard({
    required this.id,
    required this.nickname,
    required this.network,
    required this.type,
    required this.status,
    required this.linkedCurrency,
    required this.lastFour,
    required this.cardholderName,
    required this.expiryLabel,
    required this.monthlyLimit,
    required this.monthlySpent,
  });

  final String id;
  final String nickname;
  final String network;
  final WalletCardType type;
  final WalletCardStatus status;
  final CurrencyCode linkedCurrency;
  final String lastFour;
  final String cardholderName;
  final String expiryLabel;
  final Money monthlyLimit;
  final Money monthlySpent;

  Money get monthlyRemaining {
    return Money(
      currency: monthlyLimit.currency,
      amountMinor: monthlyLimit.amountMinor - monthlySpent.amountMinor,
    );
  }
}

class WalletCardActivity {
  const WalletCardActivity({
    required this.cardId,
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    required this.amount,
    required this.status,
    required this.reference,
  });

  final String cardId;
  final String title;
  final String subtitle;
  final String timeLabel;
  final Money amount;
  final WalletCardActivityStatus status;
  final String reference;
}
