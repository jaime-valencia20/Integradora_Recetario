class Meal {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String image;
  final List<String> ingredients;

  const Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.image,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    // La API envía strIngredient1..20; toJson guarda una lista.
    var items = (json['ingredients'] as List?)?.cast<String>();
    if (items == null) {
      items = [];
      for (var i = 1; i <= 20; i++) {
        final name = (json['strIngredient$i'] as String?)?.trim() ?? '';
        final measure = (json['strMeasure$i'] as String?)?.trim() ?? '';
        if (name.isNotEmpty) items.add('$name $measure'.trim());
      }
    }
    return Meal(
      id: json['idMeal'] as String? ?? '',
      name: json['strMeal'] as String? ?? 'Sin nombre',
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? '',
      image: json['strMealThumb'] as String? ?? '',
      ingredients: items,
    );
  }

  Map<String, dynamic> toJson() => {
        'idMeal': id,
        'strMeal': name,
        'strCategory': category,
        'strArea': area,
        'strInstructions': instructions,
        'strMealThumb': image,
        'ingredients': ingredients,
      };
}
