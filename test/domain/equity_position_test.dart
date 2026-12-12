import 'package:finlur/domain/models/currency.dart';
import 'package:finlur/domain/models/equity_cost_tracker.dart';
import 'package:finlur/domain/models/equity_holding.dart';
import 'package:finlur/domain/models/equity_instrument.dart';
import 'package:finlur/domain/models/equity_position.dart';
import 'package:finlur/domain/models/equity_quote.dart';
import 'package:finlur/domain/models/portfolio_summary.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:finlur/domain/models/equity_sale.dart';

void main() {
  group('EquityPosition.fromPurchases', () {
    test('calcula la cantidad y el costo promedio ponderado', () {
      final instrument = EquityInstrument(
        ticker: 'AAPL',
        name: 'Apple',
        currency: Currency.usd,
      );

      final purchases = [
        EquityPosition(
          id: 'buy-1',
          instrument: instrument,
          quantity: 10,
          averagePurchasePrice: 100,
          purchaseExchangeRateToMxn: 20,
          purchasedAt: DateTime(2025, 1, 1),
        ),
        EquityPosition(
          id: 'buy-2',
          instrument: instrument,
          quantity: 20,
          averagePurchasePrice: 130,
          purchaseExchangeRateToMxn: 18,
          purchasedAt: DateTime(2025, 2, 1),
        ),
      ];

      final position = EquityPosition.fromPurchases(
        id: 'AAPL',
        purchases: purchases,
      );

      expect(position.quantity, 30);
      expect(position.averagePurchasePrice, closeTo(120, 0.0001));
      expect(position.purchaseExchangeRateToMxn, closeTo(18.555555, 0.001));
      expect(position.investedValueInMxn, closeTo(66800, 0.001));
    });
  });

  group('PortfolioSummary', () {
    test('el histórico suma el valor actual y las ganancias realizadas', () {
      final instrument = EquityInstrument(
        ticker: 'AAPL',
        name: 'Apple',
        currency: Currency.usd,
      );

      final position = EquityPosition(
        id: 'AAPL',
        instrument: instrument,
        quantity: 10,
        averagePurchasePrice: 100,
        purchaseExchangeRateToMxn: 1,
        purchasedAt: DateTime(2025, 1, 1),
      );

      final holding = EquityHolding(
        position: position,
        quote: EquityQuote(
          ticker: 'AAPL',
          currentPrice: 80,
          exchangeRateToMxn: 1,
          updatedAt: DateTime.now(),
        ),
        realizedGainInMxn: 20,
      );

      final summary = PortfolioSummary.fromHoldings([holding]);

      expect(summary.currentValueInMxn, 800);
      expect(summary.realizedGainInMxn, 20);
      expect(summary.historicalValueInMxn, 820);
    });
  });

  group('EquityCostTracker', () {
    test('una venta usa el costo promedio y mantiene el promedio restante', () {
      final instrument = EquityInstrument(
        ticker: 'AAPL',
        name: 'Apple',
        currency: Currency.usd,
      );

      final tracker = EquityCostTracker();
      tracker.addPurchase(
        EquityPosition(
          id: 'buy-1',
          instrument: instrument,
          quantity: 10,
          averagePurchasePrice: 100,
          purchaseExchangeRateToMxn: 1,
          purchasedAt: DateTime(2025, 1, 1),
        ),
      );
      tracker.addPurchase(
        EquityPosition(
          id: 'buy-2',
          instrument: instrument,
          quantity: 20,
          averagePurchasePrice: 130,
          purchaseExchangeRateToMxn: 1,
          purchasedAt: DateTime(2025, 2, 1),
        ),
      );

      tracker.addSale(
        EquitySale(
          id: 'sale-1',
          ticker: 'AAPL',
          quantity: 15,
          salePrice: 140,
          saleExchangeRateToMxn: 1,
          soldAt: DateTime(2025, 3, 1),
        ),
      );

      expect(tracker.quantity, 15);
      expect(tracker.averageNativePrice, closeTo(120, 0.0001));
      expect(tracker.realizedGainInMxn, closeTo(300, 0.0001));
    });
  });
}
