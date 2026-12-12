import 'dart:async';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/models/currency.dart' as domain;
import '../../domain/models/equity_cost_tracker.dart' as domain;
import '../../domain/models/equity_holding.dart';
import '../../domain/models/equity_instrument.dart' as domain;
import '../../domain/models/equity_position.dart' as domain;
import '../../domain/models/equity_quote.dart' as domain;
import '../../domain/models/equity_sale.dart' as domain;
import '../../domain/models/equity_operation.dart' as domain;
import '../../domain/models/fixed_income.dart' as domain;
import '../../domain/models/portfolio_history_snapshot.dart' as domain;
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    EquityInstrumentRows,
    EquityPositionRows,
    EquityQuoteRows,
    EquitySaleRows,
    FixedIncomeRows,
    PortfolioHistoryRows,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'finlur'));

  @override
  int get schemaVersion => 5;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator migrator) async {
      await migrator.createAll();
      await _seedExampleData();
    },
    onUpgrade: (Migrator migrator, int from, int to) async {
      if (from < 2) {
        await migrator.createTable(equitySaleRows);
      }
      if (from < 3) {
        await migrator.createTable(fixedIncomeRows);
      }
      if (from < 4) {
        await migrator.addColumn(
          fixedIncomeRows,
          fixedIncomeRows.purchaseUdiValue,
        );
        await migrator.addColumn(
          fixedIncomeRows,
          fixedIncomeRows.currentUdiValue,
        );
        await migrator.addColumn(
          fixedIncomeRows,
          fixedIncomeRows.projectedUdiValue,
        );
      }
      if (from < 5) {
        await migrator.createTable(portfolioHistoryRows);
      }
    },
  );

  Future<void> _seedExampleData() async {
    await batch((batch) {
      batch.insertAll(equityInstrumentRows, [
        EquityInstrumentRowsCompanion.insert(
          ticker: 'AAPL',
          name: 'Apple',
          currencyCode: 'USD',
        ),
        EquityInstrumentRowsCompanion.insert(
          ticker: 'KOFUBL.MX',
          name: 'Coca-Cola FEMSA',
          currencyCode: 'MXN',
        ),
      ]);

      batch.insertAll(equityPositionRows, [
        EquityPositionRowsCompanion.insert(
          id: 'apple-position',
          instrumentTicker: 'AAPL',
          quantity: 10,
          averagePurchasePrice: 180,
          purchaseExchangeRateToMxn: 17.50,
          purchasedAt: DateTime(2025, 1, 15),
        ),
        EquityPositionRowsCompanion.insert(
          id: 'femsa-position',
          instrumentTicker: 'KOFUBL.MX',
          quantity: 25,
          averagePurchasePrice: 132,
          purchaseExchangeRateToMxn: 1,
          purchasedAt: DateTime(2025, 3, 1),
        ),
      ]);

      batch.insertAll(equityQuoteRows, [
        EquityQuoteRowsCompanion.insert(
          ticker: 'AAPL',
          currentPrice: 230,
          exchangeRateToMxn: 18.20,
          updatedAt: DateTime.now(),
        ),
        EquityQuoteRowsCompanion.insert(
          ticker: 'KOFUBL.MX',
          currentPrice: 158,
          exchangeRateToMxn: 1,
          updatedAt: DateTime.now(),
        ),
      ]);
    });
  }

  Stream<List<EquityHolding>> watchEquityHoldings() {
    final purchaseQuery = select(equityInstrumentRows).join([
      innerJoin(
        equityPositionRows,
        equityPositionRows.instrumentTicker.equalsExp(
          equityInstrumentRows.ticker,
        ),
      ),
      innerJoin(
        equityQuoteRows,
        equityQuoteRows.ticker.equalsExp(equityInstrumentRows.ticker),
      ),
    ]);

    final purchaseStream = purchaseQuery.watch();
    final saleStream = select(equitySaleRows).watch();

    late StreamController<List<EquityHolding>> controller;
    StreamSubscription<List<TypedResult>>? purchaseSubscription;
    StreamSubscription<List<EquitySaleRow>>? saleSubscription;
    List<TypedResult> purchaseRows = const [];
    List<EquitySaleRow> saleRows = const [];

    void rebuild() {
      final purchasesByTicker = <String, List<domain.EquityPosition>>{};
      final instrumentsByTicker = <String, domain.EquityInstrument>{};
      final quotesByTicker = <String, domain.EquityQuote>{};

      for (final row in purchaseRows) {
        final instrumentRow = row.readTable(equityInstrumentRows);
        final positionRow = row.readTable(equityPositionRows);
        final quoteRow = row.readTable(equityQuoteRows);

        final instrument = domain.EquityInstrument(
          ticker: instrumentRow.ticker,
          name: instrumentRow.name,
          currency: _parseCurrency(instrumentRow.currencyCode),
        );
        instrumentsByTicker[instrument.ticker] = instrument;

        purchasesByTicker
            .putIfAbsent(instrument.ticker, () => <domain.EquityPosition>[])
            .add(
              domain.EquityPosition(
                id: positionRow.id,
                instrument: instrument,
                quantity: positionRow.quantity,
                averagePurchasePrice: positionRow.averagePurchasePrice,
                purchaseExchangeRateToMxn:
                    positionRow.purchaseExchangeRateToMxn,
                purchasedAt: positionRow.purchasedAt,
              ),
            );

        quotesByTicker[instrument.ticker] = domain.EquityQuote(
          ticker: quoteRow.ticker,
          currentPrice: quoteRow.currentPrice,
          exchangeRateToMxn: quoteRow.exchangeRateToMxn,
          updatedAt: quoteRow.updatedAt,
        );
      }

      final salesByTicker = <String, List<domain.EquitySale>>{};
      for (final saleRow in saleRows) {
        salesByTicker
            .putIfAbsent(saleRow.ticker, () => <domain.EquitySale>[])
            .add(
              domain.EquitySale(
                id: saleRow.id,
                ticker: saleRow.ticker,
                quantity: saleRow.quantity,
                salePrice: saleRow.salePrice,
                saleExchangeRateToMxn: saleRow.saleExchangeRateToMxn,
                soldAt: saleRow.soldAt,
              ),
            );
      }

      final tickers = <String>{
        ...purchasesByTicker.keys,
        ...salesByTicker.keys,
      };

      final holdings = <EquityHolding>[];
      for (final ticker in tickers) {
        final instrument = instrumentsByTicker[ticker];
        final quote = quotesByTicker[ticker];
        if (instrument == null || quote == null) continue;

        final result = _aggregateTicker(
          instrument: instrument,
          purchases: purchasesByTicker[ticker] ?? const [],
          sales: salesByTicker[ticker] ?? const [],
        );

        holdings.add(
          EquityHolding(
            position: result.position,
            quote: quote,
            realizedGainInMxn: result.realizedGainInMxn,
          ),
        );
      }

      if (!controller.isClosed) {
        controller.add(holdings);
      }
    }

    controller = StreamController<List<EquityHolding>>(
      onListen: () {
        purchaseSubscription = purchaseStream.listen((rows) {
          purchaseRows = rows;
          rebuild();
        });
        saleSubscription = saleStream.listen((rows) {
          saleRows = rows;
          rebuild();
        });
      },
      onCancel: () async {
        await purchaseSubscription?.cancel();
        await saleSubscription?.cancel();
      },
    );

    return controller.stream;
  }

  Stream<List<domain.EquityOperation>> watchOperations() {
    late StreamController<List<domain.EquityOperation>> controller;
    StreamSubscription<List<EquityInstrumentRow>>? instrumentSubscription;
    StreamSubscription<List<EquityPositionRow>>? purchaseSubscription;
    StreamSubscription<List<EquitySaleRow>>? saleSubscription;

    Future<void> rebuild() async {
      final instruments = await select(equityInstrumentRows).get();
      final purchases = await select(equityPositionRows).get();
      final sales = await select(equitySaleRows).get();

      final names = {
        for (final instrument in instruments)
          instrument.ticker: instrument.name,
      };
      final currencyCodes = {
        for (final instrument in instruments)
          instrument.ticker: instrument.currencyCode,
      };

      final operations = <domain.EquityOperation>[];
      for (final purchase in purchases) {
        operations.add(
          domain.EquityOperation(
            id: purchase.id,
            type: domain.EquityOperationType.purchase,
            ticker: purchase.instrumentTicker,
            instrumentName:
                names[purchase.instrumentTicker] ?? purchase.instrumentTicker,
            quantity: purchase.quantity,
            price: purchase.averagePurchasePrice,
            exchangeRateToMxn: purchase.purchaseExchangeRateToMxn,
            currencyCode: currencyCodes[purchase.instrumentTicker] ?? 'MXN',
            date: purchase.purchasedAt,
          ),
        );
      }
      for (final sale in sales) {
        operations.add(
          domain.EquityOperation(
            id: sale.id,
            type: domain.EquityOperationType.sale,
            ticker: sale.ticker,
            instrumentName: names[sale.ticker] ?? sale.ticker,
            quantity: sale.quantity,
            price: sale.salePrice,
            exchangeRateToMxn: sale.saleExchangeRateToMxn,
            currencyCode: currencyCodes[sale.ticker] ?? 'MXN',
            date: sale.soldAt,
          ),
        );
      }

      operations.sort((a, b) => b.date.compareTo(a.date));
      if (!controller.isClosed) controller.add(operations);
    }

    controller = StreamController<List<domain.EquityOperation>>(
      onListen: () {
        instrumentSubscription = select(equityInstrumentRows)
            .watch()
            .listen((_) => rebuild());
        purchaseSubscription = select(equityPositionRows)
            .watch()
            .listen((_) => rebuild());
        saleSubscription = select(equitySaleRows)
            .watch()
            .listen((_) => rebuild());
      },
      onCancel: () async {
        await instrumentSubscription?.cancel();
        await purchaseSubscription?.cancel();
        await saleSubscription?.cancel();
      },
    );

    return controller.stream;
  }

  Stream<List<domain.FixedIncomePosition>> watchFixedIncomes() {
    return select(fixedIncomeRows).watch().map((rows) {
      return rows.map((row) {
        return domain.FixedIncomePosition(
          id: row.id,
          type: _parseFixedIncomeType(row.instrumentType),
          name: row.name,
          purchaseAmount: row.purchaseAmount,
          annualRatePercent: row.annualRatePercent,
          startDate: row.startDate,
          maturityDate: row.maturityDate,
          frequency: _parseFixedIncomeFrequency(row.frequency),
          currency: domain.FixedIncomeCurrency.mxn,
          purchaseUdiValue: row.purchaseUdiValue,
          currentUdiValue: row.currentUdiValue,
          projectedUdiValue: row.projectedUdiValue,
        );
      }).toList();
    });
  }

  Stream<List<domain.PortfolioHistorySnapshot>> watchPortfolioHistory() {
    final query = select(portfolioHistoryRows)
      ..orderBy([(row) => OrderingTerm.asc(row.date)]);

    return query.watch().map((rows) {
      return rows
          .map(
            (row) => domain.PortfolioHistorySnapshot(
              date: row.date,
              equityValue: row.equityValue,
              fixedIncomeValue: row.fixedIncomeValue,
            ),
          )
          .toList();
    });
  }

  Future<void> upsertInstrument(domain.EquityInstrument instrument) {
    return into(equityInstrumentRows).insertOnConflictUpdate(
      EquityInstrumentRowsCompanion.insert(
        ticker: instrument.ticker,
        name: instrument.name,
        currencyCode: instrument.currency.isoCode,
      ),
    );
  }

  Future<void> upsertPosition(domain.EquityPosition position) {
    return into(equityPositionRows).insertOnConflictUpdate(
      EquityPositionRowsCompanion.insert(
        id: position.id,
        instrumentTicker: position.instrument.ticker,
        quantity: position.quantity,
        averagePurchasePrice: position.averagePurchasePrice,
        purchaseExchangeRateToMxn: position.purchaseExchangeRateToMxn,
        purchasedAt: position.purchasedAt,
      ),
    );
  }

  Future<void> upsertQuote(domain.EquityQuote quote) {
    return into(equityQuoteRows).insertOnConflictUpdate(
      EquityQuoteRowsCompanion.insert(
        ticker: quote.ticker,
        currentPrice: quote.currentPrice,
        exchangeRateToMxn: quote.exchangeRateToMxn,
        updatedAt: quote.updatedAt,
      ),
    );
  }

  Future<void> addSale(domain.EquitySale sale) {
    return into(equitySaleRows).insertOnConflictUpdate(
      EquitySaleRowsCompanion.insert(
        id: sale.id,
        ticker: sale.ticker,
        quantity: sale.quantity,
        salePrice: sale.salePrice,
        saleExchangeRateToMxn: sale.saleExchangeRateToMxn,
        soldAt: sale.soldAt,
      ),
    );
  }

  Future<void> upsertFixedIncome(domain.FixedIncomePosition position) {
    return into(fixedIncomeRows).insertOnConflictUpdate(
      FixedIncomeRowsCompanion.insert(
        id: position.id,
        instrumentType: position.type.name,
        name: position.name,
        purchaseAmount: position.purchaseAmount,
        annualRatePercent: position.annualRatePercent,
        startDate: position.startDate,
        maturityDate: position.maturityDate,
        frequency: position.frequency.name,
        currencyCode: 'MXN',
        purchaseUdiValue: Value(position.purchaseUdiValue),
        currentUdiValue: Value(position.currentUdiValue),
        projectedUdiValue: Value(position.projectedUdiValue),
      ),
    );
  }

  Future<void> upsertPortfolioHistorySnapshot(
    domain.PortfolioHistorySnapshot snapshot,
  ) {
    final id =
        '${snapshot.date.year}-${snapshot.date.month.toString().padLeft(2, '0')}-${snapshot.date.day.toString().padLeft(2, '0')}';
    return into(portfolioHistoryRows).insertOnConflictUpdate(
      PortfolioHistoryRowsCompanion.insert(
        id: id,
        date: DateTime(
          snapshot.date.year,
          snapshot.date.month,
          snapshot.date.day,
        ),
        equityValue: snapshot.equityValue,
        fixedIncomeValue: snapshot.fixedIncomeValue,
        totalValue: snapshot.totalValue,
      ),
    );
  }

  Future<void> updatePurchase(domain.EquityPosition position) {
    return upsertPosition(position);
  }

  Future<void> updateSale(domain.EquitySale sale) {
    return addSale(sale);
  }

  Future<void> deletePosition(String id) {
    return (delete(equityPositionRows)..where((row) => row.id.equals(id))).go();
  }

  Future<void> deleteSale(String id) {
    return (delete(equitySaleRows)..where((row) => row.id.equals(id))).go();
  }

  Future<void> deleteFixedIncome(String id) {
    return (delete(fixedIncomeRows)..where((row) => row.id.equals(id))).go();
  }

  Future<void> deletePortfolioHistorySnapshot(String id) {
    return (delete(
      portfolioHistoryRows,
    )..where((row) => row.id.equals(id))).go();
  }

  domain.Currency _parseCurrency(String code) {
    return code == 'USD' ? domain.Currency.usd : domain.Currency.mxn;
  }

  domain.FixedIncomeType _parseFixedIncomeType(String code) {
    return domain.FixedIncomeType.values.firstWhere(
      (type) => type.name == code,
      orElse: () => domain.FixedIncomeType.cetes,
    );
  }

  domain.FixedIncomeFrequency _parseFixedIncomeFrequency(String code) {
    return domain.FixedIncomeFrequency.values.firstWhere(
      (frequency) => frequency.name == code,
      orElse: () => domain.FixedIncomeFrequency.none,
    );
  }

  _TickerAggregate _aggregateTicker({
    required domain.EquityInstrument instrument,
    required List<domain.EquityPosition> purchases,
    required List<domain.EquitySale> sales,
  }) {
    final events = <_TickerEvent>[
      for (final purchase in purchases) _TickerEvent.purchase(purchase),
      for (final sale in sales) _TickerEvent.sale(sale),
    ]..sort((a, b) => a.date.compareTo(b.date));

    final tracker = domain.EquityCostTracker();

    for (final event in events) {
      if (event.purchase != null) {
        tracker.addPurchase(event.purchase!);
      } else {
        try {
          tracker.addSale(event.sale!);
        } on StateError {
          throw StateError(
            'Venta de ${event.sale!.quantity} acciones de ${instrument.ticker} '
            'sin suficiente inventario',
          );
        }
      }
    }

    final position = domain.EquityPosition(
      id: instrument.ticker,
      instrument: instrument,
      quantity: tracker.quantity,
      averagePurchasePrice: tracker.averageNativePrice,
      purchaseExchangeRateToMxn: tracker.averagePurchaseExchange,
      purchasedAt: purchases.isEmpty
          ? DateTime.fromMillisecondsSinceEpoch(0)
          : purchases
                .map((purchase) => purchase.purchasedAt)
                .reduce((a, b) => a.isBefore(b) ? a : b),
    );

    return _TickerAggregate(
      position: position,
      realizedGainInMxn: tracker.realizedGainInMxn,
    );
  }
}

class _TickerAggregate {
  final domain.EquityPosition position;
  final double realizedGainInMxn;

  _TickerAggregate({required this.position, required this.realizedGainInMxn});
}

class _TickerEvent {
  final DateTime date;
  final domain.EquityPosition? purchase;
  final domain.EquitySale? sale;

  _TickerEvent.purchase(domain.EquityPosition purchase)
    : date = purchase.purchasedAt,
      purchase = purchase,
      sale = null;

  _TickerEvent.sale(domain.EquitySale sale)
    : date = sale.soldAt,
      purchase = null,
      sale = sale;
}
