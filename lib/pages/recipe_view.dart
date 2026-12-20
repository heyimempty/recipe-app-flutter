import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/recipe.dart';
import '../utils/nutrition_calculator.dart';
import '../widgets/nutrition_info_widget.dart';
import '../widgets/ingredients_list_widget.dart';
import '../widgets/instructions_list_widget.dart';

class RecipeViewPage extends StatefulWidget {
  final Recipe recipe;

  const RecipeViewPage({super.key, required this.recipe});

  @override
  State<RecipeViewPage> createState() => _RecipeViewPageState();
}

class _RecipeViewPageState extends State<RecipeViewPage> {
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _loadLikedStatus();
  }

  Future<void> _loadLikedStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final likedIds = prefs.getStringList('liked_recipe_ids') ?? <String>[];
    setState(() {
      _isLiked = likedIds.contains(widget.recipe.id);
    });
  }

  Future<void> _toggleLike() async {
    final prefs = await SharedPreferences.getInstance();
    Set<String> likedIds =
        (prefs.getStringList('liked_recipe_ids') ?? <String>[]).toSet();

    bool newLikeStatus = !_isLiked;
    if (newLikeStatus) {
      likedIds.add(widget.recipe.id);
    } else {
      likedIds.remove(widget.recipe.id);
    }

    if (_isLiked != newLikeStatus) {
      setState(() {
        _isLiked = newLikeStatus;
      });
      await prefs.setStringList('liked_recipe_ids', likedIds.toList());
    }
  }

  @override
  Widget build(BuildContext context) {
    double totalCarbs = calculateTotalCarbs(widget.recipe);
    double totalProtein = calculateTotalProtein(widget.recipe);
    double totalKcal = calculateTotalKcal(widget.recipe);
    double totalFat = calculateTotalFat(widget.recipe);

    String formattedTime = widget.recipe.minutesToMake.toString();
    String photographyUrl = widget.recipe.photography;
    String title = widget.recipe.title.isNotEmpty
        ? widget.recipe.title
        : 'No Title Available';

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: IconButton(
            icon: const Icon(Icons.arrow_back),
            iconSize: 35.0,
            onPressed: () => Navigator.pop(context),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 24.0),
            child: IconButton(
              icon: SvgPicture.asset(
                _isLiked ? 'assets/icons/heart.svg' : 'assets/icons/heart.svg',
                height: 30.0,
                width: 30.0,
                colorFilter: _isLiked
                    ? ColorFilter.mode(Colors.red, BlendMode.srcIn)
                    : ColorFilter.mode(Colors.grey, BlendMode.srcIn),
              ),
              iconSize: 35.0,
              onPressed: _toggleLike,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                photographyUrl,
                fit: BoxFit.cover,
                height: 200,
                width: double.infinity,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              (loadingProgress.expectedTotalBytes ?? 1)
                          : null,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Icon(Icons.error)),
              ),
            ),
            const SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text(
                      title,
                      style:
                          Theme.of(context).textTheme.headlineMedium!.copyWith(
                                overflow: TextOverflow.ellipsis,
                              ),
                      maxLines: 1,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time,
                          size: 16, color: Color(0xFF757575)),
                      const SizedBox(width: 4),
                      Text('$formattedTime min',
                          style: const TextStyle(color: Color(0xFF757575))),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: Text(
                widget.recipe.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                NutritionInfo(context, totalCarbs.toStringAsFixed(0), 'Carbs',
                    'assets/icons/carbs.svg'),
                NutritionInfo(context, totalProtein.toStringAsFixed(0),
                    'Protein', 'assets/icons/protein.svg'),
                NutritionInfo(context, totalFat.toStringAsFixed(0), 'Fats',
                    'assets/icons/fats.svg'),
                NutritionInfo(context, totalKcal.toStringAsFixed(0), 'Kcal',
                    'assets/icons/kcal.svg'),
              ],
            ),
            const SizedBox(height: 24),
            DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  const TabBar(
                    tabs: [
                      Tab(text: 'Ingredients'),
                      Tab(text: 'Instructions'),
                    ],
                    indicatorColor: Colors.black,
                    labelColor: Colors.black,
                  ),
                  SizedBox(
                    height: 300,
                    child: TabBarView(
                      children: [
                        IngredientsList(widget.recipe.ingredients),
                        InstructionsList(widget.recipe.steps),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
