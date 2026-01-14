import 'package:flutter/material.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;

const String geminiApiKey = "AIzaSyAP8dYoG0MBTSzC33royuojqwG9onXAhes";

Future<String> generateRecipeFromGemini(String prompt) async {
  final url = Uri.parse(
    "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=$geminiApiKey",
  );

  final response = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "contents": [
        {
          "parts": [
            {"text": prompt}
          ]
        }
      ]
    }),
  );

  final data = jsonDecode(response.body);
  return data["candidates"][0]["content"]["parts"][0]["text"];
}

void main() {
  runApp(const RecipeBookApp());
}

/* ================= APP ROOT ================= */

class RecipeBookApp extends StatelessWidget {
  const RecipeBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CoverScreen(),
    );
  }
}

/* ================= DATA MODEL ================= */

class Recipe {
  final String title;
  final String category;
  final List<String> ingredients;
  final String steps;

  Recipe({
    required this.title,
    required this.category,
    required this.ingredients,
    required this.steps,
  });
}

/* ================= ALL RECIPES ================= */

List<Recipe> allRecipes = [
  // -------- MAIN --------
  Recipe(
    title: "Chicken Biryani",
    category: "Main",
    ingredients: ["Rice", "Chicken", "Spices", "Onion", "Tomato"],
    steps: "1. Wash and soak rice for 30 minutes.\n"
        "2. Marinate chicken with spices.\n"
        "3. Cook rice till 70% done.\n"
        "4. Cook chicken separately.\n"
        "5. Layer rice and chicken.\n"
        "6. Dum for 15 minutes.",
  ),
  Recipe(
    title: "Chicken Roast",
    category: "Main",
    ingredients: ["Chicken", "Spices"],
    steps: "1. Marinate chicken.\n"
        "2. Roast until golden.\n"
        "3. Serve hot.",
  ),
  Recipe(
    title: "Lasagne",
    category: "Main",
    ingredients: ["Pasta Sheets", "Milk", "Flour"],
    steps: "1. Prepare white sauce.\n"
        "2. Layer pasta and sauce.\n"
        "3. Bake for 40 minutes.",
  ),
  Recipe(
    title: "Fried Rice",
    category: "Main",
    ingredients: ["Rice", "Egg", "Chicken"],
    steps: "1. Cook rice and cool.\n"
        "2. Scramble egg.\n"
        "3. Stir fry together.",
  ),
  Recipe(
    title: "Ghee Rice",
    category: "Main",
    ingredients: ["Rice", "Ghee", "Cardamom"],
    steps: "1. Cook rice.\n"
        "2. Mix with ghee.",
  ),
  Recipe(
    title: "Chicken Curry",
    category: "Main",
    ingredients: ["Chicken", "Spices", "Butter"],
    steps: "1. Cook chicken with spices.\n"
        "2. Simmer till done.",
  ),

  // -------- DESSERT --------
  Recipe(
    title: "Brownie",
    category: "Dessert",
    ingredients: [
      "Flour",
      "Butter",
      "Sugar",
      "Cocoa",
      "Egg",
      "Vanilla essence"
    ],
    steps: "1. Mix ingredients.\n"
        "2. Bake 30 minutes.",
  ),
  Recipe(
    title: "Double Chocolate Chip Cookie",
    category: "Dessert",
    ingredients: ["Flour", "Butter", "Chocolate Chips", "Sugar"],
    steps: "1. Prepare dough.\n"
        "2. Bake till golden.",
  ),
  Recipe(
    title: "Apple Pie",
    category: "Dessert",
    ingredients: ["Apple", "Sugar", "Flour"],
    steps: "1. Prepare filling.\n"
        "2. Bake pie.",
  ),
  Recipe(
    title: "Ice Cream",
    category: "Dessert",
    ingredients: ["Milk", "Sugar"],
    steps: "1. Freeze milk and sugar.\n"
        "2. Serve chilled.",
  ),

  // -------- JUICE --------
  Recipe(
    title: "Mint Juice",
    category: "Juice",
    ingredients: ["Mint", "Sugar"],
    steps: "1. Blend mint.\n"
        "2. Add sugar.",
  ),
  Recipe(
    title: "Mango Juice",
    category: "Juice",
    ingredients: ["Mango", "Sugar"],
    steps: "1. Blend mango.\n"
        "2. Serve cold.",
  ),

  // -------- APPETIZER --------
  Recipe(
    title: "Mozzarella Balls",
    category: "Appetizer",
    ingredients: ["Cheese", "Flour"],
    steps: "1. Shape balls.\n"
        "2. Deep fry.",
  ),
  Recipe(
    title: "Chicken Wings",
    category: "Appetizer",
    ingredients: ["Chicken", "Spices"],
    steps: "1. Marinate wings.\n"
        "2. Fry or bake.",
  ),
  Recipe(
    title: "French Fries",
    category: "Appetizer",
    ingredients: ["Potato"],
    steps: "1. Cut potatoes.\n"
        "2. Deep fry.",
  ),
];

/* ================= COMMON UI ================= */

