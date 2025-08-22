import 'package:flutter/material.dart';
import 'calculator_button.dart';

class CalculatorKeyboard extends StatelessWidget {
  final Function(String) onPressed;

  const CalculatorKeyboard({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            CalculatorButton(
              text: "AC",
              color: Colors.orange,
              textColor: Colors.black,
              onPressed: () => onPressed("AC"),
            ),
            CalculatorButton(text: "%", onPressed: () => onPressed("%")),
            CalculatorButton(text: "⌫", onPressed: () => onPressed("⌫")),
            CalculatorButton(text: "÷", onPressed: () => onPressed("÷")),
          ],
        ),
        Row(
          children: [
            CalculatorButton(text: "7", onPressed: () => onPressed("7")),
            CalculatorButton(text: "8", onPressed: () => onPressed("8")),
            CalculatorButton(text: "9", onPressed: () => onPressed("9")),
            CalculatorButton(text: "×", onPressed: () => onPressed("×")),
          ],
        ),
        Row(
          children: [
            CalculatorButton(text: "4", onPressed: () => onPressed("4")),
            CalculatorButton(text: "5", onPressed: () => onPressed("5")),
            CalculatorButton(text: "6", onPressed: () => onPressed("6")),
            CalculatorButton(text: "+", onPressed: () => onPressed("+")),
          ],
        ),
        Row(
          children: [
            CalculatorButton(text: "1", onPressed: () => onPressed("1")),
            CalculatorButton(text: "2", onPressed: () => onPressed("2")),
            CalculatorButton(text: "3", onPressed: () => onPressed("3")),
            CalculatorButton(text: "-", onPressed: () => onPressed("-")),
          ],
        ),
        Row(
          children: [
            CalculatorButton(text: "0", onPressed: () => onPressed("0")),
            CalculatorButton(text: ".", onPressed: () => onPressed(".")),
            CalculatorButton(text: "=", onPressed: () => onPressed("=")),
          ],
        ),
      ],
    );
  }
}
