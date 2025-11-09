import 'package:calculator_app/app/data/services/calculator_service.dart';
import 'package:calculator_app/app/data/services/storage_service.dart';
import 'package:calculator_app/app/modules/controllers/calculator_controller.dart';
import 'package:calculator_app/app/modules/controllers/history_controller.dart';
import 'package:get/get.dart';


class CalculatorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CalculatorService>(() => CalculatorService());
    Get.lazyPut<StorageService>(() => StorageService());
    Get.lazyPut<CalculatorController>(
      () => CalculatorController(
        Get.find<CalculatorService>(),
        Get.find<StorageService>(),
      ),
    );
    Get.lazyPut<HistoryController>(
      () => HistoryController(Get.find<StorageService>()),
    );
  }
}