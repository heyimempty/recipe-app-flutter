import 'package:flutter/material.dart';
import '../models/ingredient.dart';

class IngredientSelectionWidget extends StatefulWidget {
  final List<Ingredient> allIngredients;
  final Function(List<Ingredient>) onSelectionChanged;

  const IngredientSelectionWidget({
    super.key,
    required this.allIngredients,
    required this.onSelectionChanged,
  });

  @override
  State<IngredientSelectionWidget> createState() =>
      _IngredientSelectionWidgetState();
}

class _IngredientSelectionWidgetState extends State<IngredientSelectionWidget> {
  late List<bool> _isChecked;

  @override
  void initState() {
    super.initState();
    _isChecked = List.generate(widget.allIngredients.length, (index) => false);
    widget.onSelectionChanged([]);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Ingredients:',
            style: TextStyle(fontWeight: FontWeight.bold)),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.allIngredients.length,
          itemBuilder: (context, index) {
            final ingredient = widget.allIngredients[index];
            return CheckboxListTile(
              title: Text(ingredient.name),
              value: _isChecked[index],
              onChanged: (newValue) {
                if (newValue != null) {
                  setState(() {
                    _isChecked[index] = newValue;
                    List<Ingredient> selected = [];
                    for (int i = 0; i < widget.allIngredients.length; i++) {
                      if (_isChecked[i]) {
                        selected.add(widget.allIngredients[i]);
                      }
                    }
                    widget.onSelectionChanged(selected);
                  });
                }
              },
            );
          },
        ),
      ],
    );
  }
}
