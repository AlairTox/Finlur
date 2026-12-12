import 'equity_holding.dart';

class PortfolioSummary {
  const PortfolioSummary({
    required this.investedValueInMxn,
    required this.currentValueInMxn,
    this.realizedGainInMxn = 0,
  });

  final double investedValueInMxn;
  final double currentValueInMxn;
  final double realizedGainInMxn;

  double get historicalValueInMxn => currentValueInMxn + realizedGainInMxn;

  double get gainInMxn => currentValueInMxn - investedValueInMxn;

  double get returnPercentage {
    if (investedValueInMxn == 0) return 0;
    return gainInMxn / investedValueInMxn * 100;
  }

  factory PortfolioSummary.fromHoldings(List<EquityHolding> holdings) {
    final invested = holdings.fold<double>(
      0,
      (total, holding) => total + holding.investedValueInMxn,
    );
    final current = holdings.fold<double>(
      0,
      (total, holding) => total + holding.currentValueInMxn,
    );
    final realized = holdings.fold<double>(
      0,
      (total, holding) => total + holding.realizedGainInMxn,
    );

    return PortfolioSummary(
      investedValueInMxn: invested,
      currentValueInMxn: current,
      realizedGainInMxn: realized,
    );
  }
}
