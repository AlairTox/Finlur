import 'package:dio/dio.dart';

import '../../domain/market/yahoo_market_repository.dart';
import '../../domain/market/yahoo_models.dart';
import '../../domain/models/currency.dart';

class YahooMarketRepositoryImpl implements YahooMarketRepository {
  YahooMarketRepositoryImpl({Dio? dio})
    : dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 15),
              headers: const {
                'Accept': 'application/json',
                'User-Agent': 'Mozilla/5.0',
              },
            ),
          );

  final Dio dio;

  @override
  Future<List<InstrumentSearchResult>> search(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];

    final response = await dio.get<Map<String, dynamic>>(
      'https://query1.finance.yahoo.com/v1/finance/search',
      queryParameters: {'q': trimmed, 'quotesCount': 10, 'newsCount': 0},
    );

    final quotes = response.data?['quotes'] as List<dynamic>? ?? const [];
    return quotes
        .whereType<Map<String, dynamic>>()
        .where((quote) {
          final type = quote['quoteType']?.toString();
          return type == 'EQUITY' || type == 'ETF';
        })
        .map((quote) {
          final currencyCode = quote['currency']?.toString().toUpperCase();
          final currency = currencyCode == 'MXN' ? Currency.mxn : Currency.usd;

          return InstrumentSearchResult(
            ticker: quote['symbol']?.toString() ?? '',
            name:
                quote['longname']?.toString() ??
                quote['shortname']?.toString() ??
                quote['symbol']?.toString() ??
                '',
            exchange: quote['exchange']?.toString() ?? '',
            currency: currency,
          );
        })
        .where((result) => result.ticker.isNotEmpty)
        .toList();
  }

  @override
  Future<YahooInstrumentData> getInstrumentData(String ticker) async {
    final chart = await _getChart(ticker, '1mo', '1d');
    final meta = chart.meta;
    final history = chart.history;

    final instrumentCurrency = meta['currency']?.toString().toUpperCase();
    final exchangeRate = instrumentCurrency == 'MXN'
        ? 1.0
        : await _getUsdToMxnRate();

    final currentPrice = meta['regularMarketPrice'] is num
        ? (meta['regularMarketPrice'] as num).toDouble()
        : history.isEmpty
        ? 0.0
        : history.last.price;

    if (currentPrice <= 0) {
      throw StateError('Yahoo no devolvió un precio para $ticker');
    }

    return YahooInstrumentData(
      ticker: ticker,
      currentPrice: currentPrice,
      exchangeRateToMxn: exchangeRate,
      history: history,
    );
  }

  Future<_ChartResponse> _getChart(
    String ticker,
    String range,
    String interval,
  ) async {
    final response = await dio.get<Map<String, dynamic>>(
      'https://query1.finance.yahoo.com/v8/finance/chart/$ticker',
      queryParameters: {
        'range': range,
        'interval': interval,
        'includePrePost': 'false',
      },
    );

    final chart = response.data?['chart'] as Map<String, dynamic>?;
    if (chart == null || chart['error'] != null) {
      throw StateError('Yahoo no pudo obtener datos de $ticker');
    }

    final result = (chart['result'] as List<dynamic>? ?? const []).firstOrNull;
    if (result is! Map<String, dynamic>) {
      throw StateError('Yahoo no devolvió información para $ticker');
    }

    final meta = result['meta'] as Map<String, dynamic>? ?? const {};
    final timestamps = result['timestamp'] as List<dynamic>? ?? const [];
    final indicators = result['indicators'] as Map<String, dynamic>?;
    final quoteList = indicators?['quote'] as List<dynamic>?;
    final closes = quoteList?.isNotEmpty == true
        ? (quoteList!.first as Map<String, dynamic>)['close']
                  as List<dynamic>? ??
              const []
        : const [];

    final history = <HistoricalPrice>[];
    for (var i = 0; i < timestamps.length; i++) {
      if (i >= closes.length) break;
      final close = closes[i];
      final timestamp = timestamps[i];
      if (close is! num || timestamp is! num) continue;

      history.add(
        HistoricalPrice(
          date: DateTime.fromMillisecondsSinceEpoch(
            timestamp.toInt() * 1000,
            isUtc: true,
          ).toLocal(),
          price: close.toDouble(),
        ),
      );
    }

    return _ChartResponse(meta: meta, history: history);
  }

  Future<double> _getUsdToMxnRate() async {
    try {
      final chart = await _getChart('MXN=X', '5d', '1d');
      if (chart.history.isNotEmpty) {
        return chart.history.last.price;
      }
    } on DioException {
      // Conserva el fallback si Yahoo no puede entregar el tipo de cambio.
    }

    return 1;
  }

  @override
  Future<List<HistoricalPrice>> getHistory(String ticker, String range) async {
    final chart = await _getChart(ticker, range, '1d');
    return chart.history;
  }
}

class _ChartResponse {
  const _ChartResponse({required this.meta, required this.history});

  final Map<String, dynamic> meta;
  final List<HistoricalPrice> history;
}

extension<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
