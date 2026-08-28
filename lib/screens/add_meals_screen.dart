import 'package:flutter/material.dart';

class AddMealsScreen extends StatelessWidget {
  const AddMealsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Meals'),
      ),

      body: const Center(
        child: Text(
          'Add Meals Screen',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}