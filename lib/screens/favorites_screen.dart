import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_grid.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite recipes')),
      body: ValueListenableBuilder<List<Meal>>(
        valueListenable: FavoritesService.favorites,
        builder: (context, favorites, _) {
          if (favorites.isEmpty) {
            return const Center(child: Text('No favorite recipes yet.'));
          }
          return MealGrid(meals: favorites);
        },
      ),
    );
  }
}
