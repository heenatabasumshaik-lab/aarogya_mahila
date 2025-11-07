import 'package:flutter/material.dart';
import 'package:aarogya_mahila/recipe_list_page.dart'; // Import existing RecipeListPage
import 'package:aarogya_mahila/recipe_data.dart'; // Import the new data file

// Custom colors based on your design
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class NutritionCategoriesPage extends StatelessWidget {
  final Locale locale;

  const NutritionCategoriesPage({super.key, required this.locale});

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  // Define the four categories with their associated recipe data
  static final List<Map<String, dynamic>> categories = [
    {
      'titleEn': 'Heart Disease Nutrition',
      'titleTe': 'గుండె జబ్బుల పోషకాహారం',
      'icon': Icons.favorite,
      'recipes': HeartDiseaseRecipes,
    },
    {
      'titleEn': 'Diabetes (Sugar) Diet',
      'titleTe': 'మధుమేహం (షుగర్) ఆహారం',
      'icon': Icons.bubble_chart,
      'recipes': DiabetesRecipes,
    },
    {
      'titleEn': 'Pregnancy & Postnatal Care',
      'titleTe': 'గర్భం & ప్రసవానంతర సంరక్షణ',
      'icon': Icons.pregnant_woman,
      'recipes': PregnancyRecipes,
    },
    {
      'titleEn': "General Women's Wellness",
      'titleTe': 'సాధారణ మహిళల ఆరోగ్యం',
      'icon': Icons.spa,
      'recipes': GeneralWellnessRecipes,
    },
  ];

  Widget _buildCategoryCard(BuildContext context, Map<String, dynamic> category) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: InkWell(
        onTap: () {
          // Navigate to the RecipeListPage with the specific recipe data
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RecipeListPage(
                locale: locale,
                conditionTitleEn: category['titleEn'],
                conditionTitleTe: category['titleTe'],
                recipes: category['recipes'] as List<Map<String, dynamic>>,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
          child: Row(
            children: [
              Icon(category['icon'] as IconData, color: gradientEnd, size: 30),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  _localized(category['titleEn'], category['titleTe']),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: primaryPink.withOpacity(0.7),
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _localized("Specific Nutrition & Recipes", "ప్రత్యేక పోషకాహారం & వంటకాలు"),
          style: const TextStyle(fontWeight: FontWeight.bold, color: darkText),
        ),
        backgroundColor: lightPinkBackground,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [lightPinkBackground, primaryPink.withOpacity(0.1)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _localized("Nutritional Guides by Health Focus", "ఆరోగ్య దృష్టి ద్వారా పోషకాహార మార్గదర్శకాలు"),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                _localized(
                  "Choose a category to find curated recipes and dietary advice.",
                  "క్యూరేటెడ్ వంటకాలు మరియు ఆహార సలహా కోసం ఒక వర్గాన్ని ఎంచుకోండి.",
                ),
                style: TextStyle(
                  fontSize: 14,
                  color: darkText.withOpacity(0.7),
                ),
              ),
              const Divider(height: 30, color: primaryPink),

              // Build a card for each category
              ...categories.map((category) => _buildCategoryCard(context, category)).toList(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}