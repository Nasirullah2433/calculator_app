class CalculatorState {
  final String expression;
  final String result;

  CalculatorState({required this.expression, required this.result});

  factory CalculatorState.initial() {
    return CalculatorState(expression: "", result: "0");
  }
}
