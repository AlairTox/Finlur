import 'package:finlur/domain/models/fixed_income.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CETES calcula valor actual y valor al vencimiento', () {
    final position = FixedIncomePosition(
      id: 'cetes',
      type: FixedIncomeType.cetes,
      name: 'CETES 28',
      purchaseAmount: 10000,
      annualRatePercent: 10,
      startDate: DateTime(2025, 1, 1),
      maturityDate: DateTime(2025, 1, 29),
      frequency: FixedIncomeFrequency.twentyEightDays,
      currency: FixedIncomeCurrency.mxn,
    );

    expect(position.projectedValue, closeTo(10077.777778, 0.001));
  });

  test('BONDDIA calcula valor compuesto diario', () {
    final position = FixedIncomePosition(
      id: 'bonddia',
      type: FixedIncomeType.bonddia,
      name: 'BONDDIA',
      purchaseAmount: 1000,
      annualRatePercent: 10,
      startDate: DateTime(2025, 1, 1),
      maturityDate: DateTime(2025, 1, 11),
      frequency: FixedIncomeFrequency.none,
      currency: FixedIncomeCurrency.mxn,
    );

    expect(position.projectedValue, closeTo(1002.78, 0.01));
  });

  test('el resumen suma todos los instrumentos', () {
    FixedIncomePosition makePosition(String id, double amount) {
      return FixedIncomePosition(
        id: id,
        type: FixedIncomeType.cetes,
        name: id,
        purchaseAmount: amount,
        annualRatePercent: 10,
        startDate: DateTime(2025, 1, 1),
        maturityDate: DateTime(2025, 1, 29),
        frequency: FixedIncomeFrequency.twentyEightDays,
        currency: FixedIncomeCurrency.mxn,
      );
    }

    final summary = FixedIncomeSummary.fromPositions([
      makePosition('one', 10000),
      makePosition('two', 5000),
    ]);

    expect(summary.investedAmount, 15000);
  });
}
