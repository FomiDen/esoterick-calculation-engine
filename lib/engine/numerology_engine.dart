import 'matrix.dart';
import 'strategies/new_system_strategy.dart';
import 'strategies/calculation_strategy.dart';
import 'strategies/old_system_strategy.dart';

class NumerologyEngine {

  static Matrix buildMatrix(DateTime birthDate) {

    final CalculationStrategy strategy =
        _selectStrategy(birthDate);

    return strategy.calculate(birthDate);
  }

  static CalculationStrategy _selectStrategy(
      DateTime birthDate,
      ) {

    /// До 2000 года
    if (birthDate.year < 2000) {
      return OldSystemStrategy();
    }

    /// После 2000
    return NewSystemStrategy();
  }
}