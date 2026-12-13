import 'package:flutter_test/flutter_test.dart';
import 'package:recetario/models/meal.dart';
import 'package:recetario/utils/meal_share_formatter.dart';

void main() {
  test('formatea una receta completa con categoría, origen, ingredientes y pasos', () {
    const meal = Meal(
      id: '1',
      name: 'Ceviche',
      category: 'Seafood',
      area: 'Ecuadorian',
      instructions: 'Mezclar y servir frío.',
      image: 'https://example.com/ceviche.jpg',
      ingredients: ['Camarón 500g', 'Limón 4 unidades'],
    );

    final formatted = MealShareFormatter.format(meal);

    expect(formatted, contains('Receta: Ceviche'));
    expect(formatted, contains('Seafood • Ecuadorian'));
    expect(formatted, contains('- Camarón 500g'));
    expect(formatted, contains('- Limón 4 unidades'));
    expect(formatted, contains('Mezclar y servir frío.'));
  });

  test('usa textos traducidos cuando se proporcionan overrides', () {
    const meal = Meal(
      id: '2',
      name: 'Pasta',
      category: '',
      area: '',
      instructions: 'Boil water.',
      image: '',
      ingredients: ['Pasta 200g'],
    );

    final formatted = MealShareFormatter.format(
      meal,
      ingredientsOverride: ['Pasta 200g', 'Sal al gusto'],
      instructionsOverride: 'Hervir agua y cocinar.',
    );

    expect(formatted, contains('- Sal al gusto'));
    expect(formatted, contains('Hervir agua y cocinar.'));
    expect(formatted, isNot(contains('Boil water.')));
  });
}