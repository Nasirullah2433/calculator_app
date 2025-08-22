import 'package:math_expressions/math_expressions.dart';
import '../../domain/entities/calculation.dart';
import '../../domain/entities/repositories/calculator_repository.dart';

class CalculatorRepositoryImpl implements CalculatorRepository {
  @override
  Calculation calculate(String expression) {
    try {
      String parsed = expression.replaceAll("×", "*").replaceAll("÷", "/");

      Parser p = Parser();
      Expression exp = p.parse(parsed);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      return Calculation(expression: expression, result: eval);
    } catch (e) {
      return Calculation(expression: expression, result: double.nan);
    }
  }
}
