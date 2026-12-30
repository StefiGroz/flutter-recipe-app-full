class Recipe {
  final String name;
  final String image;
  final String category;
  final String area;
  final String instructions;
  final String youtubeUrl;
  final List<String> ingredients;

  Recipe({
    required this.name,
    required this.image,
    required this.category,
    required this.area,
    required this.instructions,
    required this.youtubeUrl,
    required this.ingredients,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final ingredient = (json['strIngredient$i'] ?? '').toString().trim();
      final measure = (json['strMeasure$i'] ?? '').toString().trim();
      if (ingredient.isEmpty) continue;
      ingredients.add(measure.isEmpty ? ingredient : '$ingredient - $measure');
    }

    return Recipe(
      name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: (json['strInstructions'] ?? '').toString().trim(),
      youtubeUrl: (json['strYoutube'] ?? '').toString().trim(),
      ingredients: ingredients,
    );
  }
}
