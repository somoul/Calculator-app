import 'package:flutter_test/flutter_test.dart';
import 'package:calculator_app/app/data/services/calculator_service.dart';

void main() {
  group('CalculatorService', () {
    late CalculatorService service;

    setUp(() {
      service = CalculatorService();
    });

    group('Basic Operations', () {
      test('Addition: 2 + 3 = 5', () {
        expect(service.evaluate('2+3'), '5');
      });

      test('Subtraction: 5 - 2 = 3', () {
        expect(service.evaluate('5-2'), '3');
      });

      test('Multiplication: 4 * 5 = 20', () {
        expect(service.evaluate('4*5'), '20');
      });

      test('Division: 10 / 2 = 5', () {
        expect(service.evaluate('10/2'), '5');
      });

      test('Division with decimals: 7 / 2 = 3.5', () {
        expect(service.evaluate('7/2'), '3.5');
      });
    });

    group('Complex Expressions', () {
      test('Order of operations: 2 + 3 * 4 = 14', () {
        expect(service.evaluate('2+3*4'), '14');
      });

      test('Parentheses: (2 + 3) * 4 = 20', () {
        expect(service.evaluate('(2+3)*4'), '20');
      });

      test('Multiple operations: 10 + 5 - 3 * 2 = 9', () {
        expect(service.evaluate('10+5-3*2'), '9');
      });
    });

    group('Advanced Operations', () {
      test('Square root: sqrt(16) = 4', () {
        expect(service.evaluate('sqrt(16)'), '4');
      });

      test('Power: 2^3 = 8', () {
        expect(service.evaluate('2^3'), '8');
      });

      test('Square: (5)^2 = 25', () {
        expect(service.evaluate('(5)^2'), '25');
      });
    });

    group('Symbol Replacement', () {
      test('Multiplication symbol: 4 × 5 = 20', () {
        expect(service.evaluate('4×5'), '20');
      });

      test('Division symbol: 10 ÷ 2 = 5', () {
        expect(service.evaluate('10÷2'), '5');
      });
    });

    group('Error Handling', () {
      test('Invalid expression returns Error', () {
        expect(service.evaluate('5++3'), 'Error');
      });

      test('Division by zero returns Error', () {
        expect(service.evaluate('5/0'), 'Error');
      });

      test('Empty expression returns Error', () {
        expect(service.evaluate(''), 'Error');
      });
    });

    group('Numeric Conversion', () {
      test('Valid number conversion', () {
        expect(service.getNumericValue('42'), 42.0);
      });

      test('Decimal number conversion', () {
        expect(service.getNumericValue('3.14'), 3.14);
      });

      test('Invalid number returns 0', () {
        expect(service.getNumericValue('abc'), 0.0);
      });
    });

    group('Expression Validation', () {
      test('Valid expression returns true', () {
        expect(service.isValidExpression('2+3'), true);
      });

      test('Invalid expression returns false', () {
        expect(service.isValidExpression('2++3'), false);
      });

      test('Empty expression returns false', () {
        expect(service.isValidExpression(''), false);
      });
    });
  });
}