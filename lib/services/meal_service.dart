import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealService {
  static const _host = 'www.themealdb.com';

  Future<List> _get(String path, [Map<String, String>? query, String key = 'meals']) async {
    final uri = Uri.https(_host, '/api/json/v1/1/$path', query);
    final response = await http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Error ${response.statusCode}');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data[key] as List? ?? [];
  }

  Future<List<Meal>> search(String query) async {
    final list = await _get('search.php', {'s': query});
    return list.map((e) => Meal.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<MealCategory>> categories() async {
    final list = await _get('categories.php', null, 'categories');
    return list
        .map((e) => MealCategory.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Devuelve solo id, nombre e imagen; usa [lookup] para el detalle.
  Future<List<Meal>> byCategory(String category) async {
    final list = await _get('filter.php', {'c': category});
    return list.map((e) => Meal.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Meal?> lookup(String id) async {
    final list = await _get('lookup.php', {'i': id});
    return list.isEmpty ? null : Meal.fromJson(list.first as Map<String, dynamic>);
  }

  Future<Meal?> random() async {
    final list = await _get('random.php');
    return list.isEmpty ? null : Meal.fromJson(list.first as Map<String, dynamic>);
  }
}
