import '../models/currency.dart';

class InstrumentSearchResult {
  const InstrumentSearchResult({
    required this.ticker,
    required this.name,
    required this.exchange,
    required this.currency,
  });

  final String ticker;
  final String name;
  final String exchange;
  final Currency currency;
}

class HistoricalPrice {
  const HistoricalPrice({required this.date, required this.price});

  final DateTime date;
  final double price;
}

class YahooInstrumentData {
  const YahooInstrumentData({
    required this.ticker,
    required this.currentPrice,
    required this.exchangeRateToMxn,
    required this.history,
  });

  final String ticker;
  final double currentPrice;
  final double exchangeRateToMxn;
  final List<HistoricalPrice> history;
}
