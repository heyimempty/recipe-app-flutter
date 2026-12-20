import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/recipe.dart';
import '../models/mock_recipes.dart';
import '../widgets/recipe_card_widget.dart';
import '../widgets/custom_bottom_nav_bar_widget.dart';

class LikedPage extends StatefulWidget {
  const LikedPage({super.key});

  @override
  State<LikedPage> createState() => _LikedPageState();
}

class _LikedPageState extends State<LikedPage> {
  List<Recipe> _likedRecipes = [];
  bool _isLoading = true;
  static const int _currentIndex = 3;

  @override
  void initState() {
    super.initState();
    _loadLikedRecipes();
  }

  Future<void> _loadLikedRecipes() async {
    final prefs = await SharedPreferences.getInstance();
    final likedIds = prefs.getStringList('liked_recipe_ids') ?? [];
    setState(() {
      _likedRecipes =
          mockRecipes.where((recipe) => likedIds.contains(recipe.id)).toList();
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _likedRecipes.isEmpty
              ? _buildEmptyState()
              : _buildLikedRecipesGrid(),
      bottomNavigationBar: CustomBottomNavBar(currentIndex: _currentIndex),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Text(
        'No liked recipes yet.',
        style: TextStyle(fontSize: 16, color: Colors.grey),
      ),
    );
  }

  Widget _buildLikedRecipesGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(
                top: 60.0,
                bottom: 16.0), // Strict vertical padding before the title
            child: Center(
              child: Text(
                'Your Liked Recipes',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.72,
              ),
              itemCount: _likedRecipes.length,
              itemBuilder: (context, index) {
                return RecipeCard(recipe: _likedRecipes[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
