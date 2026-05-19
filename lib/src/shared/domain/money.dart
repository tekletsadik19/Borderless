class Money {
  const Money({required this.currency, required this.amountMinor});

  final CurrencyCode currency;
  final int amountMinor;

  bool get isZero => amountMinor == 0;

  Money operator +(Money other) {
    _assertSameCurrency(other);
    return Money(
      currency: currency,
      amountMinor: amountMinor + other.amountMinor,
    );
  }

  Money operator -(Money other) {
    _assertSameCurrency(other);
    return Money(
      currency: currency,
      amountMinor: amountMinor - other.amountMinor,
    );
  }

  void _assertSameCurrency(Money other) {
    if (currency != other.currency) {
      throw ArgumentError('Money operations require matching currencies.');
    }
  }
}

class CurrencyCode {
  const CurrencyCode(this.value) : assert(value.length == 3);

  final String value;

  @override
  bool operator ==(Object other) {
    return other is CurrencyCode && other.value == value;
  }

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
