import 'package:calculator_app/app/modules/bindings/calculator_binding.dart';
import 'package:calculator_app/app/modules/views/calculator_view.dart';
import 'package:calculator_app/app/modules/views/history_view.dart';
import 'package:get/get.dart';


abstract class AppPages {
  AppPages._();

  static const initial = Routes.calculator;

  static final pages = [
    GetPage(
      name: Routes.calculator,
      page: () =>  CalculatorView(),
      binding: CalculatorBinding(),
    ),
    GetPage(
      name: Routes.history,
      page: () => const HistoryView(),
      binding: CalculatorBinding(),
    ),
  ];
}

abstract class Routes {
  Routes._();
  static const String calculator = '/';
  static const String history = '/history';
}
