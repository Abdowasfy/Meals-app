import 'package:flutter/material.dart';
import 'package:meals_app/model/food_model.dart';

class DetailsScreen extends StatelessWidget {
  final FoodModel food;

  const DetailsScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(food.title)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                food.image,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            Text(
              food.title,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                const Icon(Icons.access_time, color: Colors.orange),
                const SizedBox(width: 5),
                Text(food.time),
                Spacer(),
                const Icon(Icons.star, color: Colors.orange),
                const SizedBox(width: 5),
                Text(food.rating.toString()),

                //const SizedBox(width: 20),
              ],
            ),

            const SizedBox(height: 20),

            const Divider(color: Colors.grey, thickness: 1),

            const Text(
              "Description",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              food.description,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
