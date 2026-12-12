import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/meal.dart';
import '../services/favorites_provider.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final saved = context.watch<FavoritesProvider>().isFavorite(meal.id);
    return IconButton(
      tooltip: saved ? 'Quitar de favoritos' : 'Guardar en favoritos',
      icon: Icon(saved ? Icons.favorite : Icons.favorite_border),
      onPressed: () => context.read<FavoritesProvider>().toggle(meal),
    );
  }
}
