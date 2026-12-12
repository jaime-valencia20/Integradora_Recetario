import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/favorites_provider.dart';
import '../widgets/meal_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final meals = context.watch<FavoritesProvider>().items;
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: meals.isEmpty
          ? const Center(child: Text('Toca el corazón para guardar recetas.'))
          : ListView.builder(
              itemCount: meals.length,
              itemBuilder: (_, i) => MealCard(meal: meals[i]),
            ),
    );
  }
}
