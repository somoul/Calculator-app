import 'package:flutter_test/flutter_test.dart';
import 'package:calculator_app/app/data/models/calculation_history.dart';

void main() {
  group('CalculationHistory', () {
    test('Create instance with all fields', () {
      final now = DateTime.now();
      final history = CalculationHistory(
        id: '123',
        expression: '2+3',
        result: '5',
        timestamp: now,
      );

      expect(history.id, '123');
      expect(history.expression, '2+3');
      expect(history.result, '5');
      expect(history.timestamp, now);
    });

    test('toJson serialization', () {
      final now = DateTime.now();
      final history = CalculationHistory(
        id: '123',
        expression: '5*4',
        result: '20',
        timestamp: now,
      );

      final json = history.toJson();
      expect(json['id'], '123');
      expect(json['expression'], '5*4');
      expect(json['result'], '20');
      expect(json['timestamp'], now.toIso8601String());
    });

    test('fromJson deserialization', () {
      final now = DateTime.now();
      final json = {
        'id': '123',
        'expression': '10/2',
        'result': '5',
        'timestamp': now.toIso8601String(),
      };

      final history = CalculationHistory.fromJson(json);
      expect(history.id, '123');
      expect(history.expression, '10/2');
      expect(history.result, '5');
    });

    test('toString representation', () {
      final history = CalculationHistory(
        id: '123',
        expression: '3+3',
        result: '6',
        timestamp: DateTime.now(),
      );

      expect(history.toString(), '3+3 = 6');
    });

    test('Equality comparison', () {
      final history1 = CalculationHistory(
        id: '123',
        expression: '2+2',
        result: '4',
        timestamp: DateTime.now(),
      );

      final history2 = CalculationHistory(
        id: '123',
        expression: '2+2',
        result: '4',
        timestamp: DateTime.now(),
      );

      expect(history1, history2);
    });

    test('Hash code consistency', () {
      final history = CalculationHistory(
        id: '123',
        expression: '2+2',
        result: '4',
        timestamp: DateTime.now(),
      );

      expect(history.hashCode, isNotNull);
    });
  });
}