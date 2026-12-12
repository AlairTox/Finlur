import 'equity_position.dart';
import 'equity_quote.dart';

class EquityHolding {
  const EquityHolding({
    required this.position,
    required this.quote,
    this.realizedGainInMxn = 0,
  });

  final EquityPosition position;
  final EquityQuote quote;
  final double realizedGainInMxn;

  double get investedValueInMxn => position.investedValueInMxn;

  double get currentValueInMxn {
    return position.quantity * quote.currentPrice * quote.exchangeRateToMxn;
  }

  double get gainInMxn => currentValueInMxn - investedValueInMxn;

  double get historicalValueInMxn => currentValueInMxn + realizedGainInMxn;

  double get returnPercentage {
    if (investedValueInMxn == 0) return 0;
    return gainInMxn / investedValueInMxn * 100;
  }
}
