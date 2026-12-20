import '../models/recipe.dart';

double calculateTotalCarbs(Recipe recipe) {
  double totalCarbs = 0;
  recipe.ingredients.forEach((ingredient, grams) {
    totalCarbs += (ingredient.carbsPer100g / 100) * grams;
  });
  return totalCarbs;
}

double calculateTotalProtein(Recipe recipe) {
  double totalProtein = 0;
  recipe.ingredients.forEach((ingredient, grams) {
    totalProtein += (ingredient.proteinPer100g / 100) * grams;
  });
  return totalProtein;
}

double calculateTotalKcal(Recipe recipe) {
  double totalKcal = 0;
  recipe.ingredients.forEach((ingredient, grams) {
    totalKcal += (ingredient.kcalPer100g / 100) * grams;
  });
  return totalKcal;
}

double calculateTotalFat(Recipe recipe) {
  double totalFat = 0.0;
  recipe.ingredients.forEach((ingredient, grams) {
    totalFat += (ingredient.fatPer100g / 100) * grams;
  });
  return totalFat;
}
