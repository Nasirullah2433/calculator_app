import '../entities/calculation.dart';
import '../entities/repositories/calculator_repository.dart';

class PerformCalculation {
  final CalculatorRepository repository;
  PerformCalculation(this.repository);

  Calculation call(String expression) {
    return repository.calculate(expression);
  }
}
