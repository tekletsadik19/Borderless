class CorrelationId {
  const CorrelationId(this.value);

  final String value;

  static CorrelationId create() {
    final timestamp = DateTime.now().microsecondsSinceEpoch;
    return CorrelationId('borderless-$timestamp');
  }
}
