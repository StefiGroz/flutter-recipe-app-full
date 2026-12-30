import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../screens/recipe_screen.dart';
import '../services/meal_api_service.dart';
import 'meal_card.dart';

class MealGrid extends StatelessWidget {
  final List<Meal> meals;

  const MealGrid({super.key, required this.meals});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
      ),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];
        return MealCard(
          meal: meal,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecipeScreen(
                  title: 'Recipe',
                  recipe: MealApiService().getRecipeById(meal.id),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
