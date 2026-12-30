import 'package:flutter/material.dart';

import '../screens/favorites_screen.dart';

class FavoritesScreenButton extends StatelessWidget {
  const FavoritesScreenButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.favorite),
      tooltip: 'Favorite recipes',
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FavoritesScreen()),
        );
      },
    );
  }
}
