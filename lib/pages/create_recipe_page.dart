import 'package:flutter/material.dart';
import '../models/ingredient.dart';
import '../models/mock_ingredients.dart';

class CreateRecipePage extends StatefulWidget {
  const CreateRecipePage({super.key});

  @override
  CreateRecipePageState createState() => CreateRecipePageState();
}

class CreateRecipePageState extends State<CreateRecipePage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _prepTimeController = TextEditingController();
  final List<String> _instructions = [];
  final List<AddedIngredient> _addedIngredients = [];
  String _searchTerm = "";

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _prepTimeController.dispose();
    super.dispose();
  }

  void _addIngredient(Ingredient ingredient) {
    setState(() {
      if (!_addedIngredients
          .any((added) => added.ingredient.name == ingredient.name)) {
        _addedIngredients.add(AddedIngredient(ingredient: ingredient));
        _searchTerm = "";
      }
    });
  }

  void _removeIngredient(int index) {
    setState(() {
      _addedIngredients.removeAt(index);
    });
  }

  void _filterIngredients(String searchTerm) {
    setState(() {
      _searchTerm = searchTerm;
    });
  }

  void _addInstruction() {
    setState(() {
      _instructions.add("");
    });
  }

  void _removeInstruction(int index) {
    setState(() {
      _instructions.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Recipe'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/home',
              (route) => false,
            );
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 200,
                color: Colors.grey[200],
                child: const Center(child: Text('Upload Recipe Image')),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Recipe Title'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _descriptionController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              TextFormField(
                controller: _prepTimeController,
                keyboardType: TextInputType.number,
                decoration:
                    const InputDecoration(labelText: 'Prep Time (minutes)'),
              ),
              const SizedBox(height: 16),
              const Text('Ingredients',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Search Ingredients to add',
                ),
                onChanged: _filterIngredients,
              ),
              _searchTerm.isNotEmpty
                  ? Column(
                      children: allMockIngredients
                          .where((ingredient) =>
                              !_addedIngredients.any((added) =>
                                  added.ingredient.name == ingredient.name) &&
                              ingredient.name
                                  .toLowerCase()
                                  .contains(_searchTerm.toLowerCase()))
                          .map((ingredient) {
                        return InkWell(
                          onTap: () => _addIngredient(ingredient),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Text(ingredient.name),
                          ),
                        );
                      }).toList(),
                    )
                  : const SizedBox.shrink(),
              const SizedBox(height: 16),
              if (_addedIngredients.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Added Ingredients',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Column(
                      children: _addedIngredients.map((addedIngredient) {
                        final index =
                            _addedIngredients.indexOf(addedIngredient);
                        return Row(
                          children: [
                            Expanded(
                                child: Text(addedIngredient.ingredient.name)),
                            SizedBox(
                              width: 80,
                              child: TextFormField(
                                keyboardType: TextInputType.number,
                                decoration:
                                    const InputDecoration(labelText: 'Grams'),
                                onChanged: (value) {
                                  addedIngredient.quantity =
                                      double.tryParse(value) ?? 0;
                                },
                              ),
                            ),
                            IconButton(
                              onPressed: () => _removeIngredient(index),
                              icon: const Icon(Icons.remove_circle),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ],
                ),
              const SizedBox(height: 16),
              const Text('Instructions',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Column(
                children: _instructions.asMap().entries.map((entry) {
                  final index = entry.key;
                  return Row(
                    children: [
                      Text('Step ${index + 1}: '),
                      Expanded(
                        child: TextFormField(
                          initialValue: entry.value,
                          maxLines: null,
                          onChanged: (value) {
                            _instructions[index] = value;
                          },
                        ),
                      ),
                      IconButton(
                        onPressed: () => _removeInstruction(index),
                        icon: const Icon(Icons.remove_circle),
                      ),
                    ],
                  );
                }).toList(),
              ),
              TextButton(
                onPressed: _addInstruction,
                child: const Text('Add Instruction'),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(150, 50),
                ),
                child: const Text('Save Recipe'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class AddedIngredient {
  Ingredient ingredient;
  double quantity;

  AddedIngredient({required this.ingredient, this.quantity = 0});
}
