import '../calculation.dart';

abstract class CalculatorRepository {
  Calculation calculate(String expression);
}
