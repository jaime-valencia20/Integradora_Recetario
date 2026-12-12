import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/meal_card.dart';
import '../widgets/search_form.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = MealService();
  String _query = '';
  late Future<List<Meal>> _meals = _service.search(_query);

  void _load(String query) {
    setState(() {
      _query = query;
      _meals = _service.search(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recetario'),
        actions: [
          IconButton(
            tooltip: 'Favoritos',
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesScreen()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: SearchForm(onSearch: _load),
          ),
          Expanded(
            child: FutureBuilder<List<Meal>>(
              future: _meals,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('No se pudo cargar. Revisa tu conexión.'),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => _load(_query),
                          child: const Text('Reintentar'),
                        ),
                      ],
                    ),
                  );
                }
                final meals = snapshot.data ?? [];
                if (meals.isEmpty) {
                  return const Center(child: Text('Sin resultados.'));
                }
                return ListView.builder(
                  itemCount: meals.length,
                  itemBuilder: (_, i) => MealCard(meal: meals[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
