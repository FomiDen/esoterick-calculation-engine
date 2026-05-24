import '../matrix.dart';
import 'calculation_strategy.dart';

class OldSystemStrategy implements CalculationStrategy {

  @override
  Matrix calculate(DateTime birthDate) {

    final allDigits = <int>[];

    /// Цифры даты
    final raw =
        "${birthDate.day.toString().padLeft(2, '0')}"
        "${birthDate.month.toString().padLeft(2, '0')}"
        "${birthDate.year}";

    for (final char in raw.split('')) {
      final digit = int.parse(char);

      if (digit != 0) {
        allDigits.add(digit);
      }
    }

    /// Первое число
    final firstNumber =
        allDigits.fold(0, (sum, e) => sum + e);

    allDigits.addAll(_digitsOf(firstNumber));

    /// Второе число
    final secondNumber =
        _sumDigits(firstNumber);

    allDigits.addAll(_digitsOf(secondNumber));

    /// Константа
    allDigits.add(2);

    /// Третье число
    final thirdNumber = firstNumber - 2;

    allDigits.addAll(_digitsOf(thirdNumber));

    /// Четвёртое число
    final fourthNumber =
        _sumDigits(thirdNumber);

    allDigits.addAll(_digitsOf(fourthNumber));

    return Matrix.fromDigits(allDigits);
  }

  List<int> _digitsOf(int number) {
    return number
        .toString()
        .split('')
        .map(int.parse)
        .toList();
  }

  int _sumDigits(int number) {
    return _digitsOf(number)
        .fold(0, (sum, e) => sum + e);
  }
}