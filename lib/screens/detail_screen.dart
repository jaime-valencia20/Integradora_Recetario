import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../widgets/favorite_button.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final titles = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      appBar: AppBar(
        title: Text(meal.name),
        actions: [FavoriteButton(meal: meal)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            meal.image,
            height: 240,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Icon(Icons.restaurant),
          ),
          const SizedBox(height: 16),
          Text('Ingredientes', style: titles),
          for (final item in meal.ingredients) Text(item),
          const SizedBox(height: 16),
          Text('Preparación', style: titles),
          Text(meal.instructions),
        ],
      ),
    );
  }
}
