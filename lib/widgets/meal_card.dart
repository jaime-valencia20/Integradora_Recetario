import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../screens/detail_screen.dart';
import 'favorite_button.dart';

class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        leading: Image.network(
          meal.image,
          width: 64,
          height: 64,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const Icon(Icons.restaurant),
        ),
        title: Text(meal.name),
        subtitle: Text('${meal.category} (${meal.area})'),
        trailing: FavoriteButton(meal: meal),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailScreen(meal: meal)),
        ),
      ),
    );
  }
}
