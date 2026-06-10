import 'package:flutter/material.dart';

import '../models/meal_plan_model.dart';
import '../services/api_service.dart';

class MealPlanProvider extends ChangeNotifier {

  List<MealPlan> _mealPlans = [];

  List<MealPlan> get mealPlans => _mealPlans;

  bool isLoading = false;

  Future<void> getMealPlans() async {

    isLoading = true;
    notifyListeners();

    try {

      final data =
          await ApiService.getMealPlans();

      _mealPlans = data
          .map<MealPlan>(
            (json) =>
                MealPlan.fromJson(json),
          )
          .toList();

    } catch (e) {

      debugPrint(
        "MealPlan Error: $e",
      );
    }

    isLoading = false;
    notifyListeners();
  }
}