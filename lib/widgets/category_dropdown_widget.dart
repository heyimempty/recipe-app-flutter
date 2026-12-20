import 'package:flutter/material.dart';
import '../models/recipe.dart';

class CategoryDropdownWidget extends StatelessWidget {
  final RecipeCategory? selectedCategory;
  final ValueChanged<RecipeCategory?> onChanged;

  const CategoryDropdownWidget(
      {super.key, required this.selectedCategory, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<RecipeCategory>(
        decoration: const InputDecoration(labelText: 'Category'),
        value: selectedCategory,
        items: RecipeCategory.values
            .map((category) => DropdownMenuItem<RecipeCategory>(
                value: category,
                child: Text(category.toString().split('.').last)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
