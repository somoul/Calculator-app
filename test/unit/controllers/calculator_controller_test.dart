import 'package:calculator_app/app/data/models/calculation_history.dart';
import 'package:calculator_app/app/modules/controllers/calculator_controller.dart' show CalculatorController;
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mockito/mockito.dart';
import 'package:calculator_app/app/data/services/calculator_service.dart';
import 'package:calculator_app/app/data/services/storage_service.dart';


class MockCalculatorService extends Mock implements CalculatorService {}

class MockStorageService extends Mock implements StorageService {}

void main() {
  group('CalculatorController', () {
    late CalculatorController controller;
    late MockCalculatorService mockCalculatorService;
    late MockStorageService mockStorageService;
     final RxList<CalculationHistory> history = RxList<CalculationHistory>([]);

    setUp(() {
      mockCalculatorService = MockCalculatorService();
      mockStorageService = MockStorageService();

      when(mockStorageService.getHistory()).thenReturn([]);
      when(mockStorageService.saveHistory(history))
          .thenAnswer((_) async => Future.value());
      when(mockStorageService.clearHistory())
          .thenAnswer((_) async => Future.value());

      controller = CalculatorController(
        mockCalculatorService,
        mockStorageService,
      );
    });

    group('Number Input', () {
      test('Initial display is 0', () {
        expect(controller.display.value, '0');
      });

      test('Appending number 5 shows 5', () {
        controller.appendNumber('5');
        expect(controller.display.value, '5');
      });

      test('Appending multiple numbers: 1, 2, 3 shows 123', () {
        controller.appendNumber('1');
        controller.appendNumber('2');
        controller.appendNumber('3');
        expect(controller.display.value, '123');
      });
    });

    group('Operator Input', () {
      test('Appending operator after number', () {
        controller.appendNumber('5');
        controller.appendOperator('+');
        expect(controller.display.value, '5+');
      });

      test('Cannot append operator without number', () {
        controller.appendOperator('+');
        expect(controller.display.value, '0');
      });

      test('Multiple operators: 5 + 3 × 2', () {
        controller.appendNumber('5');
        controller.appendOperator('+');
        controller.appendNumber('3');
        controller.appendOperator('×');
        controller.appendNumber('2');
        expect(controller.display.value, '5+3×2');
      });
    });

    group('Decimal Input', () {
      test('Appending decimal point', () {
        controller.appendNumber('5');
        controller.appendDecimal();
        expect(controller.display.value, '5.');
      });

      test('Cannot add multiple decimals', () {
        controller.appendNumber('5');
        controller.appendDecimal();
        controller.appendDecimal();
        expect(controller.display.value, '5.');
      });
    });

    group('Calculation', () {
      test('Simple addition: 2 + 3 = 5', () {
        when(mockCalculatorService.evaluate('2+3')).thenReturn('5');

        controller.appendNumber('2');
        controller.appendOperator('+');
        controller.appendNumber('3');
        controller.calculate();

        expect(controller.display.value, '5');
        verify(mockCalculatorService.evaluate('2+3')).called(1);
      });

      test('Calculation adds to history', () {
        when(mockCalculatorService.evaluate('5+3')).thenReturn('8');

        controller.appendNumber('5');
        controller.appendOperator('+');
        controller.appendNumber('3');
        controller.calculate();

        expect(controller.history.length, 1);
        expect(controller.history[0].result, '8');
      });
    });

    group('Clear Function', () {
      test('Clear resets display to 0', () {
        controller.appendNumber('123');
        controller.clear();
        expect(controller.display.value, '0');
      });
    });

    group('Delete Function', () {
      test('Delete removes last character', () {
        controller.appendNumber('123');
        controller.delete();
        expect(controller.display.value, '12');
      });

      test('Delete on single digit shows 0', () {
        controller.appendNumber('5');
        controller.delete();
        expect(controller.display.value, '0');
      });
    });

    group('Toggle Sign', () {
      test('Toggle sign makes positive negative', () {
        controller.appendNumber('5');
        controller.toggleSign();
        expect(controller.display.value, '-5');
      });

      test('Toggle sign twice returns to positive', () {
        controller.appendNumber('5');
        controller.toggleSign();
        controller.toggleSign();
        expect(controller.display.value, '5');
      });
    });

    group('Percent Function', () {
      test('Percent of 100 is 1', () {
        controller.appendNumber('100');
        controller.appendPercent();
        expect(controller.display.value, '1');
      });
    });

    group('Square Root', () {
      test('Square root adds sqrt function', () {
        controller.appendNumber('16');
        controller.appendSquareRoot();
        expect(controller.display.value, 'sqrt(16)');
      });
    });

    group('Square', () {
      test('Square wraps in parentheses and adds ^2', () {
        controller.appendNumber('5');
        controller.appendSquare();
        expect(controller.display.value.contains('^2'), true);
      });
    });
  });
}