import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:meals_app/model/meal_model.dart';
import 'package:meals_app/pages/add_meal.dart';
import 'package:meals_app/pages/details_screen.dart';
import 'package:meals_app/services/meal_service.dart';
import 'package:meals_app/widget/custom_food_card.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  List<MealModel> meals = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getMeals();
  }

  Future<void> getMeals() async {
    try {
      meals = await MealService.getMeals();
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddMeal(),
            ),
          );
        },
        backgroundColor: Colors.white,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
          side: const BorderSide(
            color: Colors.orange,
            width: 2,
          ),
        ),
        child: const Icon(
          Icons.add,
          color: Colors.orange,
          size: 35,
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 250,
                    width: double.infinity,
                    child: Image.asset(
                      "assets/images/morefood.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Positioned(
                    left: 30,
                    top: 70,
                    child: Text(
                      "Welcome\nAdd A New\nRecipe",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const Gap(25),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Your Food",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const Gap(20),

              if (isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: CircularProgressIndicator(),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: meals.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 20,
                      childAspectRatio: .9,
                    ),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DetailsScreen(meal: meals[index]),
                            ),
                          );
                        },
                        child: CustomFoodCard(
                          image: meals[index].image,
                          title: meals[index].title,
                        ),
                      );
                    },
                  ),
                ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}