import 'package:flutter_test/flutter_test.dart';
import 'package:lessons3month/view/calculator/calculator_expression_parser.dart';

void main() {
  group('CalculatorExpressionParser', () {
    test('respects operator precedence and parentheses', () {
      expect(CalculatorExpressionParser.evaluate('2 + 3 × 4'), 14);
      expect(CalculatorExpressionParser.evaluate('(2 + 3) × 4'), 20);
    });

    test('supports decimal and unary negative values', () {
      expect(CalculatorExpressionParser.evaluate('-0.5 + 2'), 1.5);
    });

    test('rejects division by zero', () {
      expect(
        () => CalculatorExpressionParser.evaluate('4 ÷ 0'),
        throwsFormatException,
      );
    });
  });
}
