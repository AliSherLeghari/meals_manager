import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'providers/meal_provider.dart';
import 'repositories/meal_repository.dart';
import 'services/database_service.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  final databaseService = DatabaseService();

  await databaseService.init();

  final mealRepository = MealRepository(
    databaseService,
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => MealProvider(
        mealRepository,
      )..loadMeals(),

      child: const MessMealsApp(),
    ),
  );
}

class MessMealsApp extends StatelessWidget {
  const MessMealsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Meals Manager',

      theme: AppTheme.lightTheme,

      home: const HomeScreen(),
    );
  }
}