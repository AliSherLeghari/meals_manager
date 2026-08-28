import '../models/meal_record.dart';
import '../services/database_service.dart';

class MealRepository {
  final DatabaseService databaseService;

  MealRepository(this.databaseService);

  Future<void> saveMeal(MealRecord meal) async {
    await databaseService.saveMeal(
      meal.id,
      meal.toMap(),
    );
  }

  MealRecord? getMealByDate(DateTime date) {
    final id = _dateToId(date);

    final data = databaseService.getMeal(id);

    if (data == null) {
      return null;
    }

    return MealRecord.fromMap(data);
  }

  List<MealRecord> getAllMeals() {
    final data = databaseService.getAllMeals();

    return data
        .map((item) => MealRecord.fromMap(item))
        .toList();
  }

  Future<void> deleteMeal(DateTime date) async {
    final id = _dateToId(date);

    await databaseService.deleteMeal(id);
  }

  String _dateToId(DateTime date) {
    return '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }
}