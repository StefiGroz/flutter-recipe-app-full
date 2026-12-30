import 'package:flutter/material.dart';

import '../screens/recipe_screen.dart';
import '../services/meal_api_service.dart';

class RandomRecipeButton extends StatelessWidget {
  const RandomRecipeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.shuffle),
      tooltip: 'Random recipe of the day',
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RecipeScreen(
              title: 'Random recipe of the day',
              recipe: MealApiService().getRandomRecipe(),
            ),
          ),
        );
      },
    );
  }
}
