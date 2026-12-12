import 'dart:math' as math;

enum FixedIncomeType { cetes, bonddia, udibonos, bono, prlv }

extension FixedIncomeTypeLabel on FixedIncomeType {
  String get label => switch (this) {
    FixedIncomeType.cetes => 'CETES',
    FixedIncomeType.bonddia => 'BONDDIA',
    FixedIncomeType.udibonos => 'UDIBONOS',
    FixedIncomeType.bono => 'BONO',
    FixedIncomeType.prlv => 'PRLV',
  };
}

enum FixedIncomeFrequency {
  none,
  monthly,
  twentyEightDays,
  ninetyOneDays,
  oneHundredEightyTwoDays,
  sixMonths,
  annual,
}

extension FixedIncomeFrequencyLabel on FixedIncomeFrequency {
  String get label => switch (this) {
    FixedIncomeFrequency.none => 'Al vencimiento',
    FixedIncomeFrequency.monthly => 'Mensual',
    FixedIncomeFrequency.twentyEightDays => '28 días',
    FixedIncomeFrequency.ninetyOneDays => '91 días',
    FixedIncomeFrequency.oneHundredEightyTwoDays => '182 días',
    FixedIncomeFrequency.sixMonths => 'Semestral',
    FixedIncomeFrequency.annual => 'Anual',
  };

  int get days => switch (this) {
    FixedIncomeFrequency.none => 0,
    FixedIncomeFrequency.monthly => 30,
    FixedIncomeFrequency.twentyEightDays => 28,
    FixedIncomeFrequency.ninetyOneDays => 91,
    FixedIncomeFrequency.oneHundredEightyTwoDays => 182,
    FixedIncomeFrequency.sixMonths => 182,
    FixedIncomeFrequency.annual => 365,
  };
}

class FixedIncomePosition {
  const FixedIncomePosition({
    required this.id,
    required this.type,
    required this.name,
    required this.purchaseAmount,
    required this.annualRatePercent,
    required this.startDate,
    required this.maturityDate,
    required this.frequency,
    required this.currency,
    this.purchaseUdiValue,
    this.currentUdiValue,
    this.projectedUdiValue,
  });

  final String id;
  final FixedIncomeType type;
  final String name;
  final double purchaseAmount;
  final double annualRatePercent;
  final DateTime startDate;
  final DateTime maturityDate;
  final FixedIncomeFrequency frequency;
  final FixedIncomeCurrency currency;

  final double? purchaseUdiValue;
  final double? currentUdiValue;
  final double? projectedUdiValue;

  int get totalDays {
    final days = maturityDate.difference(startDate).inDays;
    return days < 0 ? 0 : days;
  }

  int get elapsedDays {
    final now = DateTime.now();
    if (now.isBefore(startDate)) return 0;
    if (now.isAfter(maturityDate)) return totalDays;
    return now.difference(startDate).inDays;
  }

  int get remainingDays {
    final now = DateTime.now();
    if (now.isAfter(maturityDate)) return 0;
    return maturityDate
        .difference(now.isBefore(startDate) ? startDate : now)
        .inDays;
  }

  double get accruedValue {
    if (type == FixedIncomeType.udibonos &&
        purchaseUdiValue != null &&
        currentUdiValue != null) {
      final elapsed = elapsedDays;
      final units = purchaseAmount / purchaseUdiValue!;
      final realYield = _power(1 + annualRatePercent / 100, elapsed / 360);
      return units * realYield * currentUdiValue!;
    }

    final elapsed = elapsedDays;
    if (elapsed <= 0) return purchaseAmount;

    if (type == FixedIncomeType.bonddia) {
      final dailyRate = annualRatePercent / 100 / 360;
      return purchaseAmount * _power(1 + dailyRate, elapsed);
    }

    final multiplier = 1 + annualRatePercent / 100 * elapsed / 360;
    return purchaseAmount * multiplier;
  }

  double get projectedValue {
    if (type == FixedIncomeType.udibonos &&
        purchaseUdiValue != null &&
        projectedUdiValue != null) {
      final units = purchaseAmount / purchaseUdiValue!;
      final realYield = _power(1 + annualRatePercent / 100, totalDays / 360);
      return units * realYield * projectedUdiValue!;
    }

    if (type == FixedIncomeType.bonddia) {
      final dailyRate = annualRatePercent / 100 / 360;
      return purchaseAmount * _power(1 + dailyRate, totalDays);
    }

    return purchaseAmount * (1 + annualRatePercent / 100 * totalDays / 360);
  }

  double get projectedGain => projectedValue - purchaseAmount;

  static double _power(double base, num exponent) {
    return math.pow(base, exponent).toDouble();
  }
}

enum FixedIncomeCurrency { mxn }

class FixedIncomeSummary {
  const FixedIncomeSummary({
    required this.investedAmount,
    required this.accruedValue,
    required this.projectedValue,
  });

  double get accruedGain => accruedValue - investedAmount;
  double get projectedGain => projectedValue - investedAmount;

  final double investedAmount;
  final double accruedValue;
  final double projectedValue;

  factory FixedIncomeSummary.fromPositions(
    List<FixedIncomePosition> positions,
  ) {
    var invested = 0.0;
    var accrued = 0.0;
    var projected = 0.0;
    for (final position in positions) {
      invested += position.purchaseAmount;
      accrued += position.accruedValue;
      projected += position.projectedValue;
    }
    return FixedIncomeSummary(
      investedAmount: invested,
      accruedValue: accrued,
      projectedValue: projected,
    );
  }
}
