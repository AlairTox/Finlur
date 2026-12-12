import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/local/app_database.dart';
import '../../../data/repositories/local_equity_position_repository.dart';
import '../../../data/remote/yahoo_market_repository_impl.dart';
import '../../../domain/models/equity_holding.dart';
import '../../../domain/models/equity_operation.dart';
import '../../../domain/models/equity_quote.dart';
import '../../../domain/models/portfolio_summary.dart';
import '../../../domain/models/fixed_income.dart';
import '../../../domain/models/portfolio_history_snapshot.dart';
import '../../../domain/repositories/equity_position_repository.dart';
import '../../../domain/market/yahoo_market_repository.dart';
import '../../../domain/market/yahoo_models.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final equityPositionRepositoryProvider = Provider<EquityPositionRepository>((
  ref,
) {
  final database = ref.watch(appDatabaseProvider);
  return LocalEquityPositionRepository(database);
});

final equityHoldingsProvider = StreamProvider<List<EquityHolding>>((ref) {
  final repository = ref.watch(equityPositionRepositoryProvider);
  return repository.watchHoldings();
});

final portfolioSummaryProvider = Provider<AsyncValue<PortfolioSummary>>((ref) {
  final holdings = ref.watch(equityHoldingsProvider);
  return holdings.whenData(PortfolioSummary.fromHoldings);
});

final equityOperationsProvider = StreamProvider<List<EquityOperation>>((ref) {
  final repository = ref.watch(equityPositionRepositoryProvider);
  return repository.watchOperations();
});

final yahooMarketRepositoryProvider = Provider<YahooMarketRepository>((ref) {
  return YahooMarketRepositoryImpl();
});

final yahooSearchProvider =
    FutureProvider.family<List<InstrumentSearchResult>, String>((ref, query) {
      if (query.trim().isEmpty) return Future.value([]);
      final repository = ref.watch(yahooMarketRepositoryProvider);
      return repository.search(query);
    });

final yahooInstrumentProvider =
    FutureProvider.family<YahooInstrumentData, String>((ref, ticker) {
      final repository = ref.watch(yahooMarketRepositoryProvider);
      return repository.getInstrumentData(ticker);
    });

final yahooHistoryProvider =
    FutureProvider.family<
      List<HistoricalPrice>,
      ({String ticker, String range})
    >((ref, request) {
      final repository = ref.watch(yahooMarketRepositoryProvider);
      return repository.getHistory(request.ticker, request.range);
    });

final portfolioMarketRefreshProvider = FutureProvider<void>((ref) async {
  final holdingsAsync = ref.watch(equityHoldingsProvider);
  final holdings = holdingsAsync.value;
  if (holdings == null || holdings.isEmpty) return;

  final market = ref.read(yahooMarketRepositoryProvider);
  final database = ref.read(appDatabaseProvider);

  for (final holding in holdings) {
    final ticker = holding.position.instrument.ticker;
    try {
      final data = await market.getInstrumentData(ticker);
      await database.upsertQuote(
        EquityQuote(
          ticker: ticker,
          currentPrice: data.currentPrice,
          exchangeRateToMxn: data.exchangeRateToMxn,
          updatedAt: DateTime.now(),
        ),
      );
    } catch (_) {
      // Keep the latest local quote if Yahoo is unavailable.
    }
  }
});

final fixedIncomesProvider = StreamProvider<List<FixedIncomePosition>>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return database.watchFixedIncomes();
});

final fixedIncomeSummaryProvider = Provider<AsyncValue<FixedIncomeSummary>>((
  ref,
) {
  final positions = ref.watch(fixedIncomesProvider);
  return positions.whenData(FixedIncomeSummary.fromPositions);
});

final portfolioHistoryProvider = StreamProvider<List<PortfolioHistorySnapshot>>(
  (ref) {
    final database = ref.watch(appDatabaseProvider);
    return database.watchPortfolioHistory();
  },
);

final recordPortfolioSnapshotProvider = FutureProvider<void>((ref) async {
  final holdingsAsync = ref.watch(equityHoldingsProvider);
  final fixedAsync = ref.watch(fixedIncomesProvider);
  final holdings = holdingsAsync.value ?? const [];
  final fixedPositions = fixedAsync.value ?? const [];

  final equityValue = holdings.fold<double>(
    0,
    (total, holding) => total + holding.currentValueInMxn,
  );
  final fixedValue = fixedPositions.fold<double>(
    0,
    (total, position) => total + position.accruedValue,
  );

  await ref
      .read(appDatabaseProvider)
      .upsertPortfolioHistorySnapshot(
        PortfolioHistorySnapshot(
          date: DateTime.now(),
          equityValue: equityValue,
          fixedIncomeValue: fixedValue,
        ),
      );
});
