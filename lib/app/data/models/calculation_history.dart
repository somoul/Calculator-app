import 'package:get_storage/get_storage.dart';

class CalculationHistory {
  final String id;
  final String expression;
  final String result;
  final DateTime timestamp;

  CalculationHistory({
    required this.id,
    required this.expression,
    required this.result,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'expression': expression,
    'result': result,
    'timestamp': timestamp.toIso8601String(),
  };

  factory CalculationHistory.fromJson(Map<String, dynamic> json) =>
      CalculationHistory(
        id: json['id'] as String,
        expression: json['expression'] as String,
        result: json['result'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
      );

  @override
  String toString() => '$expression = $result';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CalculationHistory &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          expression == other.expression &&
          result == other.result;

  @override
  int get hashCode =>
      id.hashCode ^ expression.hashCode ^ result.hashCode ^ timestamp.hashCode;
}