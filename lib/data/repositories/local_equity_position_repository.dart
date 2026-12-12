import '../../domain/models/equity_holding.dart';
import '../../domain/models/equity_instrument.dart';
import '../../domain/models/equity_position.dart';
import '../../domain/models/equity_quote.dart';
import '../../domain/models/equity_sale.dart';
import '../../domain/models/equity_operation.dart';
import '../../domain/repositories/equity_position_repository.dart';
import '../local/app_database.dart';

class LocalEquityPositionRepository implements EquityPositionRepository {
  LocalEquityPositionRepository(this.database);

  final AppDatabase database;

  @override
  Stream<List<EquityHolding>> watchHoldings() {
    return database.watchEquityHoldings();
  }

  @override
  Future<void> addPurchase({
    required EquityInstrument instrument,
    required EquityPosition position,
    required EquityQuote quote,
  }) {
    return database.transaction(() async {
      await database.upsertInstrument(instrument);
      await database.upsertPosition(position);
      await database.upsertQuote(quote);
    });
  }

  @override
  Future<void> deletePosition(String positionId) {
    return database.deletePosition(positionId);
  }

  @override
  Future<void> addSale(EquitySale sale) {
    return database.addSale(sale);
  }

  @override
  Future<void> deleteSale(String saleId) {
    return database.deleteSale(saleId);
  }

  @override
  Stream<List<EquityOperation>> watchOperations() {
    return database.watchOperations();
  }

  @override
  Future<void> updatePurchase(EquityPosition position) {
    return database.updatePurchase(position);
  }

  @override
  Future<void> updateSale(EquitySale sale) {
    return database.updateSale(sale);
  }
}
