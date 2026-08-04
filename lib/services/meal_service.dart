import 'package:meals_app/model/meal_model.dart';
import 'package:meals_app/networking/api_endpoints.dart';
import 'package:meals_app/networking/api_service.dart';

class MealService {
  static Future<List<MealModel>> getMeals() async {
    final response = await ApiService.get(
      endpoint: ApiEndpoints.search,
      queryParameters: {
        "s": "burger",
      },
    );

    final List meals = response.data["meals"];

    return meals.map((e) => MealModel.fromJson(e)).toList();
  }
}