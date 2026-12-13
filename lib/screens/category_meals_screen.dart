import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/error_view.dart';
import 'detail_screen.dart';

class CategoryMealsScreen extends StatefulWidget {
  const CategoryMealsScreen({super.key, required this.category});

  final MealCategory category;

  @override
  State<CategoryMealsScreen> createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  final _service = MealService();
  late Future<List<Meal>> _meals = _service.byCategory(widget.category.name);

  Future<void> _open(Meal summary) async {
    try {
      final full = await _service.lookup(summary.id);
      if (!mounted) return;
      if (full == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se encontró la receta.')),
        );
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailScreen(meal: full)),
      );
    } on Exception catch (error, stackTrace) {
      debugPrint('No se pudo abrir la receta: $error\n$stackTrace');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir la receta.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: FutureBuilder<List<Meal>>(
        future: _meals,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorView(
              onRetry: () => setState(
                () => _meals = _service.byCategory(widget.category.name),
              ),
            );
          }
          final meals = snapshot.data ?? [];
          if (meals.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No hay recetas en esta categoría.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return ListView.builder(
            itemCount: meals.length,
            itemBuilder: (_, i) => Card(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                
                //mejora creada por Steve Herrera
                leading: Image.network(
                  meals[i].image,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox(
                    width: 56,
                    height: 56,
                    child: Icon(Icons.restaurant),
                  ),
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const SizedBox(
                      width: 56,
                      height: 56,
                      child: Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    );
                  },
                ),
                title: Text(meals[i].name),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(meals[i]),
              ),
            ),
          );
        },
      ),
    );
  }
}
