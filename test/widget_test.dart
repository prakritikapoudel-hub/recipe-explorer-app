import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/screens/meal_detail_screen.dart';
import 'package:recipe_explorer/main.dart';

void main() {
  testWidgets('Recipe Explorer app opens', (tester) async {
    await tester.pumpWidget(const RecipeExplorerApp());

    expect(find.text('Recipe Explorer 🍽️'), findsOneWidget);
  });

  testWidgets('Meal detail heading shows ingredient count', (tester) async {
    const meal = Meal(
      id: '1',
      name: 'Test Meal',
      imageUrl: '',
      ingredients: ['Salt', 'Pepper', 'Egg'],
    );

    await tester.pumpWidget(
      const MaterialApp(home: MealDetailScreen(meal: meal)),
    );

    expect(find.text('Ingredients (3)'), findsOneWidget);
  });
}
