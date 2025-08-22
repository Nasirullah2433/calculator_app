import 'package:flutter_test/flutter_test.dart';
import 'package:calculator_app/main.dart';
import 'package:calculator_app/features/calculator/data/repositories/calculator_repository_impl.dart';
import 'package:calculator_app/features/calculator/domain/usecases/perform_calculation.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    final repository = CalculatorRepositoryImpl();
    final performCalculation = PerformCalculation(repository);

    // Build our app with dependency
    await tester.pumpWidget(MyApp(performCalculation: performCalculation));

    // Example check (yahan tum apne calculator ke hisaab se update karna)
    expect(find.text('0'), findsAtLeastNWidgets(1));
  });
}
