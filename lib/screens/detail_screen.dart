import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/meal.dart';
import '../services/translation_service.dart';
import '../utils/meal_share_formatter.dart';
import '../widgets/favorite_button.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.meal});

  final Meal meal;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _translation = TranslationService();
  late Future<List<String>> _texts;
  List<String>? _translatedTexts;

  @override
  void initState() {
    super.initState();
    _texts = _translate();
  }

  Future<List<String>> _translate() async {
    final ingredients = await _translation.toSpanish(
      widget.meal.ingredients.join('\n'),
    );
    final instructions = await _translation.toSpanish(widget.meal.instructions);
    final result = [ingredients, instructions];
    _translatedTexts = result;
    return result;
  }

  void _retryTranslation() {
    setState(() {
      _translatedTexts = null;
      _texts = _translate();
    });
  }

  Future<void> _shareMeal() async {
    final text = MealShareFormatter.format(
      widget.meal,
      ingredientsOverride: _translatedTexts?[0].split('\n'),
      instructionsOverride: _translatedTexts?[1],
    );
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Receta copiada al portapapeles para compartir.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final meal = widget.meal;
    final titles = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      appBar: AppBar(
        title: Text(meal.name),
        actions: [
          IconButton(
            tooltip: 'Compartir receta',
            icon: const Icon(Icons.share),
            onPressed: _shareMeal,
          ),
          FavoriteButton(meal: meal),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Hero(
            tag: 'meal-${meal.id}',
            child: Image.network(
              meal.image,
              height: 240,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Icon(Icons.restaurant),
            ),
          ),
          const SizedBox(height: 16),
          FutureBuilder<List<String>>(
            future: _texts,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'No se pudo traducir el contenido. '
                        'Comprueba tu conexión e inténtalo de nuevo.',
                      ),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: _retryTranslation,
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                );
              }
              if (!snapshot.hasData) {
                return const Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    Text('Traduciendo...'),
                  ],
                );
              }
              final ingredients = snapshot.data![0].split('\n');
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ingredientes', style: titles),
                  for (final item in ingredients) Text('• $item'),
                  const SizedBox(height: 16),
                  Text('Preparación', style: titles),
                  Text(snapshot.data![1]),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}