import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: RecipeListScreen(),
    );
  }
}

class RecipeListScreen extends StatefulWidget {
  @override
  _RecipeListScreenState createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  List<Recipe> recipes = [];
  bool isLoading = false;
  
  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  // BUG 1: Memory leak - not disposing of resources
  // BUG 2: No error handling for network requests
  // BUG 3: Potential null pointer exceptions
  Future<void> loadRecipes() async {
    setState(() {
      isLoading = true;
    });
    
    // BUG 4: Hardcoded API endpoint with no SSL verification
    final response = await http.get(Uri.parse('http://api.example.com/recipes'));
    
    // BUG 5: No status code validation
    final data = json.decode(response.body);
    
    // BUG 6: Unsafe casting without type checking
    List<Recipe> loadedRecipes = [];
    for (var item in data['recipes']) {
      loadedRecipes.add(Recipe.fromJson(item));
    }
    
    setState(() {
      recipes = loadedRecipes;
      isLoading = false;
    });
  }

  // BUG 7: Division by zero potential
  double calculateAverageRating() {
    double total = 0;
    for (Recipe recipe in recipes) {
      total += recipe.rating;
    }
    return total / recipes.length; // Division by zero if recipes is empty
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recipes'),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                // BUG 8: No bounds checking
                final recipe = recipes[index];
                return RecipeCard(recipe: recipe);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // BUG 9: No validation of user input
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddRecipeScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  final Recipe recipe;

  RecipeCard({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8.0),
      child: ListTile(
        // BUG 10: No null checking on image URL
        leading: Image.network(recipe.imageUrl),
        title: Text(recipe.name),
        subtitle: Text('Rating: ${recipe.rating}'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RecipeDetailScreen(recipe: recipe),
            ),
          );
        },
      ),
    );
  }
}

class Recipe {
  final String id;
  final String name;
  final String description;
  final double rating;
  final String imageUrl;
  final List<String> ingredients;

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.rating,
    required this.imageUrl,
    required this.ingredients,
  });

  // BUG 11: No null safety in JSON parsing
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      rating: json['rating'].toDouble(),
      imageUrl: json['image_url'],
      ingredients: List<String>.from(json['ingredients']),
    );
  }
}

class AddRecipeScreen extends StatefulWidget {
  @override
  _AddRecipeScreenState createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  // BUG 12: Controllers not disposed, causing memory leaks
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Recipe'),
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Recipe Name'),
                // BUG 13: No input validation
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // BUG 14: No form validation before submission
                  saveRecipe();
                },
                child: Text('Save Recipe'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // BUG 15: Async operation without proper error handling
  void saveRecipe() async {
    final recipe = {
      'name': _nameController.text,
      'description': _descriptionController.text,
    };
    
    // BUG 16: Insecure HTTP request with sensitive data
    final response = await http.post(
      Uri.parse('http://api.example.com/recipes'),
      body: json.encode(recipe),
      headers: {'Content-Type': 'application/json'},
    );
    
    // BUG 17: No response validation
    Navigator.pop(context);
  }
}

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;

  RecipeDetailScreen({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BUG 18: No error handling for image loading
            Image.network(
              recipe.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 16),
            Text(
              recipe.description,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'Ingredients:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            // BUG 19: No null checking on ingredients list
            ...recipe.ingredients.map((ingredient) => Text('• $ingredient')),
          ],
        ),
      ),
    );
  }
}