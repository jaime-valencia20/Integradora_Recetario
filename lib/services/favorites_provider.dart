import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesProvider extends ChangeNotifier {
  static const _key = 'favorites';
  final Map<String, Meal> _items = {};

  List<Meal> get items => _items.values.toList();

  bool isFavorite(String id) => _items.containsKey(id);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    for (final text in prefs.getStringList(_key) ?? <String>[]) {
      final meal = Meal.fromJson(jsonDecode(text) as Map<String, dynamic>);
      _items[meal.id] = meal;
    }
    notifyListeners();
  }

  Future<void> toggle(Meal meal) async {
    if (_items.remove(meal.id) == null) _items[meal.id] = meal;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      _items.values.map((m) => jsonEncode(m.toJson())).toList(),
    );
  }
}
