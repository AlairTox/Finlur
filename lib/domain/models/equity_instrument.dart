import 'currency.dart';

class EquityInstrument {
  const EquityInstrument({
    required this.ticker,
    required this.name,
    required this.currency,
  });

  final String ticker;
  final String name;
  final Currency currency;
}
