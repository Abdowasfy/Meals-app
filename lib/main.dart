import 'package:flutter/material.dart';
import 'package:meals_app/networking/api_helper.dart';
import 'package:meals_app/pages/add_meal.dart';
import 'package:meals_app/pages/homescreen.dart';
import 'package:meals_app/pages/onboarding_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.initDio();
  runApp(const MealsApp());
}

class MealsApp extends StatelessWidget {
  const MealsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meals App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: OnboardingScreen(),
    );
  }
}