Widget baseBg(Widget child) => Stack(
      children: [
        Positioned.fill(
          child: Image.asset('assets/base.jpg', fit: BoxFit.cover),
        ),
        child,
      ],
    );

Widget topBar(BuildContext context) => Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const CoverScreen()),
              (_) => false,
            );
          },
        ),
      ],
    );

/* ================= COVER ================= */

class CoverScreen extends StatelessWidget {
  const CoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/cover.jpg', fit: BoxFit.cover),
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: ElevatedButton(
              child: const Text("Open"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CategoryScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= CATEGORY ================= */

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: baseBg(
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
          child: Column(
            children: [
              topBar(context),
              categoryTile(context, "Main"),
              categoryTile(context, "Dessert"),
              categoryTile(context, "Juice"),
              categoryTile(context, "Appetizer"),
              const Spacer(),
              ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text("Add Recipe"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddRecipeScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget categoryTile(BuildContext context, String cat) => Card(
        child: ListTile(
          title: Text(cat),
          trailing: const Icon(Icons.arrow_forward),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChoiceScreen(cat)),
            );
          },
        ),
      );
}

/* ================= SHOW / FILTER ================= */

class ChoiceScreen extends StatelessWidget {
  final String category;
  const ChoiceScreen(this.category, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: baseBg(
        Column(
          children: [
            const SizedBox(height: 40),
            topBar(context),
            ElevatedButton(
              child: const Text("Show All Recipes"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RecipeListScreen(category),
                  ),
                );
              },
            ),
            ElevatedButton(
              child: const Text("Filter by Ingredients"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => IngredientScreen(category),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= FILTER ================= */

class IngredientScreen extends StatefulWidget {
  final String category;
  const IngredientScreen(this.category, {super.key});

  @override
  State<IngredientScreen> createState() => _IngredientScreenState();
}

class _IngredientScreenState extends State<IngredientScreen> {
  final Map<String, bool> ing = {
    "Rice": false,
    "Chicken": false,
    "Egg": false,
    "Potato": false,
    "Spices": false,
    "Tomatoes": false,
    "Cardamom": false,
    "Pasta sheets": false,
    "Milk": false,
    "Flour": false,
    "Butter": false,
    "Onion": false,
    "Cocoa": false,
    "Apple": false,
    "Chocolate chips": false,
    "Vanilla essence": false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: baseBg(
        Column(
          children: [
            const SizedBox(height: 40),
            topBar(context),
            Expanded(
              child: ListView(
                children: ing.keys.map((k) {
                  return CheckboxListTile(
                    title: Text(k),
                    value: ing[k],
                    onChanged: (v) {
                      setState(() => ing[k] = v!);
                    },
                  );
                }).toList(),
              ),
            ),
            ElevatedButton(
              child: const Text("Show Recipes"),
              onPressed: () {
                final selected = ing.entries
                    .where((e) => e.value)
                    .map((e) => e.key)
                    .toList();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RecipeListScreen(
                      widget.category,
                      selected: selected,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= RECIPE LIST ================= */

class RecipeListScreen extends StatelessWidget {
  final String category;
  final List<String>? selected;

  const RecipeListScreen(
    this.category, {
    this.selected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final recipes = allRecipes.where((r) {
      if (r.category != category) return false;
      if (selected == null || selected!.isEmpty) return true;
      return r.ingredients.every(selected!.contains);
    }).toList();

    return Scaffold(
      body: baseBg(
        Column(
          children: [
            const SizedBox(height: 40),
            topBar(context),
            Expanded(
              child: ListView(
                children: recipes
                    .map(
                      (r) => Card(
                        child: ListTile(
                          title: Text(r.title),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => RecipeDetailScreen(r),
                              ),
                            );
                          },
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= ADD RECIPE ================= */

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final title = TextEditingController();
  final category = TextEditingController();
  final ingredients = TextEditingController();
  final steps = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: baseBg(
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
          child: Column(
            children: [
              topBar(context),
              TextField(
                  controller: title,
                  decoration: const InputDecoration(labelText: "Title")),
              TextField(
                  controller: category,
                  decoration: const InputDecoration(labelText: "Category")),
              TextField(
                  controller: ingredients,
                  decoration: const InputDecoration(
                      labelText: "Ingredients (comma separated)")),
              TextField(
                  controller: steps,
                  decoration: const InputDecoration(labelText: "Steps"),
                  maxLines: 4),
              ElevatedButton(
                child: const Text("Save"),
                onPressed: () {
                  allRecipes.add(
                    Recipe(
                      title: title.text,
                      category: category.text,
                      ingredients: ingredients.text
                          .split(',')
                          .map((e) => e.trim())
                          .toList(),
                      steps: steps.text,
                    ),
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= DETAIL ================= */

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailScreen(this.recipe, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: baseBg(
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
          child: ListView(
            children: [
              topBar(context),
              Text(recipe.title,
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const Text("Ingredients",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              ...recipe.ingredients.map((i) => Text("• $i")),
              const SizedBox(height: 20),
              const Text("Steps",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              Text(recipe.steps),
            ],
          ),
        ),
      ),
    );
  }
}
