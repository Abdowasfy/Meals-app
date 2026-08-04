import 'package:flutter/material.dart';
import 'package:meals_app/model/meal_model.dart';

class DetailsScreen extends StatelessWidget {
  final MealModel meal;

  const DetailsScreen({
    super.key,
    required this.meal,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(meal.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              meal.image,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 20),

            Text(
              meal.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                const Icon(Icons.category, color: Colors.orange),
                const SizedBox(width: 5),
                Text(meal.category),

                const Spacer(),

                const Icon(Icons.location_on, color: Colors.orange),
                const SizedBox(width: 5),
                Text(meal.area),
              ],
            ),

            const SizedBox(height: 20),

            const Divider(),

            const Text(
              "Description",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              meal.description,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}