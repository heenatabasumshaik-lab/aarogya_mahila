// File: daily_meal_detail.dart (Dedicated detailed view for the 30-Day Plan)

import 'package:flutter/material.dart';
// FIX: Ensure the correct data file name is used
import 'meal_plan_data.dart';

// Custom colors (defined globally, but included here for clarity if needed)
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);

class DailyMealDetail extends StatelessWidget {
  final Locale locale;
  final DailyPlan dailyPlan;
  final int day;
  final String planTitle; // e.g., 'Heart Healthy Meal Plan'

  // FIX: Added 'const' to constructor for better performance and stability
  const DailyMealDetail({
    super.key,
    required this.locale,
    required this.dailyPlan,
    required this.day,
    required this.planTitle,
  });

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  // Reusable widget to display a single meal
  Widget _buildMealSection(String titleEn, String titleTe, Meal meal) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Meal Type Title (Breakfast, Lunch, Dinner)
            Text(
              _localized(titleEn, titleTe),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: gradientEnd,
              ),
            ),
            const Divider(color: primaryPink, height: 10),

            // Meal Name
            Text(
              _localized(meal.titleEn, meal.titleTe),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: darkText,
              ),
            ),
            const SizedBox(height: 15),

            // Ingredients
            _buildDetailTile('Ingredients', 'పదార్థాలు', _localized(meal.ingredientsEn, meal.ingredientsTe), Icons.list_alt),
            const SizedBox(height: 10),

            // Directions
            _buildDetailTile('Directions', 'తయారీ విధానం', _localized(meal.directionsEn, meal.directionsTe), Icons.directions),
            const SizedBox(height: 10),

            // Benefits
            _buildDetailTile('Benefits', 'ప్రయోజనాలు', _localized(meal.benefitsEn, meal.benefitsTe), Icons.favorite_border),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailTile(String titleEn, String titleTe, String content, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: primaryPink, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_localized(titleEn, titleTe)}:',
                style: const TextStyle(fontWeight: FontWeight.w600, color: darkText),
              ),
              const SizedBox(height: 2),
              Text(
                content,
                style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              planTitle,
              style: const TextStyle(fontSize: 16, color: darkText),
            ),
            Text(
              _localized("Day $day Meal Plan", "రోజు $day ఆహార ప్రణాళిక"),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: darkText),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: darkText),
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildMealSection('Breakfast', 'అల్పాహారం', dailyPlan.breakfast),
            _buildMealSection('Lunch', 'మధ్యాహ్న భోజనం', dailyPlan.lunch),
            _buildMealSection('Dinner', 'రాత్రి భోజనం', dailyPlan.dinner),
          ],
        ),
      ),
    );
  }
}