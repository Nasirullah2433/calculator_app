import 'package:flutter_bloc/flutter_bloc.dart';
import 'calculator_event.dart';
import 'calculator_state.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc() : super(CalculatorState.initial()) {
    on<ButtonPressed>((event, emit) {
      String newExpression = state.expression;

      if (event.value == "AC") {
        emit(CalculatorState(expression: "", result: "0"));
      } else if (event.value == "⌫") {
        if (newExpression.isNotEmpty) {
          newExpression = newExpression.substring(0, newExpression.length - 1);
        }
        emit(CalculatorState(expression: newExpression, result: "0"));
      } else if (event.value == "=") {
        try {
          Parser p = Parser();
          Expression exp = p.parse(newExpression);
          ContextModel cm = ContextModel();
          double eval = exp.evaluate(EvaluationType.REAL, cm);
          emit(
            CalculatorState(expression: newExpression, result: eval.toString()),
          );
        } catch (_) {
          emit(CalculatorState(expression: newExpression, result: "Error"));
        }
      } else {
        newExpression += event.value;
        emit(CalculatorState(expression: newExpression, result: state.result));
      }
    });
  }
}
