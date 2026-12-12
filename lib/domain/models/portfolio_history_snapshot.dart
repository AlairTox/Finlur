class PortfolioHistorySnapshot {
  const PortfolioHistorySnapshot({
    required this.date,
    required this.equityValue,
    required this.fixedIncomeValue,
  });

  final DateTime date;
  final double equityValue;
  final double fixedIncomeValue;

  double get totalValue => equityValue + fixedIncomeValue;
}
