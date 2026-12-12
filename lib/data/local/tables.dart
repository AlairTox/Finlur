import 'package:drift/drift.dart';

class EquityInstrumentRows extends Table {
  TextColumn get ticker => text()();
  TextColumn get name => text()();
  TextColumn get currencyCode => text()();

  @override
  Set<Column<Object>> get primaryKey => {ticker};
}

class EquityPositionRows extends Table {
  TextColumn get id => text()();
  TextColumn get instrumentTicker =>
      text().references(EquityInstrumentRows, #ticker)();
  RealColumn get quantity => real()();
  RealColumn get averagePurchasePrice => real()();
  RealColumn get purchaseExchangeRateToMxn => real()();
  DateTimeColumn get purchasedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class EquityQuoteRows extends Table {
  TextColumn get ticker => text().references(EquityInstrumentRows, #ticker)();
  RealColumn get currentPrice => real()();
  RealColumn get exchangeRateToMxn => real()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {ticker};
}

class EquitySaleRows extends Table {
  TextColumn get id => text()();
  TextColumn get ticker => text().references(EquityInstrumentRows, #ticker)();
  RealColumn get quantity => real()();
  RealColumn get salePrice => real()();
  RealColumn get saleExchangeRateToMxn => real()();
  DateTimeColumn get soldAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class FixedIncomeRows extends Table {
  TextColumn get id => text()();
  TextColumn get instrumentType => text()();
  TextColumn get name => text()();
  RealColumn get purchaseAmount => real()();
  RealColumn get annualRatePercent => real()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get maturityDate => dateTime()();
  TextColumn get frequency => text()();
  TextColumn get currencyCode => text()();
  RealColumn get purchaseUdiValue => real().nullable()();
  RealColumn get currentUdiValue => real().nullable()();
  RealColumn get projectedUdiValue => real().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class PortfolioHistoryRows extends Table {
  TextColumn get id => text()();
  DateTimeColumn get date => dateTime()();
  RealColumn get equityValue => real()();
  RealColumn get fixedIncomeValue => real()();
  RealColumn get totalValue => real()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
