import 'package:flutter/material.dart';

import '../models/recipe_model.dart';
import '../services/api_service.dart';

class RecipeProvider extends ChangeNotifier {

  List<Recipe> _recipes = [];

  List<Recipe> get recipes => _recipes;

  bool isLoading = false;

  Future<void> getRecipes() async {

    isLoading = true;
    notifyListeners();

    try {

      final data =
          await ApiService.getRecipes();

      _recipes = data
          .map<Recipe>(
            (json) =>
                Recipe.fromJson(json),
          )
          .toList();

    } catch (e) {

      debugPrint(
        "Error: $e",
      );
    }

    isLoading = false;
    notifyListeners();
  }
}