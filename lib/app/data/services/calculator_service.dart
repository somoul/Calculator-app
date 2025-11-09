import 'package:math_expressions/math_expressions.dart';

class CalculatorService {
  String evaluate(String expression) {
    try {
      final sanitized = _sanitizeExpression(expression);
      if (sanitized.isEmpty) return 'Error';

      final parser = Parser();
      final expr = parser.parse(sanitized);
      final cm = ContextModel();
      final result = expr.evaluate(EvaluationType.REAL, cm);

      return _formatResult(result);
    } catch (e) {
      return 'Error';
    }
  }

  String _sanitizeExpression(String expr) {
    expr = expr.replaceAll('×', '*').replaceAll('÷', '/');
    expr = expr.replaceAll(' ', '');
    return expr;
  }

  String _formatResult(dynamic result) {
    if (result is double) {
      if (result == result.toInt()) {
        return result.toInt().toString();
      }
      return result.toStringAsFixed(8)
          .replaceAll(RegExp(r'0+$'), '')
          .replaceAll(RegExp(r'\.$'), '');
    }
    return result.toString();
  }

  bool isValidExpression(String expr) {
    try {
      if (expr.isEmpty) return false;
      evaluate(expr);
      return true;
    } catch (e) {
      return false;
    }
  }

  double getNumericValue(String value) {
    try {
      return double.parse(value);
    } catch (e) {
      return 0.0;
    }
  }
}
