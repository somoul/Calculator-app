import 'package:calculator_app/app/data/models/calculation_history.dart';
import 'package:calculator_app/app/data/services/calculator_service.dart';
import 'package:calculator_app/app/data/services/storage_service.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';


class CalculatorController extends GetxController {
  final CalculatorService _calculatorService;
  final StorageService _storageService;

  CalculatorController(this._calculatorService, this._storageService);

  final RxString display = RxString('0');
  final RxString expression = RxString('');
  final RxList<CalculationHistory> history = RxList<CalculationHistory>([]);
  final RxBool shouldResetDisplay = RxBool(false);

  @override
  void onInit() {
    super.onInit();
    _loadHistory();
  }

  void _loadHistory() {
    try {
      final loadedHistory = _storageService.getHistory();
      history.assignAll(loadedHistory);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load history');
    }
  }

  void appendNumber(String number) {
    if (shouldResetDisplay.value) {
      display.value = number;
      shouldResetDisplay.value = false;
    } else {
      display.value = display.value == '0' ? number : display.value + number;
    }
    expression.value = display.value;
  }

  void appendOperator(String operator) {
    if (display.value.isEmpty ||
        _endsWithOperator(display.value) ||
        display.value == '0') {
      return;
    }
    display.value += operator;
    expression.value = display.value;
    shouldResetDisplay.value = false;
  }

  void appendDecimal() {
    final parts = display.value.split(RegExp(r'[+\-×÷]')).last;
    if (!parts.contains('.')) {
      display.value += '.';
      expression.value = display.value;
      shouldResetDisplay.value = false;
    }
  }

  void calculate() {
    if (display.value.isEmpty || expression.value.isEmpty) return;

    final result = _calculatorService.evaluate(display.value);

    if (result != 'Error') {
      final historyItem = CalculationHistory(
        id: const Uuid().v4(),
        expression: expression.value,
        result: result,
        timestamp: DateTime.now(),
      );

      history.insert(0, historyItem);
      _saveHistory();

      display.value = result;
      expression.value = result;
      shouldResetDisplay.value = true;
    } else {
      display.value = 'Error';
      shouldResetDisplay.value = true;
    }
  }

  void clear() {
    display.value = '0';
    expression.value = '';
    shouldResetDisplay.value = false;
  }

  void delete() {
    if (display.value.isNotEmpty && display.value != '0') {
      display.value = display.value.substring(0, display.value.length - 1);
      if (display.value.isEmpty) {
        display.value = '0';
      }
      expression.value = display.value;
      shouldResetDisplay.value = false;
    }
  }

  void toggleSign() {
    if (display.value.isNotEmpty && display.value != '0') {
      if (display.value.startsWith('-')) {
        display.value = display.value.substring(1);
      } else {
        display.value = '-${display.value}';
      }
      expression.value = display.value;
    }
  }

  void appendPercent() {
    if (display.value.isNotEmpty && display.value != '0') {
      final value = _calculatorService.getNumericValue(display.value) / 100;
      display.value = value.toStringAsFixed(8)
          .replaceAll(RegExp(r'0+$'), '')
          .replaceAll(RegExp(r'\.$'), '');
      expression.value = display.value;
      shouldResetDisplay.value = true;
    }
  }

  void appendSquareRoot() {
    if (display.value.isNotEmpty && display.value != '0') {
      display.value = 'sqrt(${display.value})';
      expression.value = display.value;
      shouldResetDisplay.value = false;
    }
  }

  void appendSquare() {
    if (display.value.isNotEmpty && display.value != '0') {
      display.value = '(${display.value})^2';
      expression.value = display.value;
      shouldResetDisplay.value = false;
    }
  }

  void selectHistoryItem(CalculationHistory item) {
    display.value = item.result;
    expression.value = item.result;
    shouldResetDisplay.value = true;
  }

  void _saveHistory() {
    try {
      _storageService.saveHistory(history.toList());
    } catch (e) {
      Get.snackbar('Error', 'Failed to save history');
    }
  }

  bool _endsWithOperator(String str) {
    return str.endsWith('+') ||
        str.endsWith('-') ||
        str.endsWith('×') ||
        str.endsWith('÷');
  }
}
