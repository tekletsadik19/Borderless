import 'package:borderless/src/shared/domain/money.dart';

class WalletMoneyFormatter {
  const WalletMoneyFormatter._();

  static String amountWithCurrency(Money money) {
    return '${_formatAmount(money)} ${money.currency.value}';
  }

  static String signedAmountWithCurrency(Money money) {
    final prefix = money.amountMinor > 0 ? '+' : '';
    return '$prefix${_formatAmount(money)} ${money.currency.value}';
  }

  static String compactAmount(Money money) {
    return '${_symbolFor(money.currency)}${_formatMinor(money.amountMinor)}';
  }

  static String _formatAmount(Money money) {
    return '${_symbolFor(money.currency)}${_formatMinor(money.amountMinor)}';
  }

  static String _formatMinor(int amountMinor) {
    final negative = amountMinor < 0;
    final absolute = amountMinor.abs();
    final major = absolute ~/ 100;
    final minor = absolute % 100;
    final sign = negative ? '-' : '';

    return '$sign${_withCommas(major)}.${minor.toString().padLeft(2, '0')}';
  }

  static String _withCommas(int value) {
    final text = value.toString();
    final buffer = StringBuffer();

    for (var i = 0; i < text.length; i++) {
      final positionFromEnd = text.length - i;
      buffer.write(text[i]);
      if (positionFromEnd > 1 && positionFromEnd % 3 == 1) {
        buffer.write(',');
      }
    }

    return buffer.toString();
  }

  static String _symbolFor(CurrencyCode currency) {
    switch (currency.value) {
      case 'USD':
        return '\$';
      case 'EUR':
        return '€';
      case 'GBP':
        return '£';
      case 'ETB':
        return 'Br ';
      default:
        return '${currency.value} ';
    }
  }
}
