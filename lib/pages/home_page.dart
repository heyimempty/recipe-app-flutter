import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/recipe.dart';
import '../widgets/custom_bottom_nav_bar_widget.dart';
import '../widgets/greeting_widget.dart';
import '../models/mock_recipes.dart';
import '../widgets/horizontal_recipe_carousel_widget.dart';
import '../widgets/section_title_widget.dart';
import '../widgets/small_recipe_card_widget.dart';

class HomePage extends StatefulWidget {
  final SharedPreferences prefs;

  const HomePage({super.key, required this.prefs});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final int _currentIndex = 0;

  List<Recipe> _getMostLikedRecipes(List<Recipe> recipes) {
    recipes.sort((a, b) => b.likes.compareTo(a.likes));
    return recipes.take(6).toList();
  }

  @override
  Widget build(BuildContext context) {
    final mostLikedRecipes = _getMostLikedRecipes(mockRecipes);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 70),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GreetingWidget(prefs: widget.prefs),
              SectionTitle(title: 'Featured'),
              HorizontalRecipeCarousel(recipes: mockRecipes),
              SectionTitle(title: 'Popular Recipes'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: mostLikedRecipes.take(6).map((recipe) {
                  return SizedBox(
                    width: (MediaQuery.of(context).size.width - 60) / 3,
                    child: SmallRecipeCard(recipe: recipe),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(currentIndex: _currentIndex),
    );
  }
}
