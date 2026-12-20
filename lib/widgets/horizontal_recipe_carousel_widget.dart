import 'dart:math';
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'recipe_card_widget.dart';

class HorizontalRecipeCarousel extends StatefulWidget {
  final List<Recipe> recipes;
  final int numberOfRecipes;

  const HorizontalRecipeCarousel(
      {super.key, required this.recipes, this.numberOfRecipes = 2});

  @override
  State<HorizontalRecipeCarousel> createState() =>
      _HorizontalRecipeCarouselState();
}

class _HorizontalRecipeCarouselState extends State<HorizontalRecipeCarousel> {
  List<Recipe> _selectedRecipes = [];

  @override
  void initState() {
    super.initState();
    _selectRandomRecipes();
  }

  void _selectRandomRecipes() {
    if (widget.recipes.length <= widget.numberOfRecipes) {
      _selectedRecipes = List.from(widget.recipes);
      return;
    }

    final random = Random();
    Set<int> selectedIndices = {};

    while (selectedIndices.length < widget.numberOfRecipes) {
      selectedIndices.add(random.nextInt(widget.recipes.length));
    }

    _selectedRecipes =
        selectedIndices.map((index) => widget.recipes[index]).toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 252,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _selectedRecipes.length,
        itemBuilder: (context, index) {
          final recipe = _selectedRecipes[index];
          return Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: RecipeCard(recipe: recipe),
          );
        },
      ),
    );
  }
}
