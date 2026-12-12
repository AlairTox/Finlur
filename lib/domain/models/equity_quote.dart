class EquityQuote {
  const EquityQuote({
    required this.ticker,
    required this.currentPrice,
    required this.exchangeRateToMxn,
    required this.updatedAt,
  });

  final String ticker;
  final double currentPrice;
  final double exchangeRateToMxn;
  final DateTime updatedAt;
}
