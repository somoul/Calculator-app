import 'package:get_storage/get_storage.dart';
import '../models/calculation_history.dart';
import '../../config/app_config.dart';

class StorageService {
  static const String _historyKey = '${AppConfig.storagePrefix}history';
  final GetStorage _storage = GetStorage();

  Future<void> saveHistory(List<CalculationHistory> history) async {
    try {
      final jsonList =
          history.map((item) => item.toJson()).toList();
      await _storage.write(_historyKey, jsonList);
    } catch (e) {
      throw Exception('Failed to save history: $e');
    }
  }

  List<CalculationHistory> getHistory() {
    try {
      final jsonList = _storage.read(_historyKey) ?? [];
      if (jsonList is! List) return [];

      return (jsonList as List)
          .map((item) => CalculationHistory.fromJson(
              Map<String, dynamic>.from(item as Map)))
          .toList();
    } catch (e) {
      throw Exception('Failed to load history: $e');
    }
  }

  Future<void> clearHistory() async {
    try {
      await _storage.remove(_historyKey);
    } catch (e) {
      throw Exception('Failed to clear history: $e');
    }
  }
}