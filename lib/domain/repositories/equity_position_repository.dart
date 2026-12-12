import '../models/equity_holding.dart';
import '../models/equity_instrument.dart';
import '../models/equity_position.dart';
import '../models/equity_quote.dart';
import '../models/equity_sale.dart';
import '../models/equity_operation.dart';

abstract class EquityPositionRepository {
  Stream<List<EquityHolding>> watchHoldings();
  Stream<List<EquityOperation>> watchOperations();

  Future<void> addPurchase({
    required EquityInstrument instrument,
    required EquityPosition position,
    required EquityQuote quote,
  });

  Future<void> deletePosition(String positionId);

  Future<void> addSale(EquitySale sale);

  Future<void> deleteSale(String saleId);

  Future<void> updatePurchase(EquityPosition position);

  Future<void> updateSale(EquitySale sale);
}
