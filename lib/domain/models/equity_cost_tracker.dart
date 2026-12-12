import 'equity_position.dart';
import 'equity_sale.dart';

class EquityCostTracker {
  EquityCostTracker();

  double quantity = 0;
  double averageNativePrice = 0;
  double averagePurchaseExchange = 1;
  double realizedGainInMxn = 0;

  void addPurchase(EquityPosition purchase) {
    final oldNativeCost = quantity * averageNativePrice;
    final oldMxnCost = quantity * averageNativePrice * averagePurchaseExchange;
    final newNativeCost = purchase.quantity * purchase.averagePurchasePrice;
    final newMxnCost = purchase.investedValueInMxn;

    final newQuantity = quantity + purchase.quantity;
    if (newQuantity > 0) {
      averageNativePrice = (oldNativeCost + newNativeCost) / newQuantity;
      final combinedNativeCost = oldNativeCost + newNativeCost;
      averagePurchaseExchange = combinedNativeCost == 0
          ? 1
          : (oldMxnCost + newMxnCost) / combinedNativeCost;
    }
    quantity = newQuantity;
  }

  void addSale(EquitySale sale) {
    if (sale.quantity > quantity + 0.0000001) {
      throw StateError('La venta excede la cantidad disponible');
    }

    final saleValueInMxn =
        sale.quantity * sale.salePrice * sale.saleExchangeRateToMxn;
    final costSoldInMxn =
        sale.quantity * averageNativePrice * averagePurchaseExchange;
    realizedGainInMxn += saleValueInMxn - costSoldInMxn;

    quantity -= sale.quantity;
    if (quantity <= 0.0000001) {
      quantity = 0;
      averageNativePrice = 0;
      averagePurchaseExchange = 1;
    }
  }
}
