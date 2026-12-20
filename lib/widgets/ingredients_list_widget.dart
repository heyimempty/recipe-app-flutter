import 'package:flutter/material.dart';
import '../models/ingredient.dart';

class IngredientsList extends StatelessWidget {
  final Map<Ingredient, double> ingredients;
  const IngredientsList(this.ingredients, {super.key});

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF70B9BE);

    return ListView.builder(
      itemCount: ingredients.length,
      itemBuilder: (context, index) {
        final ingredient = ingredients.keys.elementAt(index);
        final quantity = ingredients.values.elementAt(index);
        return ListTile(
          leading: Icon(
            Icons.circle,
            color: backgroundColor,
          ),
          title: Text(ingredient.name),
          trailing: Text('${quantity.toStringAsFixed(0)} grams'),
        );
      },
    );
  }
}
