// File: recipe_detail_page.dart

import 'package:flutter/material.dart';
import 'package:aarogya_mahila/recipe_data.dart'; // Import for Ingredient type
import 'package:shared_preferences/shared_preferences.dart'; // NEW: Add SharedPreferences for diary

// Import color constants used across the app
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class RecipeDetailPage extends StatelessWidget {
  final Locale locale;
  final Map<String, dynamic> recipe;

  const RecipeDetailPage({
    super.key,
    required this.locale,
    required this.recipe,
  });

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  // NEW: Function to save the recipe by its unique English title
  Future<void> _saveRecipeToDiary(BuildContext context, String recipeTitleEn) async {
    final prefs = await SharedPreferences.getInstance();

    // Get the current list of saved recipe titles (used as unique ID)
    final List<String> currentDiary = prefs.getStringList('recipeDiary') ?? [];

    // Prevent duplicates before saving
    if (!currentDiary.contains(recipeTitleEn)) {
      currentDiary.add(recipeTitleEn);
      await prefs.setStringList('recipeDiary', currentDiary);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_localized("Recipe Added to Diary", "వంటకం డైరీకి జోడించబడింది")),
            backgroundColor: gradientEnd,
          ),
        );
      }
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_localized("Recipe is already in the Diary.", "వంటకం ఇప్పటికే డైరీలో ఉంది.")),
            backgroundColor: primaryPink,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Cast the list of ingredients
    final ingredients = recipe['ingredients'] as List<Ingredient>;

    return Scaffold(
      // App Bar styled to be simple and use the main pink color
      appBar: AppBar(
        title: Text(
          _localized(recipe['titleEn'], recipe['titleTe']),
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: gradientEnd, // Darker pink for contrast
        iconTheme: const IconThemeData(color: Colors.white),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.bookmark_border, color: Colors.white),
          ),
        ],
      ),
      body: Container(
        // Background gradient to match the overall theme
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [lightPinkBackground, primaryPink.withOpacity(0.5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Recipe Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        recipe['imagePath']!,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 200,
                            color: Colors.grey[200],
                            child: Center(
                              child: Icon(Icons.broken_image, color: Colors.grey[400], size: 50),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Description and Calories
                    Text(
                      '${recipe['calories']} ${_localized("Cal", "కేలరీలు")}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: gradientEnd,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _localized(recipe['descriptionEn'], recipe['descriptionTe']),
                      style: TextStyle(fontSize: 14, color: darkText.withOpacity(0.8), height: 1.4),
                    ),
                    const SizedBox(height: 24),

                    // --- Ingredients Section ---
                    Text(
                      _localized("Ingredients", "కావలసినవి"),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: darkText,
                      ),
                    ),
                    const Divider(color: primaryPink, thickness: 1.5, height: 16),
                    ...ingredients.map((ing) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Text(
                        _localized(ing.en, ing.te),
                        style: TextStyle(fontSize: 16, color: darkText.withOpacity(0.9)),
                      ),
                    )).toList(),
                    const SizedBox(height: 24),

                    // --- Directions Section ---
                    Text(
                      _localized("Directions", "తయారుచేయు విధానం"),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: darkText,
                      ),
                    ),
                    const Divider(color: primaryPink, thickness: 1.5, height: 16),
                    ...List.generate(
                      recipe['directionsEn'].split('. ').length, // Split based on period
                          (index) {
                        final stepEn = recipe['directionsEn'].split('. ')[index].trim();
                        final stepTe = recipe['directionsTe'].split('. ')[index].trim();

                        // Only proceed if the step is not empty (handles trailing empty string from split)
                        if (stepEn.isEmpty) return const SizedBox.shrink();

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Step number
                              Container(
                                width: 24,
                                height: 24,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: gradientEnd,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '${index + 1}',
                                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _localized(stepEn, stepTe),
                                  style: TextStyle(fontSize: 16, color: darkText.withOpacity(0.9), height: 1.5),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 80), // Extra padding for bottom button
                  ],
                ),
              ),
            ),
            // Floating Button at the bottom (ADD TO DIARY)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  // CALL THE NEW SAVE FUNCTION
                  _saveRecipeToDiary(context, recipe['titleEn']);
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: gradientEnd,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  _localized("ADD TO DIARY", "డైరీకి జోడించండి"),
                  style: const TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}