class EquitySale {
  const EquitySale({
    required this.id,
    required this.ticker,
    required this.quantity,
    required this.salePrice,
    required this.saleExchangeRateToMxn,
    required this.soldAt,
  });

  final String id;
  final String ticker;
  final double quantity;
  final double salePrice;
  final double saleExchangeRateToMxn;
  final DateTime soldAt;

  double get saleValueInMxn {
    return quantity * salePrice * saleExchangeRateToMxn;
  }
}
