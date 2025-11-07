// File: nutrition_detail_page.dart

import 'package:flutter/material.dart';

// Import color constants used across the app
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class NutritionDetailPage extends StatelessWidget {
  final Locale locale;
  final Map<String, dynamic> nutrient;

  const NutritionDetailPage({
    super.key,
    required this.locale,
    required this.nutrient,
  });

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _localized(nutrient['titleEn'], nutrient['titleTe']),
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: primaryPink,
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Nutrient Image
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  nutrient['imagePath']!,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 220,
                      color: Colors.grey[200],
                      child: Center(
                        child: Icon(Icons.broken_image, color: Colors.grey[400], size: 50),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Description
              Text(
                _localized("Description", "వివరణ"),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _localized(nutrient['descriptionEn']!, nutrient['descriptionTe']!),
                style: TextStyle(fontSize: 16, color: darkText.withOpacity(0.8), height: 1.4),
              ),
              const SizedBox(height: 20),

              // Benefits
              Text(
                _localized("Health Benefits", "ఆరోగ్య ప్రయోజనాలు"),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 8),
              ...List.generate(
                (nutrient['benefits'] as List).length,
                    (index) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("• ", style: TextStyle(fontSize: 18, color: gradientEnd)),
                      Expanded(
                        child: Text(
                          _localized(
                            nutrient['benefits'][index]['en'],
                            nutrient['benefits'][index]['te'],
                          ),
                          style: TextStyle(fontSize: 16, color: darkText.withOpacity(0.8)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
