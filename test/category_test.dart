import 'package:flutter_test/flutter_test.dart';
import 'package:recetario/models/category.dart';

void main() {
  test('MealCategory.fromJson lee los campos y tolera nulos', () {
    final c = MealCategory.fromJson({'idCategory': '1', 'strCategory': 'Beef'});
    expect(c.name, 'Beef');
    expect(c.image, '');
  });
}
