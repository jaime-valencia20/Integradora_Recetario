import '../models/meal.dart';

/// Da formato de texto limpio a una receta para compartirla por mensajería.
class MealShareFormatter {
  static String format(
    Meal meal, {
    List<String>? ingredientsOverride,
    String? instructionsOverride,
  }) {
    final ingredients = ingredientsOverride ?? meal.ingredients;
    final instructions = (instructionsOverride ?? meal.instructions).trim();
    final buffer = StringBuffer();

    buffer.writeln('Receta: ${meal.name}');

    if (meal.category.isNotEmpty || meal.area.isNotEmpty) {
      final meta = [
        if (meal.category.isNotEmpty) meal.category,
        if (meal.area.isNotEmpty) meal.area,
      ].join(' • ');
      buffer.writeln(meta);
    }

    buffer.writeln();
    buffer.writeln('Ingredientes:');
    if (ingredients.isEmpty) {
      buffer.writeln('- Sin ingredientes registrados');
    } else {
      for (final item in ingredients) {
        final clean = item.trim();
        if (clean.isNotEmpty) buffer.writeln('- $clean');
      }
    }

    buffer.writeln();
    buffer.writeln('Preparación:');
    buffer.write(
      instructions.isEmpty ? 'Sin instrucciones disponibles.' : instructions,
    );

    return buffer.toString();
  }
}