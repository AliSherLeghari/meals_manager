import 'package:flutter/foundation.dart';

import '../models/meal_record.dart';
import '../repositories/meal_repository.dart';

class MealProvider extends ChangeNotifier {
  final MealRepository repository;

  MealProvider(this.repository);

  List<MealRecord> _meals = [];

  List<MealRecord> get meals {
    return List.unmodifiable(_meals);
  }

  Future<void> loadMeals() async {
    _meals = repository.getAllMeals();

    notifyListeners();
  }

  MealRecord? getMealByDate(DateTime date) {
    for (final meal in _meals) {
      if (_isSameDate(meal.date, date)) {
        return meal;
      }
    }

    return null;
  }

  Future<void> saveMeal(MealRecord meal) async {
    await repository.saveMeal(meal);

    await loadMeals();
  }

  Future<void> deleteMeal(DateTime date) async {
    await repository.deleteMeal(date);

    await loadMeals();
  }

  bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year &&
        a.month == b.month &&
        a.day == b.day;
  }
}