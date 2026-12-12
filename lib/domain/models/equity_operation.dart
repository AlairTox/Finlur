enum EquityOperationType { purchase, sale }

class EquityOperation {
  const EquityOperation({
    required this.id,
    required this.type,
    required this.ticker,
    required this.instrumentName,
    required this.quantity,
    required this.price,
    required this.exchangeRateToMxn,
    required this.currencyCode,
    required this.date,
  });

  final String id;
  final EquityOperationType type;
  final String ticker;
  final String instrumentName;
  final double quantity;
  final double price;
  final double exchangeRateToMxn;
  final String currencyCode;
  final DateTime date;
}
