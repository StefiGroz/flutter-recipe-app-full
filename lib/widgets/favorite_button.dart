import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_service.dart';

class FavoriteButton extends StatelessWidget {
  final Meal meal;

  const FavoriteButton({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Meal>>(
      valueListenable: FavoritesService.favorites,
      builder: (context, favorites, _) {
        final isFavorite = FavoritesService.isFavorite(meal.id);
        return IconButton.filledTonal(
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          color: Colors.red,
          tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
          onPressed: () => FavoritesService.toggle(meal),
        );
      },
    );
  }
}
