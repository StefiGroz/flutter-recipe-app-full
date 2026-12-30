import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'screens/categories_screen.dart';
import 'screens/recipe_screen.dart';
import 'services/favorites_service.dart';
import 'services/meal_api_service.dart';
import 'services/notification_service.dart';

final navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase is not configured: $e');
  }
  await FavoritesService.load();

  runApp(const RecipeApp());

  WidgetsBinding.instance.addPostFrameCallback((_) {
    NotificationService().init(onOpenRecipe: _openRandomRecipe);
  });
}

void _openRandomRecipe() {
  navigatorKey.currentState?.push(
    MaterialPageRoute(
      builder: (_) => RecipeScreen(
        title: 'Random recipe of the day',
        recipe: MealApiService().getRandomRecipe(),
      ),
    ),
  );
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Recipes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const CategoriesScreen(),
    );
  }
}
