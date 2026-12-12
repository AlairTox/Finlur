import 'package:finlur/domain/models/fixed_income.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('UDIBONO calcula cantidad de UDIS y valor real', () {
    final position = FixedIncomePosition(
      id: 'udibonos',
      type: FixedIncomeType.udibonos,
      name: 'UDIBONO',
      purchaseAmount: 10000,
      annualRatePercent: 5,
      startDate: DateTime(2025, 1, 1),
      maturityDate: DateTime(2025, 7, 1),
      frequency: FixedIncomeFrequency.sixMonths,
      currency: FixedIncomeCurrency.mxn,
      purchaseUdiValue: 8,
      currentUdiValue: 8.4,
      projectedUdiValue: 8.6,
    );

    expect(position.accruedValue, greaterThan(10000));
    expect(position.projectedValue, greaterThan(position.accruedValue));
  });
}
