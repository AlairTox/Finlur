// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $EquityInstrumentRowsTable extends EquityInstrumentRows
    with TableInfo<$EquityInstrumentRowsTable, EquityInstrumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquityInstrumentRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tickerMeta = const VerificationMeta('ticker');
  @override
  late final GeneratedColumn<String> ticker = GeneratedColumn<String>(
    'ticker',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [ticker, name, currencyCode];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equity_instrument_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquityInstrumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ticker')) {
      context.handle(
        _tickerMeta,
        ticker.isAcceptableOrUnknown(data['ticker']!, _tickerMeta),
      );
    } else if (isInserting) {
      context.missing(_tickerMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ticker};
  @override
  EquityInstrumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquityInstrumentRow(
      ticker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ticker'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
    );
  }

  @override
  $EquityInstrumentRowsTable createAlias(String alias) {
    return $EquityInstrumentRowsTable(attachedDatabase, alias);
  }
}

class EquityInstrumentRow extends DataClass
    implements Insertable<EquityInstrumentRow> {
  final String ticker;
  final String name;
  final String currencyCode;
  const EquityInstrumentRow({
    required this.ticker,
    required this.name,
    required this.currencyCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ticker'] = Variable<String>(ticker);
    map['name'] = Variable<String>(name);
    map['currency_code'] = Variable<String>(currencyCode);
    return map;
  }

  EquityInstrumentRowsCompanion toCompanion(bool nullToAbsent) {
    return EquityInstrumentRowsCompanion(
      ticker: Value(ticker),
      name: Value(name),
      currencyCode: Value(currencyCode),
    );
  }

  factory EquityInstrumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquityInstrumentRow(
      ticker: serializer.fromJson<String>(json['ticker']),
      name: serializer.fromJson<String>(json['name']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ticker': serializer.toJson<String>(ticker),
      'name': serializer.toJson<String>(name),
      'currencyCode': serializer.toJson<String>(currencyCode),
    };
  }

  EquityInstrumentRow copyWith({
    String? ticker,
    String? name,
    String? currencyCode,
  }) => EquityInstrumentRow(
    ticker: ticker ?? this.ticker,
    name: name ?? this.name,
    currencyCode: currencyCode ?? this.currencyCode,
  );
  EquityInstrumentRow copyWithCompanion(EquityInstrumentRowsCompanion data) {
    return EquityInstrumentRow(
      ticker: data.ticker.present ? data.ticker.value : this.ticker,
      name: data.name.present ? data.name.value : this.name,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquityInstrumentRow(')
          ..write('ticker: $ticker, ')
          ..write('name: $name, ')
          ..write('currencyCode: $currencyCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ticker, name, currencyCode);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquityInstrumentRow &&
          other.ticker == this.ticker &&
          other.name == this.name &&
          other.currencyCode == this.currencyCode);
}

class EquityInstrumentRowsCompanion
    extends UpdateCompanion<EquityInstrumentRow> {
  final Value<String> ticker;
  final Value<String> name;
  final Value<String> currencyCode;
  final Value<int> rowid;
  const EquityInstrumentRowsCompanion({
    this.ticker = const Value.absent(),
    this.name = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EquityInstrumentRowsCompanion.insert({
    required String ticker,
    required String name,
    required String currencyCode,
    this.rowid = const Value.absent(),
  }) : ticker = Value(ticker),
       name = Value(name),
       currencyCode = Value(currencyCode);
  static Insertable<EquityInstrumentRow> custom({
    Expression<String>? ticker,
    Expression<String>? name,
    Expression<String>? currencyCode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ticker != null) 'ticker': ticker,
      if (name != null) 'name': name,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EquityInstrumentRowsCompanion copyWith({
    Value<String>? ticker,
    Value<String>? name,
    Value<String>? currencyCode,
    Value<int>? rowid,
  }) {
    return EquityInstrumentRowsCompanion(
      ticker: ticker ?? this.ticker,
      name: name ?? this.name,
      currencyCode: currencyCode ?? this.currencyCode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ticker.present) {
      map['ticker'] = Variable<String>(ticker.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquityInstrumentRowsCompanion(')
          ..write('ticker: $ticker, ')
          ..write('name: $name, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EquityPositionRowsTable extends EquityPositionRows
    with TableInfo<$EquityPositionRowsTable, EquityPositionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquityPositionRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentTickerMeta = const VerificationMeta(
    'instrumentTicker',
  );
  @override
  late final GeneratedColumn<String> instrumentTicker = GeneratedColumn<String>(
    'instrument_ticker',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES equity_instrument_rows (ticker)',
    ),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _averagePurchasePriceMeta =
      const VerificationMeta('averagePurchasePrice');
  @override
  late final GeneratedColumn<double> averagePurchasePrice =
      GeneratedColumn<double>(
        'average_purchase_price',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _purchaseExchangeRateToMxnMeta =
      const VerificationMeta('purchaseExchangeRateToMxn');
  @override
  late final GeneratedColumn<double> purchaseExchangeRateToMxn =
      GeneratedColumn<double>(
        'purchase_exchange_rate_to_mxn',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _purchasedAtMeta = const VerificationMeta(
    'purchasedAt',
  );
  @override
  late final GeneratedColumn<DateTime> purchasedAt = GeneratedColumn<DateTime>(
    'purchased_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentTicker,
    quantity,
    averagePurchasePrice,
    purchaseExchangeRateToMxn,
    purchasedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equity_position_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquityPositionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('instrument_ticker')) {
      context.handle(
        _instrumentTickerMeta,
        instrumentTicker.isAcceptableOrUnknown(
          data['instrument_ticker']!,
          _instrumentTickerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentTickerMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('average_purchase_price')) {
      context.handle(
        _averagePurchasePriceMeta,
        averagePurchasePrice.isAcceptableOrUnknown(
          data['average_purchase_price']!,
          _averagePurchasePriceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_averagePurchasePriceMeta);
    }
    if (data.containsKey('purchase_exchange_rate_to_mxn')) {
      context.handle(
        _purchaseExchangeRateToMxnMeta,
        purchaseExchangeRateToMxn.isAcceptableOrUnknown(
          data['purchase_exchange_rate_to_mxn']!,
          _purchaseExchangeRateToMxnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseExchangeRateToMxnMeta);
    }
    if (data.containsKey('purchased_at')) {
      context.handle(
        _purchasedAtMeta,
        purchasedAt.isAcceptableOrUnknown(
          data['purchased_at']!,
          _purchasedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchasedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EquityPositionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquityPositionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      instrumentTicker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_ticker'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      averagePurchasePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}average_purchase_price'],
      )!,
      purchaseExchangeRateToMxn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_exchange_rate_to_mxn'],
      )!,
      purchasedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchased_at'],
      )!,
    );
  }

  @override
  $EquityPositionRowsTable createAlias(String alias) {
    return $EquityPositionRowsTable(attachedDatabase, alias);
  }
}

class EquityPositionRow extends DataClass
    implements Insertable<EquityPositionRow> {
  final String id;
  final String instrumentTicker;
  final double quantity;
  final double averagePurchasePrice;
  final double purchaseExchangeRateToMxn;
  final DateTime purchasedAt;
  const EquityPositionRow({
    required this.id,
    required this.instrumentTicker,
    required this.quantity,
    required this.averagePurchasePrice,
    required this.purchaseExchangeRateToMxn,
    required this.purchasedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['instrument_ticker'] = Variable<String>(instrumentTicker);
    map['quantity'] = Variable<double>(quantity);
    map['average_purchase_price'] = Variable<double>(averagePurchasePrice);
    map['purchase_exchange_rate_to_mxn'] = Variable<double>(
      purchaseExchangeRateToMxn,
    );
    map['purchased_at'] = Variable<DateTime>(purchasedAt);
    return map;
  }

  EquityPositionRowsCompanion toCompanion(bool nullToAbsent) {
    return EquityPositionRowsCompanion(
      id: Value(id),
      instrumentTicker: Value(instrumentTicker),
      quantity: Value(quantity),
      averagePurchasePrice: Value(averagePurchasePrice),
      purchaseExchangeRateToMxn: Value(purchaseExchangeRateToMxn),
      purchasedAt: Value(purchasedAt),
    );
  }

  factory EquityPositionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquityPositionRow(
      id: serializer.fromJson<String>(json['id']),
      instrumentTicker: serializer.fromJson<String>(json['instrumentTicker']),
      quantity: serializer.fromJson<double>(json['quantity']),
      averagePurchasePrice: serializer.fromJson<double>(
        json['averagePurchasePrice'],
      ),
      purchaseExchangeRateToMxn: serializer.fromJson<double>(
        json['purchaseExchangeRateToMxn'],
      ),
      purchasedAt: serializer.fromJson<DateTime>(json['purchasedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'instrumentTicker': serializer.toJson<String>(instrumentTicker),
      'quantity': serializer.toJson<double>(quantity),
      'averagePurchasePrice': serializer.toJson<double>(averagePurchasePrice),
      'purchaseExchangeRateToMxn': serializer.toJson<double>(
        purchaseExchangeRateToMxn,
      ),
      'purchasedAt': serializer.toJson<DateTime>(purchasedAt),
    };
  }

  EquityPositionRow copyWith({
    String? id,
    String? instrumentTicker,
    double? quantity,
    double? averagePurchasePrice,
    double? purchaseExchangeRateToMxn,
    DateTime? purchasedAt,
  }) => EquityPositionRow(
    id: id ?? this.id,
    instrumentTicker: instrumentTicker ?? this.instrumentTicker,
    quantity: quantity ?? this.quantity,
    averagePurchasePrice: averagePurchasePrice ?? this.averagePurchasePrice,
    purchaseExchangeRateToMxn:
        purchaseExchangeRateToMxn ?? this.purchaseExchangeRateToMxn,
    purchasedAt: purchasedAt ?? this.purchasedAt,
  );
  EquityPositionRow copyWithCompanion(EquityPositionRowsCompanion data) {
    return EquityPositionRow(
      id: data.id.present ? data.id.value : this.id,
      instrumentTicker: data.instrumentTicker.present
          ? data.instrumentTicker.value
          : this.instrumentTicker,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      averagePurchasePrice: data.averagePurchasePrice.present
          ? data.averagePurchasePrice.value
          : this.averagePurchasePrice,
      purchaseExchangeRateToMxn: data.purchaseExchangeRateToMxn.present
          ? data.purchaseExchangeRateToMxn.value
          : this.purchaseExchangeRateToMxn,
      purchasedAt: data.purchasedAt.present
          ? data.purchasedAt.value
          : this.purchasedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquityPositionRow(')
          ..write('id: $id, ')
          ..write('instrumentTicker: $instrumentTicker, ')
          ..write('quantity: $quantity, ')
          ..write('averagePurchasePrice: $averagePurchasePrice, ')
          ..write('purchaseExchangeRateToMxn: $purchaseExchangeRateToMxn, ')
          ..write('purchasedAt: $purchasedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentTicker,
    quantity,
    averagePurchasePrice,
    purchaseExchangeRateToMxn,
    purchasedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquityPositionRow &&
          other.id == this.id &&
          other.instrumentTicker == this.instrumentTicker &&
          other.quantity == this.quantity &&
          other.averagePurchasePrice == this.averagePurchasePrice &&
          other.purchaseExchangeRateToMxn == this.purchaseExchangeRateToMxn &&
          other.purchasedAt == this.purchasedAt);
}

class EquityPositionRowsCompanion extends UpdateCompanion<EquityPositionRow> {
  final Value<String> id;
  final Value<String> instrumentTicker;
  final Value<double> quantity;
  final Value<double> averagePurchasePrice;
  final Value<double> purchaseExchangeRateToMxn;
  final Value<DateTime> purchasedAt;
  final Value<int> rowid;
  const EquityPositionRowsCompanion({
    this.id = const Value.absent(),
    this.instrumentTicker = const Value.absent(),
    this.quantity = const Value.absent(),
    this.averagePurchasePrice = const Value.absent(),
    this.purchaseExchangeRateToMxn = const Value.absent(),
    this.purchasedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EquityPositionRowsCompanion.insert({
    required String id,
    required String instrumentTicker,
    required double quantity,
    required double averagePurchasePrice,
    required double purchaseExchangeRateToMxn,
    required DateTime purchasedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       instrumentTicker = Value(instrumentTicker),
       quantity = Value(quantity),
       averagePurchasePrice = Value(averagePurchasePrice),
       purchaseExchangeRateToMxn = Value(purchaseExchangeRateToMxn),
       purchasedAt = Value(purchasedAt);
  static Insertable<EquityPositionRow> custom({
    Expression<String>? id,
    Expression<String>? instrumentTicker,
    Expression<double>? quantity,
    Expression<double>? averagePurchasePrice,
    Expression<double>? purchaseExchangeRateToMxn,
    Expression<DateTime>? purchasedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentTicker != null) 'instrument_ticker': instrumentTicker,
      if (quantity != null) 'quantity': quantity,
      if (averagePurchasePrice != null)
        'average_purchase_price': averagePurchasePrice,
      if (purchaseExchangeRateToMxn != null)
        'purchase_exchange_rate_to_mxn': purchaseExchangeRateToMxn,
      if (purchasedAt != null) 'purchased_at': purchasedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EquityPositionRowsCompanion copyWith({
    Value<String>? id,
    Value<String>? instrumentTicker,
    Value<double>? quantity,
    Value<double>? averagePurchasePrice,
    Value<double>? purchaseExchangeRateToMxn,
    Value<DateTime>? purchasedAt,
    Value<int>? rowid,
  }) {
    return EquityPositionRowsCompanion(
      id: id ?? this.id,
      instrumentTicker: instrumentTicker ?? this.instrumentTicker,
      quantity: quantity ?? this.quantity,
      averagePurchasePrice: averagePurchasePrice ?? this.averagePurchasePrice,
      purchaseExchangeRateToMxn:
          purchaseExchangeRateToMxn ?? this.purchaseExchangeRateToMxn,
      purchasedAt: purchasedAt ?? this.purchasedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (instrumentTicker.present) {
      map['instrument_ticker'] = Variable<String>(instrumentTicker.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (averagePurchasePrice.present) {
      map['average_purchase_price'] = Variable<double>(
        averagePurchasePrice.value,
      );
    }
    if (purchaseExchangeRateToMxn.present) {
      map['purchase_exchange_rate_to_mxn'] = Variable<double>(
        purchaseExchangeRateToMxn.value,
      );
    }
    if (purchasedAt.present) {
      map['purchased_at'] = Variable<DateTime>(purchasedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquityPositionRowsCompanion(')
          ..write('id: $id, ')
          ..write('instrumentTicker: $instrumentTicker, ')
          ..write('quantity: $quantity, ')
          ..write('averagePurchasePrice: $averagePurchasePrice, ')
          ..write('purchaseExchangeRateToMxn: $purchaseExchangeRateToMxn, ')
          ..write('purchasedAt: $purchasedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EquityQuoteRowsTable extends EquityQuoteRows
    with TableInfo<$EquityQuoteRowsTable, EquityQuoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquityQuoteRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tickerMeta = const VerificationMeta('ticker');
  @override
  late final GeneratedColumn<String> ticker = GeneratedColumn<String>(
    'ticker',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES equity_instrument_rows (ticker)',
    ),
  );
  static const VerificationMeta _currentPriceMeta = const VerificationMeta(
    'currentPrice',
  );
  @override
  late final GeneratedColumn<double> currentPrice = GeneratedColumn<double>(
    'current_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exchangeRateToMxnMeta = const VerificationMeta(
    'exchangeRateToMxn',
  );
  @override
  late final GeneratedColumn<double> exchangeRateToMxn =
      GeneratedColumn<double>(
        'exchange_rate_to_mxn',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ticker,
    currentPrice,
    exchangeRateToMxn,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equity_quote_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquityQuoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ticker')) {
      context.handle(
        _tickerMeta,
        ticker.isAcceptableOrUnknown(data['ticker']!, _tickerMeta),
      );
    } else if (isInserting) {
      context.missing(_tickerMeta);
    }
    if (data.containsKey('current_price')) {
      context.handle(
        _currentPriceMeta,
        currentPrice.isAcceptableOrUnknown(
          data['current_price']!,
          _currentPriceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentPriceMeta);
    }
    if (data.containsKey('exchange_rate_to_mxn')) {
      context.handle(
        _exchangeRateToMxnMeta,
        exchangeRateToMxn.isAcceptableOrUnknown(
          data['exchange_rate_to_mxn']!,
          _exchangeRateToMxnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exchangeRateToMxnMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ticker};
  @override
  EquityQuoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquityQuoteRow(
      ticker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ticker'],
      )!,
      currentPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_price'],
      )!,
      exchangeRateToMxn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}exchange_rate_to_mxn'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $EquityQuoteRowsTable createAlias(String alias) {
    return $EquityQuoteRowsTable(attachedDatabase, alias);
  }
}

class EquityQuoteRow extends DataClass implements Insertable<EquityQuoteRow> {
  final String ticker;
  final double currentPrice;
  final double exchangeRateToMxn;
  final DateTime updatedAt;
  const EquityQuoteRow({
    required this.ticker,
    required this.currentPrice,
    required this.exchangeRateToMxn,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ticker'] = Variable<String>(ticker);
    map['current_price'] = Variable<double>(currentPrice);
    map['exchange_rate_to_mxn'] = Variable<double>(exchangeRateToMxn);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  EquityQuoteRowsCompanion toCompanion(bool nullToAbsent) {
    return EquityQuoteRowsCompanion(
      ticker: Value(ticker),
      currentPrice: Value(currentPrice),
      exchangeRateToMxn: Value(exchangeRateToMxn),
      updatedAt: Value(updatedAt),
    );
  }

  factory EquityQuoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquityQuoteRow(
      ticker: serializer.fromJson<String>(json['ticker']),
      currentPrice: serializer.fromJson<double>(json['currentPrice']),
      exchangeRateToMxn: serializer.fromJson<double>(json['exchangeRateToMxn']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ticker': serializer.toJson<String>(ticker),
      'currentPrice': serializer.toJson<double>(currentPrice),
      'exchangeRateToMxn': serializer.toJson<double>(exchangeRateToMxn),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  EquityQuoteRow copyWith({
    String? ticker,
    double? currentPrice,
    double? exchangeRateToMxn,
    DateTime? updatedAt,
  }) => EquityQuoteRow(
    ticker: ticker ?? this.ticker,
    currentPrice: currentPrice ?? this.currentPrice,
    exchangeRateToMxn: exchangeRateToMxn ?? this.exchangeRateToMxn,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  EquityQuoteRow copyWithCompanion(EquityQuoteRowsCompanion data) {
    return EquityQuoteRow(
      ticker: data.ticker.present ? data.ticker.value : this.ticker,
      currentPrice: data.currentPrice.present
          ? data.currentPrice.value
          : this.currentPrice,
      exchangeRateToMxn: data.exchangeRateToMxn.present
          ? data.exchangeRateToMxn.value
          : this.exchangeRateToMxn,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquityQuoteRow(')
          ..write('ticker: $ticker, ')
          ..write('currentPrice: $currentPrice, ')
          ..write('exchangeRateToMxn: $exchangeRateToMxn, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(ticker, currentPrice, exchangeRateToMxn, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquityQuoteRow &&
          other.ticker == this.ticker &&
          other.currentPrice == this.currentPrice &&
          other.exchangeRateToMxn == this.exchangeRateToMxn &&
          other.updatedAt == this.updatedAt);
}

class EquityQuoteRowsCompanion extends UpdateCompanion<EquityQuoteRow> {
  final Value<String> ticker;
  final Value<double> currentPrice;
  final Value<double> exchangeRateToMxn;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const EquityQuoteRowsCompanion({
    this.ticker = const Value.absent(),
    this.currentPrice = const Value.absent(),
    this.exchangeRateToMxn = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EquityQuoteRowsCompanion.insert({
    required String ticker,
    required double currentPrice,
    required double exchangeRateToMxn,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : ticker = Value(ticker),
       currentPrice = Value(currentPrice),
       exchangeRateToMxn = Value(exchangeRateToMxn),
       updatedAt = Value(updatedAt);
  static Insertable<EquityQuoteRow> custom({
    Expression<String>? ticker,
    Expression<double>? currentPrice,
    Expression<double>? exchangeRateToMxn,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (ticker != null) 'ticker': ticker,
      if (currentPrice != null) 'current_price': currentPrice,
      if (exchangeRateToMxn != null) 'exchange_rate_to_mxn': exchangeRateToMxn,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EquityQuoteRowsCompanion copyWith({
    Value<String>? ticker,
    Value<double>? currentPrice,
    Value<double>? exchangeRateToMxn,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return EquityQuoteRowsCompanion(
      ticker: ticker ?? this.ticker,
      currentPrice: currentPrice ?? this.currentPrice,
      exchangeRateToMxn: exchangeRateToMxn ?? this.exchangeRateToMxn,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ticker.present) {
      map['ticker'] = Variable<String>(ticker.value);
    }
    if (currentPrice.present) {
      map['current_price'] = Variable<double>(currentPrice.value);
    }
    if (exchangeRateToMxn.present) {
      map['exchange_rate_to_mxn'] = Variable<double>(exchangeRateToMxn.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquityQuoteRowsCompanion(')
          ..write('ticker: $ticker, ')
          ..write('currentPrice: $currentPrice, ')
          ..write('exchangeRateToMxn: $exchangeRateToMxn, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EquitySaleRowsTable extends EquitySaleRows
    with TableInfo<$EquitySaleRowsTable, EquitySaleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EquitySaleRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tickerMeta = const VerificationMeta('ticker');
  @override
  late final GeneratedColumn<String> ticker = GeneratedColumn<String>(
    'ticker',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES equity_instrument_rows (ticker)',
    ),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _salePriceMeta = const VerificationMeta(
    'salePrice',
  );
  @override
  late final GeneratedColumn<double> salePrice = GeneratedColumn<double>(
    'sale_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saleExchangeRateToMxnMeta =
      const VerificationMeta('saleExchangeRateToMxn');
  @override
  late final GeneratedColumn<double> saleExchangeRateToMxn =
      GeneratedColumn<double>(
        'sale_exchange_rate_to_mxn',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _soldAtMeta = const VerificationMeta('soldAt');
  @override
  late final GeneratedColumn<DateTime> soldAt = GeneratedColumn<DateTime>(
    'sold_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    ticker,
    quantity,
    salePrice,
    saleExchangeRateToMxn,
    soldAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'equity_sale_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<EquitySaleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('ticker')) {
      context.handle(
        _tickerMeta,
        ticker.isAcceptableOrUnknown(data['ticker']!, _tickerMeta),
      );
    } else if (isInserting) {
      context.missing(_tickerMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('sale_price')) {
      context.handle(
        _salePriceMeta,
        salePrice.isAcceptableOrUnknown(data['sale_price']!, _salePriceMeta),
      );
    } else if (isInserting) {
      context.missing(_salePriceMeta);
    }
    if (data.containsKey('sale_exchange_rate_to_mxn')) {
      context.handle(
        _saleExchangeRateToMxnMeta,
        saleExchangeRateToMxn.isAcceptableOrUnknown(
          data['sale_exchange_rate_to_mxn']!,
          _saleExchangeRateToMxnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_saleExchangeRateToMxnMeta);
    }
    if (data.containsKey('sold_at')) {
      context.handle(
        _soldAtMeta,
        soldAt.isAcceptableOrUnknown(data['sold_at']!, _soldAtMeta),
      );
    } else if (isInserting) {
      context.missing(_soldAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EquitySaleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EquitySaleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      ticker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ticker'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      salePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sale_price'],
      )!,
      saleExchangeRateToMxn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sale_exchange_rate_to_mxn'],
      )!,
      soldAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sold_at'],
      )!,
    );
  }

  @override
  $EquitySaleRowsTable createAlias(String alias) {
    return $EquitySaleRowsTable(attachedDatabase, alias);
  }
}

class EquitySaleRow extends DataClass implements Insertable<EquitySaleRow> {
  final String id;
  final String ticker;
  final double quantity;
  final double salePrice;
  final double saleExchangeRateToMxn;
  final DateTime soldAt;
  const EquitySaleRow({
    required this.id,
    required this.ticker,
    required this.quantity,
    required this.salePrice,
    required this.saleExchangeRateToMxn,
    required this.soldAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['ticker'] = Variable<String>(ticker);
    map['quantity'] = Variable<double>(quantity);
    map['sale_price'] = Variable<double>(salePrice);
    map['sale_exchange_rate_to_mxn'] = Variable<double>(saleExchangeRateToMxn);
    map['sold_at'] = Variable<DateTime>(soldAt);
    return map;
  }

  EquitySaleRowsCompanion toCompanion(bool nullToAbsent) {
    return EquitySaleRowsCompanion(
      id: Value(id),
      ticker: Value(ticker),
      quantity: Value(quantity),
      salePrice: Value(salePrice),
      saleExchangeRateToMxn: Value(saleExchangeRateToMxn),
      soldAt: Value(soldAt),
    );
  }

  factory EquitySaleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EquitySaleRow(
      id: serializer.fromJson<String>(json['id']),
      ticker: serializer.fromJson<String>(json['ticker']),
      quantity: serializer.fromJson<double>(json['quantity']),
      salePrice: serializer.fromJson<double>(json['salePrice']),
      saleExchangeRateToMxn: serializer.fromJson<double>(
        json['saleExchangeRateToMxn'],
      ),
      soldAt: serializer.fromJson<DateTime>(json['soldAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'ticker': serializer.toJson<String>(ticker),
      'quantity': serializer.toJson<double>(quantity),
      'salePrice': serializer.toJson<double>(salePrice),
      'saleExchangeRateToMxn': serializer.toJson<double>(saleExchangeRateToMxn),
      'soldAt': serializer.toJson<DateTime>(soldAt),
    };
  }

  EquitySaleRow copyWith({
    String? id,
    String? ticker,
    double? quantity,
    double? salePrice,
    double? saleExchangeRateToMxn,
    DateTime? soldAt,
  }) => EquitySaleRow(
    id: id ?? this.id,
    ticker: ticker ?? this.ticker,
    quantity: quantity ?? this.quantity,
    salePrice: salePrice ?? this.salePrice,
    saleExchangeRateToMxn: saleExchangeRateToMxn ?? this.saleExchangeRateToMxn,
    soldAt: soldAt ?? this.soldAt,
  );
  EquitySaleRow copyWithCompanion(EquitySaleRowsCompanion data) {
    return EquitySaleRow(
      id: data.id.present ? data.id.value : this.id,
      ticker: data.ticker.present ? data.ticker.value : this.ticker,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      salePrice: data.salePrice.present ? data.salePrice.value : this.salePrice,
      saleExchangeRateToMxn: data.saleExchangeRateToMxn.present
          ? data.saleExchangeRateToMxn.value
          : this.saleExchangeRateToMxn,
      soldAt: data.soldAt.present ? data.soldAt.value : this.soldAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EquitySaleRow(')
          ..write('id: $id, ')
          ..write('ticker: $ticker, ')
          ..write('quantity: $quantity, ')
          ..write('salePrice: $salePrice, ')
          ..write('saleExchangeRateToMxn: $saleExchangeRateToMxn, ')
          ..write('soldAt: $soldAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    ticker,
    quantity,
    salePrice,
    saleExchangeRateToMxn,
    soldAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EquitySaleRow &&
          other.id == this.id &&
          other.ticker == this.ticker &&
          other.quantity == this.quantity &&
          other.salePrice == this.salePrice &&
          other.saleExchangeRateToMxn == this.saleExchangeRateToMxn &&
          other.soldAt == this.soldAt);
}

class EquitySaleRowsCompanion extends UpdateCompanion<EquitySaleRow> {
  final Value<String> id;
  final Value<String> ticker;
  final Value<double> quantity;
  final Value<double> salePrice;
  final Value<double> saleExchangeRateToMxn;
  final Value<DateTime> soldAt;
  final Value<int> rowid;
  const EquitySaleRowsCompanion({
    this.id = const Value.absent(),
    this.ticker = const Value.absent(),
    this.quantity = const Value.absent(),
    this.salePrice = const Value.absent(),
    this.saleExchangeRateToMxn = const Value.absent(),
    this.soldAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EquitySaleRowsCompanion.insert({
    required String id,
    required String ticker,
    required double quantity,
    required double salePrice,
    required double saleExchangeRateToMxn,
    required DateTime soldAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       ticker = Value(ticker),
       quantity = Value(quantity),
       salePrice = Value(salePrice),
       saleExchangeRateToMxn = Value(saleExchangeRateToMxn),
       soldAt = Value(soldAt);
  static Insertable<EquitySaleRow> custom({
    Expression<String>? id,
    Expression<String>? ticker,
    Expression<double>? quantity,
    Expression<double>? salePrice,
    Expression<double>? saleExchangeRateToMxn,
    Expression<DateTime>? soldAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (ticker != null) 'ticker': ticker,
      if (quantity != null) 'quantity': quantity,
      if (salePrice != null) 'sale_price': salePrice,
      if (saleExchangeRateToMxn != null)
        'sale_exchange_rate_to_mxn': saleExchangeRateToMxn,
      if (soldAt != null) 'sold_at': soldAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EquitySaleRowsCompanion copyWith({
    Value<String>? id,
    Value<String>? ticker,
    Value<double>? quantity,
    Value<double>? salePrice,
    Value<double>? saleExchangeRateToMxn,
    Value<DateTime>? soldAt,
    Value<int>? rowid,
  }) {
    return EquitySaleRowsCompanion(
      id: id ?? this.id,
      ticker: ticker ?? this.ticker,
      quantity: quantity ?? this.quantity,
      salePrice: salePrice ?? this.salePrice,
      saleExchangeRateToMxn:
          saleExchangeRateToMxn ?? this.saleExchangeRateToMxn,
      soldAt: soldAt ?? this.soldAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (ticker.present) {
      map['ticker'] = Variable<String>(ticker.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (salePrice.present) {
      map['sale_price'] = Variable<double>(salePrice.value);
    }
    if (saleExchangeRateToMxn.present) {
      map['sale_exchange_rate_to_mxn'] = Variable<double>(
        saleExchangeRateToMxn.value,
      );
    }
    if (soldAt.present) {
      map['sold_at'] = Variable<DateTime>(soldAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EquitySaleRowsCompanion(')
          ..write('id: $id, ')
          ..write('ticker: $ticker, ')
          ..write('quantity: $quantity, ')
          ..write('salePrice: $salePrice, ')
          ..write('saleExchangeRateToMxn: $saleExchangeRateToMxn, ')
          ..write('soldAt: $soldAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FixedIncomeRowsTable extends FixedIncomeRows
    with TableInfo<$FixedIncomeRowsTable, FixedIncomeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FixedIncomeRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _instrumentTypeMeta = const VerificationMeta(
    'instrumentType',
  );
  @override
  late final GeneratedColumn<String> instrumentType = GeneratedColumn<String>(
    'instrument_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseAmountMeta = const VerificationMeta(
    'purchaseAmount',
  );
  @override
  late final GeneratedColumn<double> purchaseAmount = GeneratedColumn<double>(
    'purchase_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _annualRatePercentMeta = const VerificationMeta(
    'annualRatePercent',
  );
  @override
  late final GeneratedColumn<double> annualRatePercent =
      GeneratedColumn<double>(
        'annual_rate_percent',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maturityDateMeta = const VerificationMeta(
    'maturityDate',
  );
  @override
  late final GeneratedColumn<DateTime> maturityDate = GeneratedColumn<DateTime>(
    'maturity_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseUdiValueMeta = const VerificationMeta(
    'purchaseUdiValue',
  );
  @override
  late final GeneratedColumn<double> purchaseUdiValue = GeneratedColumn<double>(
    'purchase_udi_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentUdiValueMeta = const VerificationMeta(
    'currentUdiValue',
  );
  @override
  late final GeneratedColumn<double> currentUdiValue = GeneratedColumn<double>(
    'current_udi_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _projectedUdiValueMeta = const VerificationMeta(
    'projectedUdiValue',
  );
  @override
  late final GeneratedColumn<double> projectedUdiValue =
      GeneratedColumn<double>(
        'projected_udi_value',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    instrumentType,
    name,
    purchaseAmount,
    annualRatePercent,
    startDate,
    maturityDate,
    frequency,
    currencyCode,
    purchaseUdiValue,
    currentUdiValue,
    projectedUdiValue,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fixed_income_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<FixedIncomeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('instrument_type')) {
      context.handle(
        _instrumentTypeMeta,
        instrumentType.isAcceptableOrUnknown(
          data['instrument_type']!,
          _instrumentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instrumentTypeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('purchase_amount')) {
      context.handle(
        _purchaseAmountMeta,
        purchaseAmount.isAcceptableOrUnknown(
          data['purchase_amount']!,
          _purchaseAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseAmountMeta);
    }
    if (data.containsKey('annual_rate_percent')) {
      context.handle(
        _annualRatePercentMeta,
        annualRatePercent.isAcceptableOrUnknown(
          data['annual_rate_percent']!,
          _annualRatePercentMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_annualRatePercentMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('maturity_date')) {
      context.handle(
        _maturityDateMeta,
        maturityDate.isAcceptableOrUnknown(
          data['maturity_date']!,
          _maturityDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maturityDateMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('purchase_udi_value')) {
      context.handle(
        _purchaseUdiValueMeta,
        purchaseUdiValue.isAcceptableOrUnknown(
          data['purchase_udi_value']!,
          _purchaseUdiValueMeta,
        ),
      );
    }
    if (data.containsKey('current_udi_value')) {
      context.handle(
        _currentUdiValueMeta,
        currentUdiValue.isAcceptableOrUnknown(
          data['current_udi_value']!,
          _currentUdiValueMeta,
        ),
      );
    }
    if (data.containsKey('projected_udi_value')) {
      context.handle(
        _projectedUdiValueMeta,
        projectedUdiValue.isAcceptableOrUnknown(
          data['projected_udi_value']!,
          _projectedUdiValueMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FixedIncomeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FixedIncomeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      instrumentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instrument_type'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      purchaseAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_amount'],
      )!,
      annualRatePercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}annual_rate_percent'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      maturityDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}maturity_date'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      purchaseUdiValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}purchase_udi_value'],
      ),
      currentUdiValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_udi_value'],
      ),
      projectedUdiValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}projected_udi_value'],
      ),
    );
  }

  @override
  $FixedIncomeRowsTable createAlias(String alias) {
    return $FixedIncomeRowsTable(attachedDatabase, alias);
  }
}

class FixedIncomeRow extends DataClass implements Insertable<FixedIncomeRow> {
  final String id;
  final String instrumentType;
  final String name;
  final double purchaseAmount;
  final double annualRatePercent;
  final DateTime startDate;
  final DateTime maturityDate;
  final String frequency;
  final String currencyCode;
  final double? purchaseUdiValue;
  final double? currentUdiValue;
  final double? projectedUdiValue;
  const FixedIncomeRow({
    required this.id,
    required this.instrumentType,
    required this.name,
    required this.purchaseAmount,
    required this.annualRatePercent,
    required this.startDate,
    required this.maturityDate,
    required this.frequency,
    required this.currencyCode,
    this.purchaseUdiValue,
    this.currentUdiValue,
    this.projectedUdiValue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['instrument_type'] = Variable<String>(instrumentType);
    map['name'] = Variable<String>(name);
    map['purchase_amount'] = Variable<double>(purchaseAmount);
    map['annual_rate_percent'] = Variable<double>(annualRatePercent);
    map['start_date'] = Variable<DateTime>(startDate);
    map['maturity_date'] = Variable<DateTime>(maturityDate);
    map['frequency'] = Variable<String>(frequency);
    map['currency_code'] = Variable<String>(currencyCode);
    if (!nullToAbsent || purchaseUdiValue != null) {
      map['purchase_udi_value'] = Variable<double>(purchaseUdiValue);
    }
    if (!nullToAbsent || currentUdiValue != null) {
      map['current_udi_value'] = Variable<double>(currentUdiValue);
    }
    if (!nullToAbsent || projectedUdiValue != null) {
      map['projected_udi_value'] = Variable<double>(projectedUdiValue);
    }
    return map;
  }

  FixedIncomeRowsCompanion toCompanion(bool nullToAbsent) {
    return FixedIncomeRowsCompanion(
      id: Value(id),
      instrumentType: Value(instrumentType),
      name: Value(name),
      purchaseAmount: Value(purchaseAmount),
      annualRatePercent: Value(annualRatePercent),
      startDate: Value(startDate),
      maturityDate: Value(maturityDate),
      frequency: Value(frequency),
      currencyCode: Value(currencyCode),
      purchaseUdiValue: purchaseUdiValue == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseUdiValue),
      currentUdiValue: currentUdiValue == null && nullToAbsent
          ? const Value.absent()
          : Value(currentUdiValue),
      projectedUdiValue: projectedUdiValue == null && nullToAbsent
          ? const Value.absent()
          : Value(projectedUdiValue),
    );
  }

  factory FixedIncomeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FixedIncomeRow(
      id: serializer.fromJson<String>(json['id']),
      instrumentType: serializer.fromJson<String>(json['instrumentType']),
      name: serializer.fromJson<String>(json['name']),
      purchaseAmount: serializer.fromJson<double>(json['purchaseAmount']),
      annualRatePercent: serializer.fromJson<double>(json['annualRatePercent']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      maturityDate: serializer.fromJson<DateTime>(json['maturityDate']),
      frequency: serializer.fromJson<String>(json['frequency']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      purchaseUdiValue: serializer.fromJson<double?>(json['purchaseUdiValue']),
      currentUdiValue: serializer.fromJson<double?>(json['currentUdiValue']),
      projectedUdiValue: serializer.fromJson<double?>(
        json['projectedUdiValue'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'instrumentType': serializer.toJson<String>(instrumentType),
      'name': serializer.toJson<String>(name),
      'purchaseAmount': serializer.toJson<double>(purchaseAmount),
      'annualRatePercent': serializer.toJson<double>(annualRatePercent),
      'startDate': serializer.toJson<DateTime>(startDate),
      'maturityDate': serializer.toJson<DateTime>(maturityDate),
      'frequency': serializer.toJson<String>(frequency),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'purchaseUdiValue': serializer.toJson<double?>(purchaseUdiValue),
      'currentUdiValue': serializer.toJson<double?>(currentUdiValue),
      'projectedUdiValue': serializer.toJson<double?>(projectedUdiValue),
    };
  }

  FixedIncomeRow copyWith({
    String? id,
    String? instrumentType,
    String? name,
    double? purchaseAmount,
    double? annualRatePercent,
    DateTime? startDate,
    DateTime? maturityDate,
    String? frequency,
    String? currencyCode,
    Value<double?> purchaseUdiValue = const Value.absent(),
    Value<double?> currentUdiValue = const Value.absent(),
    Value<double?> projectedUdiValue = const Value.absent(),
  }) => FixedIncomeRow(
    id: id ?? this.id,
    instrumentType: instrumentType ?? this.instrumentType,
    name: name ?? this.name,
    purchaseAmount: purchaseAmount ?? this.purchaseAmount,
    annualRatePercent: annualRatePercent ?? this.annualRatePercent,
    startDate: startDate ?? this.startDate,
    maturityDate: maturityDate ?? this.maturityDate,
    frequency: frequency ?? this.frequency,
    currencyCode: currencyCode ?? this.currencyCode,
    purchaseUdiValue: purchaseUdiValue.present
        ? purchaseUdiValue.value
        : this.purchaseUdiValue,
    currentUdiValue: currentUdiValue.present
        ? currentUdiValue.value
        : this.currentUdiValue,
    projectedUdiValue: projectedUdiValue.present
        ? projectedUdiValue.value
        : this.projectedUdiValue,
  );
  FixedIncomeRow copyWithCompanion(FixedIncomeRowsCompanion data) {
    return FixedIncomeRow(
      id: data.id.present ? data.id.value : this.id,
      instrumentType: data.instrumentType.present
          ? data.instrumentType.value
          : this.instrumentType,
      name: data.name.present ? data.name.value : this.name,
      purchaseAmount: data.purchaseAmount.present
          ? data.purchaseAmount.value
          : this.purchaseAmount,
      annualRatePercent: data.annualRatePercent.present
          ? data.annualRatePercent.value
          : this.annualRatePercent,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      maturityDate: data.maturityDate.present
          ? data.maturityDate.value
          : this.maturityDate,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      purchaseUdiValue: data.purchaseUdiValue.present
          ? data.purchaseUdiValue.value
          : this.purchaseUdiValue,
      currentUdiValue: data.currentUdiValue.present
          ? data.currentUdiValue.value
          : this.currentUdiValue,
      projectedUdiValue: data.projectedUdiValue.present
          ? data.projectedUdiValue.value
          : this.projectedUdiValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FixedIncomeRow(')
          ..write('id: $id, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('name: $name, ')
          ..write('purchaseAmount: $purchaseAmount, ')
          ..write('annualRatePercent: $annualRatePercent, ')
          ..write('startDate: $startDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('frequency: $frequency, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('purchaseUdiValue: $purchaseUdiValue, ')
          ..write('currentUdiValue: $currentUdiValue, ')
          ..write('projectedUdiValue: $projectedUdiValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    instrumentType,
    name,
    purchaseAmount,
    annualRatePercent,
    startDate,
    maturityDate,
    frequency,
    currencyCode,
    purchaseUdiValue,
    currentUdiValue,
    projectedUdiValue,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FixedIncomeRow &&
          other.id == this.id &&
          other.instrumentType == this.instrumentType &&
          other.name == this.name &&
          other.purchaseAmount == this.purchaseAmount &&
          other.annualRatePercent == this.annualRatePercent &&
          other.startDate == this.startDate &&
          other.maturityDate == this.maturityDate &&
          other.frequency == this.frequency &&
          other.currencyCode == this.currencyCode &&
          other.purchaseUdiValue == this.purchaseUdiValue &&
          other.currentUdiValue == this.currentUdiValue &&
          other.projectedUdiValue == this.projectedUdiValue);
}

class FixedIncomeRowsCompanion extends UpdateCompanion<FixedIncomeRow> {
  final Value<String> id;
  final Value<String> instrumentType;
  final Value<String> name;
  final Value<double> purchaseAmount;
  final Value<double> annualRatePercent;
  final Value<DateTime> startDate;
  final Value<DateTime> maturityDate;
  final Value<String> frequency;
  final Value<String> currencyCode;
  final Value<double?> purchaseUdiValue;
  final Value<double?> currentUdiValue;
  final Value<double?> projectedUdiValue;
  final Value<int> rowid;
  const FixedIncomeRowsCompanion({
    this.id = const Value.absent(),
    this.instrumentType = const Value.absent(),
    this.name = const Value.absent(),
    this.purchaseAmount = const Value.absent(),
    this.annualRatePercent = const Value.absent(),
    this.startDate = const Value.absent(),
    this.maturityDate = const Value.absent(),
    this.frequency = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.purchaseUdiValue = const Value.absent(),
    this.currentUdiValue = const Value.absent(),
    this.projectedUdiValue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FixedIncomeRowsCompanion.insert({
    required String id,
    required String instrumentType,
    required String name,
    required double purchaseAmount,
    required double annualRatePercent,
    required DateTime startDate,
    required DateTime maturityDate,
    required String frequency,
    required String currencyCode,
    this.purchaseUdiValue = const Value.absent(),
    this.currentUdiValue = const Value.absent(),
    this.projectedUdiValue = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       instrumentType = Value(instrumentType),
       name = Value(name),
       purchaseAmount = Value(purchaseAmount),
       annualRatePercent = Value(annualRatePercent),
       startDate = Value(startDate),
       maturityDate = Value(maturityDate),
       frequency = Value(frequency),
       currencyCode = Value(currencyCode);
  static Insertable<FixedIncomeRow> custom({
    Expression<String>? id,
    Expression<String>? instrumentType,
    Expression<String>? name,
    Expression<double>? purchaseAmount,
    Expression<double>? annualRatePercent,
    Expression<DateTime>? startDate,
    Expression<DateTime>? maturityDate,
    Expression<String>? frequency,
    Expression<String>? currencyCode,
    Expression<double>? purchaseUdiValue,
    Expression<double>? currentUdiValue,
    Expression<double>? projectedUdiValue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (instrumentType != null) 'instrument_type': instrumentType,
      if (name != null) 'name': name,
      if (purchaseAmount != null) 'purchase_amount': purchaseAmount,
      if (annualRatePercent != null) 'annual_rate_percent': annualRatePercent,
      if (startDate != null) 'start_date': startDate,
      if (maturityDate != null) 'maturity_date': maturityDate,
      if (frequency != null) 'frequency': frequency,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (purchaseUdiValue != null) 'purchase_udi_value': purchaseUdiValue,
      if (currentUdiValue != null) 'current_udi_value': currentUdiValue,
      if (projectedUdiValue != null) 'projected_udi_value': projectedUdiValue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FixedIncomeRowsCompanion copyWith({
    Value<String>? id,
    Value<String>? instrumentType,
    Value<String>? name,
    Value<double>? purchaseAmount,
    Value<double>? annualRatePercent,
    Value<DateTime>? startDate,
    Value<DateTime>? maturityDate,
    Value<String>? frequency,
    Value<String>? currencyCode,
    Value<double?>? purchaseUdiValue,
    Value<double?>? currentUdiValue,
    Value<double?>? projectedUdiValue,
    Value<int>? rowid,
  }) {
    return FixedIncomeRowsCompanion(
      id: id ?? this.id,
      instrumentType: instrumentType ?? this.instrumentType,
      name: name ?? this.name,
      purchaseAmount: purchaseAmount ?? this.purchaseAmount,
      annualRatePercent: annualRatePercent ?? this.annualRatePercent,
      startDate: startDate ?? this.startDate,
      maturityDate: maturityDate ?? this.maturityDate,
      frequency: frequency ?? this.frequency,
      currencyCode: currencyCode ?? this.currencyCode,
      purchaseUdiValue: purchaseUdiValue ?? this.purchaseUdiValue,
      currentUdiValue: currentUdiValue ?? this.currentUdiValue,
      projectedUdiValue: projectedUdiValue ?? this.projectedUdiValue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (instrumentType.present) {
      map['instrument_type'] = Variable<String>(instrumentType.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (purchaseAmount.present) {
      map['purchase_amount'] = Variable<double>(purchaseAmount.value);
    }
    if (annualRatePercent.present) {
      map['annual_rate_percent'] = Variable<double>(annualRatePercent.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (maturityDate.present) {
      map['maturity_date'] = Variable<DateTime>(maturityDate.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (purchaseUdiValue.present) {
      map['purchase_udi_value'] = Variable<double>(purchaseUdiValue.value);
    }
    if (currentUdiValue.present) {
      map['current_udi_value'] = Variable<double>(currentUdiValue.value);
    }
    if (projectedUdiValue.present) {
      map['projected_udi_value'] = Variable<double>(projectedUdiValue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FixedIncomeRowsCompanion(')
          ..write('id: $id, ')
          ..write('instrumentType: $instrumentType, ')
          ..write('name: $name, ')
          ..write('purchaseAmount: $purchaseAmount, ')
          ..write('annualRatePercent: $annualRatePercent, ')
          ..write('startDate: $startDate, ')
          ..write('maturityDate: $maturityDate, ')
          ..write('frequency: $frequency, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('purchaseUdiValue: $purchaseUdiValue, ')
          ..write('currentUdiValue: $currentUdiValue, ')
          ..write('projectedUdiValue: $projectedUdiValue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PortfolioHistoryRowsTable extends PortfolioHistoryRows
    with TableInfo<$PortfolioHistoryRowsTable, PortfolioHistoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PortfolioHistoryRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _equityValueMeta = const VerificationMeta(
    'equityValue',
  );
  @override
  late final GeneratedColumn<double> equityValue = GeneratedColumn<double>(
    'equity_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fixedIncomeValueMeta = const VerificationMeta(
    'fixedIncomeValue',
  );
  @override
  late final GeneratedColumn<double> fixedIncomeValue = GeneratedColumn<double>(
    'fixed_income_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalValueMeta = const VerificationMeta(
    'totalValue',
  );
  @override
  late final GeneratedColumn<double> totalValue = GeneratedColumn<double>(
    'total_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    equityValue,
    fixedIncomeValue,
    totalValue,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'portfolio_history_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<PortfolioHistoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('equity_value')) {
      context.handle(
        _equityValueMeta,
        equityValue.isAcceptableOrUnknown(
          data['equity_value']!,
          _equityValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_equityValueMeta);
    }
    if (data.containsKey('fixed_income_value')) {
      context.handle(
        _fixedIncomeValueMeta,
        fixedIncomeValue.isAcceptableOrUnknown(
          data['fixed_income_value']!,
          _fixedIncomeValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fixedIncomeValueMeta);
    }
    if (data.containsKey('total_value')) {
      context.handle(
        _totalValueMeta,
        totalValue.isAcceptableOrUnknown(data['total_value']!, _totalValueMeta),
      );
    } else if (isInserting) {
      context.missing(_totalValueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PortfolioHistoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PortfolioHistoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      equityValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}equity_value'],
      )!,
      fixedIncomeValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fixed_income_value'],
      )!,
      totalValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_value'],
      )!,
    );
  }

  @override
  $PortfolioHistoryRowsTable createAlias(String alias) {
    return $PortfolioHistoryRowsTable(attachedDatabase, alias);
  }
}

class PortfolioHistoryRow extends DataClass
    implements Insertable<PortfolioHistoryRow> {
  final String id;
  final DateTime date;
  final double equityValue;
  final double fixedIncomeValue;
  final double totalValue;
  const PortfolioHistoryRow({
    required this.id,
    required this.date,
    required this.equityValue,
    required this.fixedIncomeValue,
    required this.totalValue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    map['equity_value'] = Variable<double>(equityValue);
    map['fixed_income_value'] = Variable<double>(fixedIncomeValue);
    map['total_value'] = Variable<double>(totalValue);
    return map;
  }

  PortfolioHistoryRowsCompanion toCompanion(bool nullToAbsent) {
    return PortfolioHistoryRowsCompanion(
      id: Value(id),
      date: Value(date),
      equityValue: Value(equityValue),
      fixedIncomeValue: Value(fixedIncomeValue),
      totalValue: Value(totalValue),
    );
  }

  factory PortfolioHistoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PortfolioHistoryRow(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      equityValue: serializer.fromJson<double>(json['equityValue']),
      fixedIncomeValue: serializer.fromJson<double>(json['fixedIncomeValue']),
      totalValue: serializer.fromJson<double>(json['totalValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'equityValue': serializer.toJson<double>(equityValue),
      'fixedIncomeValue': serializer.toJson<double>(fixedIncomeValue),
      'totalValue': serializer.toJson<double>(totalValue),
    };
  }

  PortfolioHistoryRow copyWith({
    String? id,
    DateTime? date,
    double? equityValue,
    double? fixedIncomeValue,
    double? totalValue,
  }) => PortfolioHistoryRow(
    id: id ?? this.id,
    date: date ?? this.date,
    equityValue: equityValue ?? this.equityValue,
    fixedIncomeValue: fixedIncomeValue ?? this.fixedIncomeValue,
    totalValue: totalValue ?? this.totalValue,
  );
  PortfolioHistoryRow copyWithCompanion(PortfolioHistoryRowsCompanion data) {
    return PortfolioHistoryRow(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      equityValue: data.equityValue.present
          ? data.equityValue.value
          : this.equityValue,
      fixedIncomeValue: data.fixedIncomeValue.present
          ? data.fixedIncomeValue.value
          : this.fixedIncomeValue,
      totalValue: data.totalValue.present
          ? data.totalValue.value
          : this.totalValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PortfolioHistoryRow(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('equityValue: $equityValue, ')
          ..write('fixedIncomeValue: $fixedIncomeValue, ')
          ..write('totalValue: $totalValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, date, equityValue, fixedIncomeValue, totalValue);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PortfolioHistoryRow &&
          other.id == this.id &&
          other.date == this.date &&
          other.equityValue == this.equityValue &&
          other.fixedIncomeValue == this.fixedIncomeValue &&
          other.totalValue == this.totalValue);
}

class PortfolioHistoryRowsCompanion
    extends UpdateCompanion<PortfolioHistoryRow> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<double> equityValue;
  final Value<double> fixedIncomeValue;
  final Value<double> totalValue;
  final Value<int> rowid;
  const PortfolioHistoryRowsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.equityValue = const Value.absent(),
    this.fixedIncomeValue = const Value.absent(),
    this.totalValue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PortfolioHistoryRowsCompanion.insert({
    required String id,
    required DateTime date,
    required double equityValue,
    required double fixedIncomeValue,
    required double totalValue,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       equityValue = Value(equityValue),
       fixedIncomeValue = Value(fixedIncomeValue),
       totalValue = Value(totalValue);
  static Insertable<PortfolioHistoryRow> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<double>? equityValue,
    Expression<double>? fixedIncomeValue,
    Expression<double>? totalValue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (equityValue != null) 'equity_value': equityValue,
      if (fixedIncomeValue != null) 'fixed_income_value': fixedIncomeValue,
      if (totalValue != null) 'total_value': totalValue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PortfolioHistoryRowsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? date,
    Value<double>? equityValue,
    Value<double>? fixedIncomeValue,
    Value<double>? totalValue,
    Value<int>? rowid,
  }) {
    return PortfolioHistoryRowsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      equityValue: equityValue ?? this.equityValue,
      fixedIncomeValue: fixedIncomeValue ?? this.fixedIncomeValue,
      totalValue: totalValue ?? this.totalValue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (equityValue.present) {
      map['equity_value'] = Variable<double>(equityValue.value);
    }
    if (fixedIncomeValue.present) {
      map['fixed_income_value'] = Variable<double>(fixedIncomeValue.value);
    }
    if (totalValue.present) {
      map['total_value'] = Variable<double>(totalValue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PortfolioHistoryRowsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('equityValue: $equityValue, ')
          ..write('fixedIncomeValue: $fixedIncomeValue, ')
          ..write('totalValue: $totalValue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EquityInstrumentRowsTable equityInstrumentRows =
      $EquityInstrumentRowsTable(this);
  late final $EquityPositionRowsTable equityPositionRows =
      $EquityPositionRowsTable(this);
  late final $EquityQuoteRowsTable equityQuoteRows = $EquityQuoteRowsTable(
    this,
  );
  late final $EquitySaleRowsTable equitySaleRows = $EquitySaleRowsTable(this);
  late final $FixedIncomeRowsTable fixedIncomeRows = $FixedIncomeRowsTable(
    this,
  );
  late final $PortfolioHistoryRowsTable portfolioHistoryRows =
      $PortfolioHistoryRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    equityInstrumentRows,
    equityPositionRows,
    equityQuoteRows,
    equitySaleRows,
    fixedIncomeRows,
    portfolioHistoryRows,
  ];
}

typedef $$EquityInstrumentRowsTableCreateCompanionBuilder =
    EquityInstrumentRowsCompanion Function({
      required String ticker,
      required String name,
      required String currencyCode,
      Value<int> rowid,
    });
typedef $$EquityInstrumentRowsTableUpdateCompanionBuilder =
    EquityInstrumentRowsCompanion Function({
      Value<String> ticker,
      Value<String> name,
      Value<String> currencyCode,
      Value<int> rowid,
    });

final class $$EquityInstrumentRowsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EquityInstrumentRowsTable,
          EquityInstrumentRow
        > {
  $$EquityInstrumentRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$EquityPositionRowsTable, List<EquityPositionRow>>
  _equityPositionRowsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.equityPositionRows,
        aliasName: 'equity_instrument_rows__ticker__equity_position_rows__instrument_ticker',
      );

  $$EquityPositionRowsTableProcessedTableManager get equityPositionRowsRefs {
    final manager =
        $$EquityPositionRowsTableTableManager(
          $_db,
          $_db.equityPositionRows,
        ).filter(
          (f) => f.instrumentTicker.ticker.sqlEquals(
            $_itemColumn<String>('ticker')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _equityPositionRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EquityQuoteRowsTable, List<EquityQuoteRow>>
  _equityQuoteRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.equityQuoteRows,
    aliasName: 'equity_instrument_rows__ticker__equity_quote_rows__ticker',
  );

  $$EquityQuoteRowsTableProcessedTableManager get equityQuoteRowsRefs {
    final manager = $$EquityQuoteRowsTableTableManager(
      $_db,
      $_db.equityQuoteRows,
    ).filter((f) => f.ticker.ticker.sqlEquals($_itemColumn<String>('ticker')!));

    final cache = $_typedResult.readTableOrNull(
      _equityQuoteRowsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EquitySaleRowsTable, List<EquitySaleRow>>
  _equitySaleRowsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.equitySaleRows,
    aliasName: 'equity_instrument_rows__ticker__equity_sale_rows__ticker',
  );

  $$EquitySaleRowsTableProcessedTableManager get equitySaleRowsRefs {
    final manager = $$EquitySaleRowsTableTableManager(
      $_db,
      $_db.equitySaleRows,
    ).filter((f) => f.ticker.ticker.sqlEquals($_itemColumn<String>('ticker')!));

    final cache = $_typedResult.readTableOrNull(_equitySaleRowsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EquityInstrumentRowsTableFilterComposer
    extends Composer<_$AppDatabase, $EquityInstrumentRowsTable> {
  $$EquityInstrumentRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get ticker => $composableBuilder(
    column: $table.ticker,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> equityPositionRowsRefs(
    Expression<bool> Function($$EquityPositionRowsTableFilterComposer f) f,
  ) {
    final $$EquityPositionRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticker,
      referencedTable: $db.equityPositionRows,
      getReferencedColumn: (t) => t.instrumentTicker,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquityPositionRowsTableFilterComposer(
            $db: $db,
            $table: $db.equityPositionRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> equityQuoteRowsRefs(
    Expression<bool> Function($$EquityQuoteRowsTableFilterComposer f) f,
  ) {
    final $$EquityQuoteRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticker,
      referencedTable: $db.equityQuoteRows,
      getReferencedColumn: (t) => t.ticker,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquityQuoteRowsTableFilterComposer(
            $db: $db,
            $table: $db.equityQuoteRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> equitySaleRowsRefs(
    Expression<bool> Function($$EquitySaleRowsTableFilterComposer f) f,
  ) {
    final $$EquitySaleRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticker,
      referencedTable: $db.equitySaleRows,
      getReferencedColumn: (t) => t.ticker,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquitySaleRowsTableFilterComposer(
            $db: $db,
            $table: $db.equitySaleRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EquityInstrumentRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $EquityInstrumentRowsTable> {
  $$EquityInstrumentRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get ticker => $composableBuilder(
    column: $table.ticker,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EquityInstrumentRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EquityInstrumentRowsTable> {
  $$EquityInstrumentRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get ticker =>
      $composableBuilder(column: $table.ticker, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  Expression<T> equityPositionRowsRefs<T extends Object>(
    Expression<T> Function($$EquityPositionRowsTableAnnotationComposer a) f,
  ) {
    final $$EquityPositionRowsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.ticker,
          referencedTable: $db.equityPositionRows,
          getReferencedColumn: (t) => t.instrumentTicker,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EquityPositionRowsTableAnnotationComposer(
                $db: $db,
                $table: $db.equityPositionRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> equityQuoteRowsRefs<T extends Object>(
    Expression<T> Function($$EquityQuoteRowsTableAnnotationComposer a) f,
  ) {
    final $$EquityQuoteRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticker,
      referencedTable: $db.equityQuoteRows,
      getReferencedColumn: (t) => t.ticker,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquityQuoteRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.equityQuoteRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> equitySaleRowsRefs<T extends Object>(
    Expression<T> Function($$EquitySaleRowsTableAnnotationComposer a) f,
  ) {
    final $$EquitySaleRowsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticker,
      referencedTable: $db.equitySaleRows,
      getReferencedColumn: (t) => t.ticker,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquitySaleRowsTableAnnotationComposer(
            $db: $db,
            $table: $db.equitySaleRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EquityInstrumentRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EquityInstrumentRowsTable,
          EquityInstrumentRow,
          $$EquityInstrumentRowsTableFilterComposer,
          $$EquityInstrumentRowsTableOrderingComposer,
          $$EquityInstrumentRowsTableAnnotationComposer,
          $$EquityInstrumentRowsTableCreateCompanionBuilder,
          $$EquityInstrumentRowsTableUpdateCompanionBuilder,
          (EquityInstrumentRow, $$EquityInstrumentRowsTableReferences),
          EquityInstrumentRow,
          PrefetchHooks Function({
            bool equityPositionRowsRefs,
            bool equityQuoteRowsRefs,
            bool equitySaleRowsRefs,
          })
        > {
  $$EquityInstrumentRowsTableTableManager(
    _$AppDatabase db,
    $EquityInstrumentRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquityInstrumentRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquityInstrumentRowsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$EquityInstrumentRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> ticker = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquityInstrumentRowsCompanion(
                ticker: ticker,
                name: name,
                currencyCode: currencyCode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String ticker,
                required String name,
                required String currencyCode,
                Value<int> rowid = const Value.absent(),
              }) => EquityInstrumentRowsCompanion.insert(
                ticker: ticker,
                name: name,
                currencyCode: currencyCode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EquityInstrumentRowsTable, EquityInstrumentRow>(
                    table,
                  ),
                  $$EquityInstrumentRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                equityPositionRowsRefs = false,
                equityQuoteRowsRefs = false,
                equitySaleRowsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (equityPositionRowsRefs) db.equityPositionRows,
                    if (equityQuoteRowsRefs) db.equityQuoteRows,
                    if (equitySaleRowsRefs) db.equitySaleRows,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (equityPositionRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          EquityInstrumentRow,
                          $EquityInstrumentRowsTable,
                          EquityPositionRow,
                          $EquityPositionRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$EquityInstrumentRowsTableReferences
                              ._equityPositionRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EquityInstrumentRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).equityPositionRowsRefs,
                          currentColumn: 'ticker',
                          referencedColumn: 'instrument_ticker',
                          typedResults: items,
                        ),
                      if (equityQuoteRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          EquityInstrumentRow,
                          $EquityInstrumentRowsTable,
                          EquityQuoteRow,
                          $EquityQuoteRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$EquityInstrumentRowsTableReferences
                              ._equityQuoteRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EquityInstrumentRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).equityQuoteRowsRefs,
                          currentColumn: 'ticker',
                          referencedColumn: 'ticker',
                          typedResults: items,
                        ),
                      if (equitySaleRowsRefs)
                        await $_getPrefetchedDataByColumns<
                          EquityInstrumentRow,
                          $EquityInstrumentRowsTable,
                          EquitySaleRow,
                          $EquitySaleRowsTable
                        >(
                          currentTable: table,
                          referencedTable: $$EquityInstrumentRowsTableReferences
                              ._equitySaleRowsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EquityInstrumentRowsTableReferences(
                                db,
                                table,
                                p0,
                              ).equitySaleRowsRefs,
                          currentColumn: 'ticker',
                          referencedColumn: 'ticker',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EquityInstrumentRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EquityInstrumentRowsTable,
      EquityInstrumentRow,
      $$EquityInstrumentRowsTableFilterComposer,
      $$EquityInstrumentRowsTableOrderingComposer,
      $$EquityInstrumentRowsTableAnnotationComposer,
      $$EquityInstrumentRowsTableCreateCompanionBuilder,
      $$EquityInstrumentRowsTableUpdateCompanionBuilder,
      (EquityInstrumentRow, $$EquityInstrumentRowsTableReferences),
      EquityInstrumentRow,
      PrefetchHooks Function({
        bool equityPositionRowsRefs,
        bool equityQuoteRowsRefs,
        bool equitySaleRowsRefs,
      })
    >;
typedef $$EquityPositionRowsTableCreateCompanionBuilder =
    EquityPositionRowsCompanion Function({
      required String id,
      required String instrumentTicker,
      required double quantity,
      required double averagePurchasePrice,
      required double purchaseExchangeRateToMxn,
      required DateTime purchasedAt,
      Value<int> rowid,
    });
typedef $$EquityPositionRowsTableUpdateCompanionBuilder =
    EquityPositionRowsCompanion Function({
      Value<String> id,
      Value<String> instrumentTicker,
      Value<double> quantity,
      Value<double> averagePurchasePrice,
      Value<double> purchaseExchangeRateToMxn,
      Value<DateTime> purchasedAt,
      Value<int> rowid,
    });

final class $$EquityPositionRowsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EquityPositionRowsTable,
          EquityPositionRow
        > {
  $$EquityPositionRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EquityInstrumentRowsTable _instrumentTickerTable(
    _$AppDatabase db,
  ) => db.equityInstrumentRows.createAlias(
    'equity_position_rows__instrument_ticker__equity_instrument_rows__ticker',
  );

  $$EquityInstrumentRowsTableProcessedTableManager get instrumentTicker {
    final $_column = $_itemColumn<String>('instrument_ticker')!;

    final manager = $$EquityInstrumentRowsTableTableManager(
      $_db,
      $_db.equityInstrumentRows,
    ).filter((f) => f.ticker.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_instrumentTickerTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EquityPositionRowsTableFilterComposer
    extends Composer<_$AppDatabase, $EquityPositionRowsTable> {
  $$EquityPositionRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get averagePurchasePrice => $composableBuilder(
    column: $table.averagePurchasePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchaseExchangeRateToMxn => $composableBuilder(
    column: $table.purchaseExchangeRateToMxn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EquityInstrumentRowsTableFilterComposer get instrumentTicker {
    final $$EquityInstrumentRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.instrumentTicker,
      referencedTable: $db.equityInstrumentRows,
      getReferencedColumn: (t) => t.ticker,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquityInstrumentRowsTableFilterComposer(
            $db: $db,
            $table: $db.equityInstrumentRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EquityPositionRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $EquityPositionRowsTable> {
  $$EquityPositionRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get averagePurchasePrice => $composableBuilder(
    column: $table.averagePurchasePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchaseExchangeRateToMxn => $composableBuilder(
    column: $table.purchaseExchangeRateToMxn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EquityInstrumentRowsTableOrderingComposer get instrumentTicker {
    final $$EquityInstrumentRowsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.instrumentTicker,
          referencedTable: $db.equityInstrumentRows,
          getReferencedColumn: (t) => t.ticker,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EquityInstrumentRowsTableOrderingComposer(
                $db: $db,
                $table: $db.equityInstrumentRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$EquityPositionRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EquityPositionRowsTable> {
  $$EquityPositionRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get averagePurchasePrice => $composableBuilder(
    column: $table.averagePurchasePrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get purchaseExchangeRateToMxn => $composableBuilder(
    column: $table.purchaseExchangeRateToMxn,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get purchasedAt => $composableBuilder(
    column: $table.purchasedAt,
    builder: (column) => column,
  );

  $$EquityInstrumentRowsTableAnnotationComposer get instrumentTicker {
    final $$EquityInstrumentRowsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.instrumentTicker,
          referencedTable: $db.equityInstrumentRows,
          getReferencedColumn: (t) => t.ticker,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EquityInstrumentRowsTableAnnotationComposer(
                $db: $db,
                $table: $db.equityInstrumentRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$EquityPositionRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EquityPositionRowsTable,
          EquityPositionRow,
          $$EquityPositionRowsTableFilterComposer,
          $$EquityPositionRowsTableOrderingComposer,
          $$EquityPositionRowsTableAnnotationComposer,
          $$EquityPositionRowsTableCreateCompanionBuilder,
          $$EquityPositionRowsTableUpdateCompanionBuilder,
          (EquityPositionRow, $$EquityPositionRowsTableReferences),
          EquityPositionRow,
          PrefetchHooks Function({bool instrumentTicker})
        > {
  $$EquityPositionRowsTableTableManager(
    _$AppDatabase db,
    $EquityPositionRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquityPositionRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquityPositionRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquityPositionRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> instrumentTicker = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<double> averagePurchasePrice = const Value.absent(),
                Value<double> purchaseExchangeRateToMxn = const Value.absent(),
                Value<DateTime> purchasedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquityPositionRowsCompanion(
                id: id,
                instrumentTicker: instrumentTicker,
                quantity: quantity,
                averagePurchasePrice: averagePurchasePrice,
                purchaseExchangeRateToMxn: purchaseExchangeRateToMxn,
                purchasedAt: purchasedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String instrumentTicker,
                required double quantity,
                required double averagePurchasePrice,
                required double purchaseExchangeRateToMxn,
                required DateTime purchasedAt,
                Value<int> rowid = const Value.absent(),
              }) => EquityPositionRowsCompanion.insert(
                id: id,
                instrumentTicker: instrumentTicker,
                quantity: quantity,
                averagePurchasePrice: averagePurchasePrice,
                purchaseExchangeRateToMxn: purchaseExchangeRateToMxn,
                purchasedAt: purchasedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EquityPositionRowsTable, EquityPositionRow>(
                    table,
                  ),
                  $$EquityPositionRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({instrumentTicker = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (instrumentTicker) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.instrumentTicker,
                        referencedTable: $$EquityPositionRowsTableReferences
                            ._instrumentTickerTable(db),
                        referencedColumn: $$EquityPositionRowsTableReferences
                            ._instrumentTickerTable(db)
                            .ticker,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EquityPositionRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EquityPositionRowsTable,
      EquityPositionRow,
      $$EquityPositionRowsTableFilterComposer,
      $$EquityPositionRowsTableOrderingComposer,
      $$EquityPositionRowsTableAnnotationComposer,
      $$EquityPositionRowsTableCreateCompanionBuilder,
      $$EquityPositionRowsTableUpdateCompanionBuilder,
      (EquityPositionRow, $$EquityPositionRowsTableReferences),
      EquityPositionRow,
      PrefetchHooks Function({bool instrumentTicker})
    >;
typedef $$EquityQuoteRowsTableCreateCompanionBuilder =
    EquityQuoteRowsCompanion Function({
      required String ticker,
      required double currentPrice,
      required double exchangeRateToMxn,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$EquityQuoteRowsTableUpdateCompanionBuilder =
    EquityQuoteRowsCompanion Function({
      Value<String> ticker,
      Value<double> currentPrice,
      Value<double> exchangeRateToMxn,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$EquityQuoteRowsTableReferences
    extends
        BaseReferences<_$AppDatabase, $EquityQuoteRowsTable, EquityQuoteRow> {
  $$EquityQuoteRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EquityInstrumentRowsTable _tickerTable(_$AppDatabase db) => db
      .equityInstrumentRows
      .createAlias('equity_quote_rows__ticker__equity_instrument_rows__ticker');

  $$EquityInstrumentRowsTableProcessedTableManager get ticker {
    final $_column = $_itemColumn<String>('ticker')!;

    final manager = $$EquityInstrumentRowsTableTableManager(
      $_db,
      $_db.equityInstrumentRows,
    ).filter((f) => f.ticker.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tickerTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EquityQuoteRowsTableFilterComposer
    extends Composer<_$AppDatabase, $EquityQuoteRowsTable> {
  $$EquityQuoteRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get currentPrice => $composableBuilder(
    column: $table.currentPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get exchangeRateToMxn => $composableBuilder(
    column: $table.exchangeRateToMxn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EquityInstrumentRowsTableFilterComposer get ticker {
    final $$EquityInstrumentRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticker,
      referencedTable: $db.equityInstrumentRows,
      getReferencedColumn: (t) => t.ticker,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquityInstrumentRowsTableFilterComposer(
            $db: $db,
            $table: $db.equityInstrumentRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EquityQuoteRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $EquityQuoteRowsTable> {
  $$EquityQuoteRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get currentPrice => $composableBuilder(
    column: $table.currentPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get exchangeRateToMxn => $composableBuilder(
    column: $table.exchangeRateToMxn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EquityInstrumentRowsTableOrderingComposer get ticker {
    final $$EquityInstrumentRowsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.ticker,
          referencedTable: $db.equityInstrumentRows,
          getReferencedColumn: (t) => t.ticker,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EquityInstrumentRowsTableOrderingComposer(
                $db: $db,
                $table: $db.equityInstrumentRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$EquityQuoteRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EquityQuoteRowsTable> {
  $$EquityQuoteRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get currentPrice => $composableBuilder(
    column: $table.currentPrice,
    builder: (column) => column,
  );

  GeneratedColumn<double> get exchangeRateToMxn => $composableBuilder(
    column: $table.exchangeRateToMxn,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$EquityInstrumentRowsTableAnnotationComposer get ticker {
    final $$EquityInstrumentRowsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.ticker,
          referencedTable: $db.equityInstrumentRows,
          getReferencedColumn: (t) => t.ticker,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EquityInstrumentRowsTableAnnotationComposer(
                $db: $db,
                $table: $db.equityInstrumentRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$EquityQuoteRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EquityQuoteRowsTable,
          EquityQuoteRow,
          $$EquityQuoteRowsTableFilterComposer,
          $$EquityQuoteRowsTableOrderingComposer,
          $$EquityQuoteRowsTableAnnotationComposer,
          $$EquityQuoteRowsTableCreateCompanionBuilder,
          $$EquityQuoteRowsTableUpdateCompanionBuilder,
          (EquityQuoteRow, $$EquityQuoteRowsTableReferences),
          EquityQuoteRow,
          PrefetchHooks Function({bool ticker})
        > {
  $$EquityQuoteRowsTableTableManager(
    _$AppDatabase db,
    $EquityQuoteRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquityQuoteRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquityQuoteRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquityQuoteRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> ticker = const Value.absent(),
                Value<double> currentPrice = const Value.absent(),
                Value<double> exchangeRateToMxn = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquityQuoteRowsCompanion(
                ticker: ticker,
                currentPrice: currentPrice,
                exchangeRateToMxn: exchangeRateToMxn,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String ticker,
                required double currentPrice,
                required double exchangeRateToMxn,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => EquityQuoteRowsCompanion.insert(
                ticker: ticker,
                currentPrice: currentPrice,
                exchangeRateToMxn: exchangeRateToMxn,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EquityQuoteRowsTable, EquityQuoteRow>(table),
                  $$EquityQuoteRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ticker = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (ticker) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ticker,
                        referencedTable: $$EquityQuoteRowsTableReferences
                            ._tickerTable(db),
                        referencedColumn: $$EquityQuoteRowsTableReferences
                            ._tickerTable(db)
                            .ticker,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EquityQuoteRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EquityQuoteRowsTable,
      EquityQuoteRow,
      $$EquityQuoteRowsTableFilterComposer,
      $$EquityQuoteRowsTableOrderingComposer,
      $$EquityQuoteRowsTableAnnotationComposer,
      $$EquityQuoteRowsTableCreateCompanionBuilder,
      $$EquityQuoteRowsTableUpdateCompanionBuilder,
      (EquityQuoteRow, $$EquityQuoteRowsTableReferences),
      EquityQuoteRow,
      PrefetchHooks Function({bool ticker})
    >;
typedef $$EquitySaleRowsTableCreateCompanionBuilder =
    EquitySaleRowsCompanion Function({
      required String id,
      required String ticker,
      required double quantity,
      required double salePrice,
      required double saleExchangeRateToMxn,
      required DateTime soldAt,
      Value<int> rowid,
    });
typedef $$EquitySaleRowsTableUpdateCompanionBuilder =
    EquitySaleRowsCompanion Function({
      Value<String> id,
      Value<String> ticker,
      Value<double> quantity,
      Value<double> salePrice,
      Value<double> saleExchangeRateToMxn,
      Value<DateTime> soldAt,
      Value<int> rowid,
    });

final class $$EquitySaleRowsTableReferences
    extends BaseReferences<_$AppDatabase, $EquitySaleRowsTable, EquitySaleRow> {
  $$EquitySaleRowsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EquityInstrumentRowsTable _tickerTable(_$AppDatabase db) => db
      .equityInstrumentRows
      .createAlias('equity_sale_rows__ticker__equity_instrument_rows__ticker');

  $$EquityInstrumentRowsTableProcessedTableManager get ticker {
    final $_column = $_itemColumn<String>('ticker')!;

    final manager = $$EquityInstrumentRowsTableTableManager(
      $_db,
      $_db.equityInstrumentRows,
    ).filter((f) => f.ticker.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tickerTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EquitySaleRowsTableFilterComposer
    extends Composer<_$AppDatabase, $EquitySaleRowsTable> {
  $$EquitySaleRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salePrice => $composableBuilder(
    column: $table.salePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saleExchangeRateToMxn => $composableBuilder(
    column: $table.saleExchangeRateToMxn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get soldAt => $composableBuilder(
    column: $table.soldAt,
    builder: (column) => ColumnFilters(column),
  );

  $$EquityInstrumentRowsTableFilterComposer get ticker {
    final $$EquityInstrumentRowsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.ticker,
      referencedTable: $db.equityInstrumentRows,
      getReferencedColumn: (t) => t.ticker,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EquityInstrumentRowsTableFilterComposer(
            $db: $db,
            $table: $db.equityInstrumentRows,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EquitySaleRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $EquitySaleRowsTable> {
  $$EquitySaleRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salePrice => $composableBuilder(
    column: $table.salePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saleExchangeRateToMxn => $composableBuilder(
    column: $table.saleExchangeRateToMxn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get soldAt => $composableBuilder(
    column: $table.soldAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$EquityInstrumentRowsTableOrderingComposer get ticker {
    final $$EquityInstrumentRowsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.ticker,
          referencedTable: $db.equityInstrumentRows,
          getReferencedColumn: (t) => t.ticker,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EquityInstrumentRowsTableOrderingComposer(
                $db: $db,
                $table: $db.equityInstrumentRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$EquitySaleRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EquitySaleRowsTable> {
  $$EquitySaleRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get salePrice =>
      $composableBuilder(column: $table.salePrice, builder: (column) => column);

  GeneratedColumn<double> get saleExchangeRateToMxn => $composableBuilder(
    column: $table.saleExchangeRateToMxn,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get soldAt =>
      $composableBuilder(column: $table.soldAt, builder: (column) => column);

  $$EquityInstrumentRowsTableAnnotationComposer get ticker {
    final $$EquityInstrumentRowsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.ticker,
          referencedTable: $db.equityInstrumentRows,
          getReferencedColumn: (t) => t.ticker,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EquityInstrumentRowsTableAnnotationComposer(
                $db: $db,
                $table: $db.equityInstrumentRows,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$EquitySaleRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EquitySaleRowsTable,
          EquitySaleRow,
          $$EquitySaleRowsTableFilterComposer,
          $$EquitySaleRowsTableOrderingComposer,
          $$EquitySaleRowsTableAnnotationComposer,
          $$EquitySaleRowsTableCreateCompanionBuilder,
          $$EquitySaleRowsTableUpdateCompanionBuilder,
          (EquitySaleRow, $$EquitySaleRowsTableReferences),
          EquitySaleRow,
          PrefetchHooks Function({bool ticker})
        > {
  $$EquitySaleRowsTableTableManager(
    _$AppDatabase db,
    $EquitySaleRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EquitySaleRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EquitySaleRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EquitySaleRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> ticker = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<double> salePrice = const Value.absent(),
                Value<double> saleExchangeRateToMxn = const Value.absent(),
                Value<DateTime> soldAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EquitySaleRowsCompanion(
                id: id,
                ticker: ticker,
                quantity: quantity,
                salePrice: salePrice,
                saleExchangeRateToMxn: saleExchangeRateToMxn,
                soldAt: soldAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String ticker,
                required double quantity,
                required double salePrice,
                required double saleExchangeRateToMxn,
                required DateTime soldAt,
                Value<int> rowid = const Value.absent(),
              }) => EquitySaleRowsCompanion.insert(
                id: id,
                ticker: ticker,
                quantity: quantity,
                salePrice: salePrice,
                saleExchangeRateToMxn: saleExchangeRateToMxn,
                soldAt: soldAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EquitySaleRowsTable, EquitySaleRow>(table),
                  $$EquitySaleRowsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ticker = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (ticker) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.ticker,
                        referencedTable: $$EquitySaleRowsTableReferences
                            ._tickerTable(db),
                        referencedColumn: $$EquitySaleRowsTableReferences
                            ._tickerTable(db)
                            .ticker,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EquitySaleRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EquitySaleRowsTable,
      EquitySaleRow,
      $$EquitySaleRowsTableFilterComposer,
      $$EquitySaleRowsTableOrderingComposer,
      $$EquitySaleRowsTableAnnotationComposer,
      $$EquitySaleRowsTableCreateCompanionBuilder,
      $$EquitySaleRowsTableUpdateCompanionBuilder,
      (EquitySaleRow, $$EquitySaleRowsTableReferences),
      EquitySaleRow,
      PrefetchHooks Function({bool ticker})
    >;
typedef $$FixedIncomeRowsTableCreateCompanionBuilder =
    FixedIncomeRowsCompanion Function({
      required String id,
      required String instrumentType,
      required String name,
      required double purchaseAmount,
      required double annualRatePercent,
      required DateTime startDate,
      required DateTime maturityDate,
      required String frequency,
      required String currencyCode,
      Value<double?> purchaseUdiValue,
      Value<double?> currentUdiValue,
      Value<double?> projectedUdiValue,
      Value<int> rowid,
    });
typedef $$FixedIncomeRowsTableUpdateCompanionBuilder =
    FixedIncomeRowsCompanion Function({
      Value<String> id,
      Value<String> instrumentType,
      Value<String> name,
      Value<double> purchaseAmount,
      Value<double> annualRatePercent,
      Value<DateTime> startDate,
      Value<DateTime> maturityDate,
      Value<String> frequency,
      Value<String> currencyCode,
      Value<double?> purchaseUdiValue,
      Value<double?> currentUdiValue,
      Value<double?> projectedUdiValue,
      Value<int> rowid,
    });

class $$FixedIncomeRowsTableFilterComposer
    extends Composer<_$AppDatabase, $FixedIncomeRowsTable> {
  $$FixedIncomeRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchaseAmount => $composableBuilder(
    column: $table.purchaseAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get annualRatePercent => $composableBuilder(
    column: $table.annualRatePercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get purchaseUdiValue => $composableBuilder(
    column: $table.purchaseUdiValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentUdiValue => $composableBuilder(
    column: $table.currentUdiValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get projectedUdiValue => $composableBuilder(
    column: $table.projectedUdiValue,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FixedIncomeRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $FixedIncomeRowsTable> {
  $$FixedIncomeRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchaseAmount => $composableBuilder(
    column: $table.purchaseAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get annualRatePercent => $composableBuilder(
    column: $table.annualRatePercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get purchaseUdiValue => $composableBuilder(
    column: $table.purchaseUdiValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentUdiValue => $composableBuilder(
    column: $table.currentUdiValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get projectedUdiValue => $composableBuilder(
    column: $table.projectedUdiValue,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FixedIncomeRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FixedIncomeRowsTable> {
  $$FixedIncomeRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get instrumentType => $composableBuilder(
    column: $table.instrumentType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get purchaseAmount => $composableBuilder(
    column: $table.purchaseAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get annualRatePercent => $composableBuilder(
    column: $table.annualRatePercent,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get maturityDate => $composableBuilder(
    column: $table.maturityDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<double> get purchaseUdiValue => $composableBuilder(
    column: $table.purchaseUdiValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentUdiValue => $composableBuilder(
    column: $table.currentUdiValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get projectedUdiValue => $composableBuilder(
    column: $table.projectedUdiValue,
    builder: (column) => column,
  );
}

class $$FixedIncomeRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FixedIncomeRowsTable,
          FixedIncomeRow,
          $$FixedIncomeRowsTableFilterComposer,
          $$FixedIncomeRowsTableOrderingComposer,
          $$FixedIncomeRowsTableAnnotationComposer,
          $$FixedIncomeRowsTableCreateCompanionBuilder,
          $$FixedIncomeRowsTableUpdateCompanionBuilder,
          (
            FixedIncomeRow,
            BaseReferences<
              _$AppDatabase,
              $FixedIncomeRowsTable,
              FixedIncomeRow
            >,
          ),
          FixedIncomeRow,
          PrefetchHooks Function()
        > {
  $$FixedIncomeRowsTableTableManager(
    _$AppDatabase db,
    $FixedIncomeRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FixedIncomeRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FixedIncomeRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FixedIncomeRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> instrumentType = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> purchaseAmount = const Value.absent(),
                Value<double> annualRatePercent = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> maturityDate = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<double?> purchaseUdiValue = const Value.absent(),
                Value<double?> currentUdiValue = const Value.absent(),
                Value<double?> projectedUdiValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FixedIncomeRowsCompanion(
                id: id,
                instrumentType: instrumentType,
                name: name,
                purchaseAmount: purchaseAmount,
                annualRatePercent: annualRatePercent,
                startDate: startDate,
                maturityDate: maturityDate,
                frequency: frequency,
                currencyCode: currencyCode,
                purchaseUdiValue: purchaseUdiValue,
                currentUdiValue: currentUdiValue,
                projectedUdiValue: projectedUdiValue,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String instrumentType,
                required String name,
                required double purchaseAmount,
                required double annualRatePercent,
                required DateTime startDate,
                required DateTime maturityDate,
                required String frequency,
                required String currencyCode,
                Value<double?> purchaseUdiValue = const Value.absent(),
                Value<double?> currentUdiValue = const Value.absent(),
                Value<double?> projectedUdiValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FixedIncomeRowsCompanion.insert(
                id: id,
                instrumentType: instrumentType,
                name: name,
                purchaseAmount: purchaseAmount,
                annualRatePercent: annualRatePercent,
                startDate: startDate,
                maturityDate: maturityDate,
                frequency: frequency,
                currencyCode: currencyCode,
                purchaseUdiValue: purchaseUdiValue,
                currentUdiValue: currentUdiValue,
                projectedUdiValue: projectedUdiValue,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FixedIncomeRowsTable, FixedIncomeRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FixedIncomeRowsTable,
                    FixedIncomeRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FixedIncomeRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FixedIncomeRowsTable,
      FixedIncomeRow,
      $$FixedIncomeRowsTableFilterComposer,
      $$FixedIncomeRowsTableOrderingComposer,
      $$FixedIncomeRowsTableAnnotationComposer,
      $$FixedIncomeRowsTableCreateCompanionBuilder,
      $$FixedIncomeRowsTableUpdateCompanionBuilder,
      (
        FixedIncomeRow,
        BaseReferences<_$AppDatabase, $FixedIncomeRowsTable, FixedIncomeRow>,
      ),
      FixedIncomeRow,
      PrefetchHooks Function()
    >;
typedef $$PortfolioHistoryRowsTableCreateCompanionBuilder =
    PortfolioHistoryRowsCompanion Function({
      required String id,
      required DateTime date,
      required double equityValue,
      required double fixedIncomeValue,
      required double totalValue,
      Value<int> rowid,
    });
typedef $$PortfolioHistoryRowsTableUpdateCompanionBuilder =
    PortfolioHistoryRowsCompanion Function({
      Value<String> id,
      Value<DateTime> date,
      Value<double> equityValue,
      Value<double> fixedIncomeValue,
      Value<double> totalValue,
      Value<int> rowid,
    });

class $$PortfolioHistoryRowsTableFilterComposer
    extends Composer<_$AppDatabase, $PortfolioHistoryRowsTable> {
  $$PortfolioHistoryRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get equityValue => $composableBuilder(
    column: $table.equityValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fixedIncomeValue => $composableBuilder(
    column: $table.fixedIncomeValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalValue => $composableBuilder(
    column: $table.totalValue,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PortfolioHistoryRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $PortfolioHistoryRowsTable> {
  $$PortfolioHistoryRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get equityValue => $composableBuilder(
    column: $table.equityValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fixedIncomeValue => $composableBuilder(
    column: $table.fixedIncomeValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalValue => $composableBuilder(
    column: $table.totalValue,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PortfolioHistoryRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PortfolioHistoryRowsTable> {
  $$PortfolioHistoryRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get equityValue => $composableBuilder(
    column: $table.equityValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fixedIncomeValue => $composableBuilder(
    column: $table.fixedIncomeValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get totalValue => $composableBuilder(
    column: $table.totalValue,
    builder: (column) => column,
  );
}

class $$PortfolioHistoryRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PortfolioHistoryRowsTable,
          PortfolioHistoryRow,
          $$PortfolioHistoryRowsTableFilterComposer,
          $$PortfolioHistoryRowsTableOrderingComposer,
          $$PortfolioHistoryRowsTableAnnotationComposer,
          $$PortfolioHistoryRowsTableCreateCompanionBuilder,
          $$PortfolioHistoryRowsTableUpdateCompanionBuilder,
          (
            PortfolioHistoryRow,
            BaseReferences<
              _$AppDatabase,
              $PortfolioHistoryRowsTable,
              PortfolioHistoryRow
            >,
          ),
          PortfolioHistoryRow,
          PrefetchHooks Function()
        > {
  $$PortfolioHistoryRowsTableTableManager(
    _$AppDatabase db,
    $PortfolioHistoryRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PortfolioHistoryRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PortfolioHistoryRowsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PortfolioHistoryRowsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<double> equityValue = const Value.absent(),
                Value<double> fixedIncomeValue = const Value.absent(),
                Value<double> totalValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PortfolioHistoryRowsCompanion(
                id: id,
                date: date,
                equityValue: equityValue,
                fixedIncomeValue: fixedIncomeValue,
                totalValue: totalValue,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime date,
                required double equityValue,
                required double fixedIncomeValue,
                required double totalValue,
                Value<int> rowid = const Value.absent(),
              }) => PortfolioHistoryRowsCompanion.insert(
                id: id,
                date: date,
                equityValue: equityValue,
                fixedIncomeValue: fixedIncomeValue,
                totalValue: totalValue,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PortfolioHistoryRowsTable, PortfolioHistoryRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PortfolioHistoryRowsTable,
                    PortfolioHistoryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PortfolioHistoryRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PortfolioHistoryRowsTable,
      PortfolioHistoryRow,
      $$PortfolioHistoryRowsTableFilterComposer,
      $$PortfolioHistoryRowsTableOrderingComposer,
      $$PortfolioHistoryRowsTableAnnotationComposer,
      $$PortfolioHistoryRowsTableCreateCompanionBuilder,
      $$PortfolioHistoryRowsTableUpdateCompanionBuilder,
      (
        PortfolioHistoryRow,
        BaseReferences<
          _$AppDatabase,
          $PortfolioHistoryRowsTable,
          PortfolioHistoryRow
        >,
      ),
      PortfolioHistoryRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EquityInstrumentRowsTableTableManager get equityInstrumentRows =>
      $$EquityInstrumentRowsTableTableManager(_db, _db.equityInstrumentRows);
  $$EquityPositionRowsTableTableManager get equityPositionRows =>
      $$EquityPositionRowsTableTableManager(_db, _db.equityPositionRows);
  $$EquityQuoteRowsTableTableManager get equityQuoteRows =>
      $$EquityQuoteRowsTableTableManager(_db, _db.equityQuoteRows);
  $$EquitySaleRowsTableTableManager get equitySaleRows =>
      $$EquitySaleRowsTableTableManager(_db, _db.equitySaleRows);
  $$FixedIncomeRowsTableTableManager get fixedIncomeRows =>
      $$FixedIncomeRowsTableTableManager(_db, _db.fixedIncomeRows);
  $$PortfolioHistoryRowsTableTableManager get portfolioHistoryRows =>
      $$PortfolioHistoryRowsTableTableManager(_db, _db.portfolioHistoryRows);
}
