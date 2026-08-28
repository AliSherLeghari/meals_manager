import 'package:hive_flutter/hive_flutter.dart';

class DatabaseService {
  static const String boxName = 'meal_records';

  Future<void> init() async {
    await Hive.initFlutter();

    await Hive.openBox<Map>(boxName);
  }

  Box<Map> get mealBox {
    return Hive.box<Map>(boxName);
  }

  Future<void> saveMeal(
    String id,
    Map<String, dynamic> meal,
  ) async {
    await mealBox.put(id, meal);
  }

  Map<dynamic, dynamic>? getMeal(String id) {
    return mealBox.get(id);
  }

  List<Map<dynamic, dynamic>> getAllMeals() {
    return mealBox.values.toList();
  }

  Future<void> deleteMeal(String id) async {
    await mealBox.delete(id);
  }
}