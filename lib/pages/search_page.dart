import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../models/mock_recipes.dart';
import '../widgets/category_buttons_widget.dart';
import '../widgets/recipe_card_widget.dart';
import '../widgets/recipe_search_bar_widget.dart';
import '../widgets/custom_bottom_nav_bar_widget.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String _searchText = '';
  RecipeCategory _selectedCategory = RecipeCategory.breakfast;
  List<Recipe> _filteredRecipes = [];
  final int _currentIndex = 1;

  @override
  void initState() {
    super.initState();
    _filterRecipes();
  }

  void _filterRecipes() {
    setState(() {
      _filteredRecipes = mockRecipes.where((recipe) {
        final categoryMatch = recipe.category == _selectedCategory;
        final titleMatch =
            recipe.title.toLowerCase().contains(_searchText.toLowerCase());
        return categoryMatch && titleMatch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text('Search')),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width - 16,
              child: RecipeSearchBar(
                onSearchChanged: (text) {
                  _searchText = text;
                  _filterRecipes();
                },
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: CategoryButtons(
                initialCategory: _selectedCategory,
                onCategorySelected: (category) {
                  setState(() {
                    _selectedCategory = category;
                    _filterRecipes();
                  });
                },
              ),
            ),
            Expanded(
              child: _filteredRecipes.isEmpty
                  ? const Center(child: Text("No recipes found."))
                  : GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 4.0,
                        mainAxisSpacing: 2.0,
                        mainAxisExtent: 260,
                      ),
                      itemCount: _filteredRecipes.length,
                      itemBuilder: (context, index) {
                        final recipe = _filteredRecipes[index];
                        return RecipeCard(recipe: recipe);
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
      ),
    );
  }
}
