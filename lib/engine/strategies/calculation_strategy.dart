import '../matrix.dart';

abstract class CalculationStrategy {
  Matrix calculate(DateTime birthDate);
}