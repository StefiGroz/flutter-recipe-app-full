import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class MealApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http.get(Uri.parse('$_baseUrl/$path'));
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<Category>> getCategories() async {
    final data = await _get('categories.php');
    final List list = data['categories'] ?? [];
    return list.map((json) => Category.fromJson(json)).toList();
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final data = await _get(
      'filter.php?c=${Uri.encodeQueryComponent(category)}',
    );
    final List list = data['meals'] ?? [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  Future<List<Meal>> searchMeals(String query, String category) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(query)}');
    final List list = data['meals'] ?? [];
    return list
        .where((json) => json['strCategory'] == category)
        .map((json) => Meal.fromJson(json))
        .toList();
  }

  Future<Recipe> getRecipeById(String id) async {
    final data = await _get('lookup.php?i=$id');
    return Recipe.fromJson(data['meals'][0]);
  }

  Future<Recipe> getRandomRecipe() async {
    final data = await _get('random.php');
    return Recipe.fromJson(data['meals'][0]);
  }
}
