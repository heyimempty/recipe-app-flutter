class Ingredient {
  final String name;
  final double carbsPer100g;
  final double proteinPer100g;
  final double kcalPer100g;
  final double fatPer100g;

  Ingredient({
    required this.name,
    required this.carbsPer100g,
    required this.proteinPer100g,
    required this.kcalPer100g,
    required this.fatPer100g,
  });

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      name: json['name'],
      carbsPer100g: json['carbsPer100g'],
      proteinPer100g: json['proteinPer100g'],
      kcalPer100g: json['kcalPer100g'],
      fatPer100g: json['fatPer100g'],
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'carbsPer100g': carbsPer100g,
        'proteinPer100g': proteinPer100g,
        'kcalPer100g': kcalPer100g,
        'fatPer100g': fatPer100g,
      };
}
