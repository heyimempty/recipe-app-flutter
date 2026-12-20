import 'ingredient.dart';
import 'mock_ingredients.dart';

enum RecipeCategory { breakfast, lunch, dinner }

class Recipe {
  final String id;
  final String title;
  final String description;
  final int minutesToMake;
  final String photography;
  final Map<Ingredient, double> ingredients;
  final RecipeCategory category;
  int likes;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.minutesToMake,
    required this.photography,
    required this.ingredients,
    required this.category,
    this.likes = 0,
    this.steps = const [],
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    final ingredientsMap = <Ingredient, double>{};
    final ingredientsJson = json['ingredients'] as Map<String, dynamic>;
    ingredientsJson.forEach((key, value) {
      final ingredient =
          allMockIngredients.firstWhere((ing) => ing.name == key);
      ingredientsMap[ingredient] = value as double;
    });

    List<String> stepsList = [];
    if (json['steps'] != null) {
      stepsList = List<String>.from(json['steps']);
    }

    return Recipe(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      minutesToMake: json['minutesToMake'],
      photography: json['photography'],
      ingredients: ingredientsMap,
      category: RecipeCategory.values.byName(json['category']),
      likes: json['likes'] ?? 0,
      steps: stepsList,
    );
  }

  Map<String, dynamic> toJson() {
    final ingredientsJson = <String, double>{};
    ingredients.forEach((key, value) {
      ingredientsJson[key.name] = value;
    });

    return {
      'id': id,
      'title': title,
      'description': description,
      'minutesToMake': minutesToMake,
      'photography': photography,
      'ingredients': ingredientsJson,
      'category': category.name,
      'likes': likes,
      'steps': steps,
    };
  }

  void toggleLike(bool isLiked) {
    likes += isLiked ? 1 : -1;
  }
}
