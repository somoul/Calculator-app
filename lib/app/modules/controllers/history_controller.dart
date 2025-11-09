import 'package:calculator_app/app/data/models/calculation_history.dart';
import 'package:calculator_app/app/data/services/storage_service.dart';
import 'package:get/get.dart';


class HistoryController extends GetxController {
  final StorageService _storageService;

  HistoryController(this._storageService);

  final RxList<CalculationHistory> history = RxList<CalculationHistory>([]);
  final RxBool isLoading = RxBool(false);

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  void loadHistory() {
    try {
      isLoading.value = true;
      final loadedHistory = _storageService.getHistory();
      history.assignAll(loadedHistory);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load history');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> clearHistory() async {
    try {
      await _storageService.clearHistory();
      history.clear();
      Get.snackbar('Success', 'History cleared');
    } catch (e) {
      Get.snackbar('Error', 'Failed to clear history');
    }
  }

  void deleteItem(String id) {
    try {
      history.removeWhere((item) => item.id == id);
      _storageService.saveHistory(history.toList());
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete item');
    }
  }

  Future<void> refreshHistory() async {
    loadHistory();
  }
}