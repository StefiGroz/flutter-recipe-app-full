import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';

class RecipeScreen extends StatelessWidget {
  final String title;
  final Future<Recipe> recipe;

  const RecipeScreen({super.key, required this.title, required this.recipe});

  Future<void> _openYoutube(BuildContext context, String url) async {
    final opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not open the link.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: FutureBuilder<Recipe>(
        future: recipe,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Could not load the recipe.'));
          }
          return _buildRecipe(context, snapshot.data!);
        },
      ),
    );
  }

  Widget _buildRecipe(BuildContext context, Recipe recipe) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: Image.network(recipe.image, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(recipe.name, style: textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text(
                  [
                    recipe.category,
                    recipe.area,
                  ].where((s) => s.isNotEmpty).join(' • '),
                ),
                if (recipe.youtubeUrl.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => _openYoutube(context, recipe.youtubeUrl),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Watch on YouTube'),
                  ),
                  Text(
                    recipe.youtubeUrl,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 20),
                Text('Ingredients', style: textTheme.titleLarge),
                const SizedBox(height: 8),
                for (final ingredient in recipe.ingredients)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text('• $ingredient'),
                  ),
                const SizedBox(height: 20),
                Text('Instructions', style: textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(recipe.instructions),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
