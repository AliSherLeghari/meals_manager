import 'package:flutter/material.dart';

class AddMealsScreen extends StatefulWidget {
  const AddMealsScreen({super.key});

  @override
  State<AddMealsScreen> createState() => _AddMealsScreenState();
}

class _AddMealsScreenState extends State<AddMealsScreen> {
  DateTime selectedDate = DateTime.now();

  final breakfastController = TextEditingController();
  final lunchController = TextEditingController();
  final dinnerController = TextEditingController();

  @override
  void dispose() {
    breakfastController.dispose();
    lunchController.dispose();
    dinnerController.dispose();

    super.dispose();
  }

  Future<void> selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Meals of the Day',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // Date selector
            _buildDateSelector(),

            const SizedBox(height: 20),

            // Breakfast
            _buildMealCard(
              title: 'Breakfast',
              icon: Icons.free_breakfast,
              controller: breakfastController,
            ),

            // Lunch
            _buildMealCard(
              title: 'Lunch',
              icon: Icons.lunch_dining,
              controller: lunchController,
            ),

            // Dinner
            _buildMealCard(
              title: 'Dinner',
              icon: Icons.dinner_dining,
              controller: dinnerController,
            ),

            const SizedBox(height: 20),

            // Buttons
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: selectDate,

        child: Padding(
          padding: const EdgeInsets.all(18),

          child: Row(
            children: [

              const Icon(
                Icons.calendar_month,
                color: Colors.blue,
                size: 30,
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      'Selected Date',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      _formatDate(selectedDate),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_drop_down,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMealCard({
    required String title,
    required IconData icon,
    required TextEditingController controller,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Row(
              children: [

                Container(
                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Icon(
                    icon,
                    color: Colors.blue,
                    size: 28,
                  ),
                ),

                const SizedBox(width: 14),

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            const Text(
              'Number of Persons',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: controller,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                hintText: 'Enter number of persons',
                prefixIcon: Icon(Icons.people),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [

        Expanded(
          child: ElevatedButton.icon(
            onPressed: saveMeal,

            icon: const Icon(Icons.save),

            label: const Text('Save'),

            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                vertical: 16,
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: OutlinedButton.icon(
            onPressed: updateMeal,

            icon: const Icon(Icons.edit),

            label: const Text('Update'),

            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                vertical: 16,
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: OutlinedButton.icon(
            onPressed: deleteMeal,

            icon: const Icon(Icons.delete),

            label: const Text('Delete'),

            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(
                vertical: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void saveMeal() {
    debugPrint('Save pressed');
  }

  void updateMeal() {
    debugPrint('Update pressed');
  }

  void deleteMeal() {
    debugPrint('Delete pressed');
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}