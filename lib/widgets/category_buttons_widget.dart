import 'package:flutter/material.dart';
import '../models/recipe.dart';

class CategoryButtons extends StatefulWidget {
  final Function(RecipeCategory) onCategorySelected;
  final RecipeCategory initialCategory;

  const CategoryButtons({
    super.key,
    required this.onCategorySelected,
    required this.initialCategory,
  });

  @override
  State<CategoryButtons> createState() => _CategoryButtonsState();
}

class _CategoryButtonsState extends State<CategoryButtons> {
  late RecipeCategory _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: RecipeCategory.values.map((category) {
          return Row(
            children: [
              _buildCategoryButton(category),
              if (category != RecipeCategory.values.last)
                const SizedBox(width: 16),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildCategoryButton(RecipeCategory category) {
    final isSelected = _selectedCategory == category;
    String categoryName = category.toString().split('.').last;
    categoryName = categoryName[0].toUpperCase() + categoryName.substring(1);

    return InkWell(
      onTap: () {
        setState(() {
          _selectedCategory = category;
        });
        widget.onCategorySelected(category);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF70B9BE) : const Color(0xFFF2F2F2),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: const Color(0xFFE0E0E0),
            width: 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color.fromRGBO(0, 0, 0, 0.1),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          categoryName,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
