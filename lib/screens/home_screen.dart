import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../services/theme_provider.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import '../widgets/search_form.dart';
import 'detail_screen.dart';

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

  Future<void> _refresh() async {
    final future = _service.search(_query);
    setState(() => _meals = future);
    await future;
  }

  Future<void> _surprise() async {
    try {
      final meal = await _service.random();
      if (!mounted) return;
      if (meal == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No hay recetas disponibles.')),
        );
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailScreen(meal: meal)),
      );
    } on Exception catch (error, stackTrace) {
      debugPrint('No se pudo obtener una receta: $error\n$stackTrace');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo obtener una receta.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png', height: 28),
            const SizedBox(width: 8),
            const Text('Recetario'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Receta sorpresa',
            icon: const Icon(Icons.casino),
            onPressed: _surprise,
          ),
          IconButton(
            tooltip: 'Cambiar tema',
            icon: Icon(theme.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: theme.toggle,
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
                  return ErrorView(onRetry: () => _load(_query));
                }
                final meals = snapshot.data ?? [];
                if (meals.isEmpty) {
                  return const Center(child: Text('Sin resultados.'));
                }
                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: meals.length,
                    itemBuilder: (_, i) => MealCard(meal: meals[i]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}