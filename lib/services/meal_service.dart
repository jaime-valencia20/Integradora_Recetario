import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class MealService {
  Future<List<Meal>> search(String query) async {
    final uri = Uri.https(
      'www.themealdb.com',
      '/api/json/v1/1/search.php',
      {'s': query},
    );
    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Error ${response.statusCode}');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final meals = data['meals'] as List? ?? [];
    return meals
        .map((e) => Meal.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
