enum Currency { mxn, usd }

extension CurrencyLabel on Currency {
  String get symbol => switch (this) {
    Currency.mxn => r'$ ',
    Currency.usd => r'US$ ',
  };

  String get isoCode => switch (this) {
    Currency.mxn => 'MXN',
    Currency.usd => 'USD',
  };
}
