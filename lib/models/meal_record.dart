class MealRecord {
  final String id;
  final DateTime date;
  final int breakfastPersons;
  final int lunchPersons;
  final int dinnerPersons;

  MealRecord({
    required this.id,
    required this.date,
    required this.breakfastPersons,
    required this.lunchPersons,
    required this.dinnerPersons,
  });

  int get totalPersons {
    return breakfastPersons +
        lunchPersons +
        dinnerPersons;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'breakfastPersons': breakfastPersons,
      'lunchPersons': lunchPersons,
      'dinnerPersons': dinnerPersons,
    };
  }

  factory MealRecord.fromMap(Map<dynamic, dynamic> map) {
    return MealRecord(
      id: map['id'] as String,
      date: DateTime.parse(map['date'] as String),
      breakfastPersons: map['breakfastPersons'] as int,
      lunchPersons: map['lunchPersons'] as int,
      dinnerPersons: map['dinnerPersons'] as int,
    );
  }
}