// File: recipe_list_page.dart

import 'package:flutter/material.dart';
import 'recipe_detail_page.dart'; // Ensure this points to the new detail page

// Import color constants
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class RecipeListPage extends StatelessWidget {
  final Locale locale;
  final String conditionTitleEn; // e.g., "Immune Support"
  final String conditionTitleTe;
  final List<Map<String, dynamic>> recipes; // List of recipes for this condition

  const RecipeListPage({
    super.key,
    required this.locale,
    required this.conditionTitleEn,
    required this.conditionTitleTe,
    required this.recipes,
  });

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _localized(conditionTitleEn, conditionTitleTe),
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: primaryPink, // Pink app bar
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [lightPinkBackground, primaryPink.withOpacity(0.5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: recipes.isEmpty
            ? Center(
          child: Text(
            _localized("No recipes available yet.", "రెసిపీలు ఇంకా అందుబాటులో లేవు."),
            style: TextStyle(fontSize: 18, color: darkText.withOpacity(0.8)),
          ),
        )
            : GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Two cards per row
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.8, // Slightly taller for title and footer
          ),
          itemCount: recipes.length,
          itemBuilder: (context, index) {
            final recipe = recipes[index];
            return _buildRecipeCard(context, recipe);
          },
        ),
      ),
    );
  }

  Widget _buildRecipeCard(BuildContext context, Map<String, dynamic> recipe) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RecipeDetailPage(
                locale: locale,
                recipe: recipe,
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section (Occupies most space)
            Expanded(
              child: Image.asset( // Using Image.asset for local files
                recipe['imagePath']!,
                fit: BoxFit.cover,
                width: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[200],
                    child: Center(
                      child: Icon(Icons.broken_image, color: Colors.grey[400], size: 50),
                    ),
                  );
                },
              ),
            ),

            // Text and Calorie/Bookmark Footer
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Recipe Title
                  Text(
                    _localized(recipe['titleEn']!, recipe['titleTe']!),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: darkText,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),

                  // Calorie and Bookmark Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Calories
                      Text(
                        '${recipe['calories']} ${_localized("Cal", "కేలరీలు")}',
                        style: TextStyle(
                          fontSize: 14,
                          color: gradientEnd,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      // Bookmark Icon
                      Icon(Icons.bookmark_border, color: primaryPink, size: 20),
                    ],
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