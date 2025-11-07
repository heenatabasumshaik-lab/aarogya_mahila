// File: recipe_diary_page.dart

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'recipe_data.dart'; // To use the Ingredient structure and constants
import 'recipe_detail_page.dart'; // To navigate back to the detailed view for full recipe

// Custom colors (Defined in your main constants)
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class RecipeDiaryPage extends StatefulWidget {
  final Locale locale;

  const RecipeDiaryPage({super.key, required this.locale});

  @override
  State<RecipeDiaryPage> createState() => _RecipeDiaryPageState();
}

class _RecipeDiaryPageState extends State<RecipeDiaryPage> {
  // Store the list of saved recipe data (full map)
  List<Map<String, dynamic>> _diaryRecipes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDiary();
  }

  String _localized(String en, String te) {
    return widget.locale.languageCode == 'te' ? te : en;
  }

  // Load recipes by matching saved English titles (used as unique IDs) to the master data
  Future<void> _loadDiary() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? recipeTitleEnList = prefs.getStringList('recipeDiary');

    // Master list of all recipes across all four categories in recipe_data.dart
    final List<Map<String, dynamic>> allRecipes = [
      ...HeartDiseaseRecipes,
      ...DiabetesRecipes,
      ...PregnancyRecipes,
      ...GeneralWellnessRecipes,
    ];

    if (recipeTitleEnList != null && mounted) {
      final List<Map<String, dynamic>> foundRecipes = [];

      // Filter the master list to only include recipes whose English title matches a saved title
      for (final titleEn in recipeTitleEnList) {
        final foundRecipeIndex = allRecipes.indexWhere((recipe) => recipe['titleEn'] == titleEn);

        if (foundRecipeIndex != -1) {
          foundRecipes.add(allRecipes[foundRecipeIndex]);
        }
      }

      setState(() {
        _diaryRecipes = foundRecipes;
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // NEW: Function to remove a recipe from the diary
  Future<void> _removeRecipeFromDiary(String recipeTitleEn) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> currentDiary = prefs.getStringList('recipeDiary') ?? [];

    if (currentDiary.contains(recipeTitleEn)) {
      currentDiary.remove(recipeTitleEn);
      await prefs.setStringList('recipeDiary', currentDiary);

      // Show confirmation message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_localized("Recipe Removed from Diary", "వంటకం డైరీ నుండి తొలగించబడింది")),
            backgroundColor: darkText,
          ),
        );
      }

      // Refresh the list immediately to update the UI
      _loadDiary();
    }
  }

  void _navigateToRecipe(Map<String, dynamic> recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // Use the existing RecipeDetailPage
        builder: (context) => RecipeDetailPage(
          locale: widget.locale,
          recipe: recipe,
        ),
      ),
    ).then((_) {
      // Reload the diary if we return (in case the user removed the recipe from the detail page)
      _loadDiary();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _localized("Recipe Diary", "వంటకాల డైరీ"),
          style: const TextStyle(color: darkText, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: darkText),
        elevation: 1,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [lightPinkBackground, primaryPink.withOpacity(0.1)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(darkText)))
            : _diaryRecipes.isEmpty
            ? Center(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Text(
              _localized(
                "No recipes saved yet. Add recipes from the Nutrition guide to your diary!",
                "ఇంకా వంటకాలు సేవ్ చేయబడలేదు. పోషకాహార మార్గదర్శిని నుండి డైరీకి వంటకాలు జోడించండి!",
              ),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ),
        )
            : ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: _diaryRecipes.length,
          itemBuilder: (context, index) {
            final recipe = _diaryRecipes[index];
            return Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: const Icon(Icons.favorite, color: gradientEnd),
                title: Text(_localized(recipe['titleEn'], recipe['titleTe'])),
                subtitle: Text(_localized(recipe['descriptionEn'], recipe['descriptionTe']), maxLines: 1, overflow: TextOverflow.ellipsis),
                // Tapping the main tile area navigates to the detail page
                onTap: () => _navigateToRecipe(recipe),
                // NEW: Add a remove button
                trailing: IconButton(
                  icon: const Icon(Icons.remove_circle_outline, color: darkText),
                  onPressed: () {
                    // Call the new remove function with the recipe's unique English title
                    _removeRecipeFromDiary(recipe['titleEn']);
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}