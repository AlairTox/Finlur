import 'equity_instrument.dart';

class EquityPosition {
  const EquityPosition({
    required this.id,
    required this.instrument,
    required this.quantity,
    required this.averagePurchasePrice,
    required this.purchaseExchangeRateToMxn,
    required this.purchasedAt,
  });

  final String id;
  final EquityInstrument instrument;
  final double quantity;
  final double averagePurchasePrice;
  final double purchaseExchangeRateToMxn;
  final DateTime purchasedAt;

  double get investedValueInMxn {
    return quantity * averagePurchasePrice * purchaseExchangeRateToMxn;
  }

  factory EquityPosition.fromPurchases({
    required String id,
    required List<EquityPosition> purchases,
  }) {
    if (purchases.isEmpty) {
      throw ArgumentError('No se puede agrupar una posición vacía');
    }

    final instrument = purchases.first.instrument;
    final quantity = purchases.fold<double>(
      0,
      (total, purchase) => total + purchase.quantity,
    );

    if (quantity == 0) {
      throw ArgumentError('La cantidad total no puede ser cero');
    }

    final nativeCost = purchases.fold<double>(
      0,
      (total, purchase) =>
          total + purchase.quantity * purchase.averagePurchasePrice,
    );

    final mxnCost = purchases.fold<double>(
      0,
      (total, purchase) => total + purchase.investedValueInMxn,
    );

    final purchasedAt = purchases
        .map((purchase) => purchase.purchasedAt)
        .reduce((first, second) => first.isBefore(second) ? first : second);

    return EquityPosition(
      id: id,
      instrument: instrument,
      quantity: quantity,
      averagePurchasePrice: nativeCost / quantity,
      purchaseExchangeRateToMxn: mxnCost / nativeCost,
      purchasedAt: purchasedAt,
    );
  }
}
