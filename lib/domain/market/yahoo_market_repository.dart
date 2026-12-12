import 'yahoo_models.dart';

abstract class YahooMarketRepository {
  Future<List<InstrumentSearchResult>> search(String query);

  Future<YahooInstrumentData> getInstrumentData(String ticker);

  Future<List<HistoricalPrice>> getHistory(String ticker, String range);
}
