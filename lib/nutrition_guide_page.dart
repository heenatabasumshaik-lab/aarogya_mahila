// File: nutrition_guide_page.dart

import 'package:flutter/material.dart';
import 'nutrition_detail_page.dart';

// Import color constants
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class NutritionGuidePage extends StatelessWidget {
  final Locale locale;

  const NutritionGuidePage({super.key, required this.locale});

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  @override
  Widget build(BuildContext context) {
    // Sample nutrition guide data (you can replace with your actual data)
    final nutrients = [
      {
        'titleEn': 'Iron-Rich Foods',
        'titleTe': 'ఇనుముతో సమృద్ధిగా ఉండే ఆహారాలు',
        'imagePath': 'assets/images/iron_foods.jpg',
        'descriptionEn':
        'Iron helps in the production of hemoglobin and prevents anemia. Include leafy vegetables, jaggery, and lentils in your diet.',
        'descriptionTe':
        'ఇనుము హీమోగ్లోబిన్ ఉత్పత్తికి సహాయపడుతుంది మరియు రక్తహీనతను నివారిస్తుంది. ఆకుకూరలు, బెల్లం మరియు పప్పులు ఆహారంలో చేర్చాలి.',
        'benefits': [
          {'en': 'Prevents anemia', 'te': 'రక్తహీనతను నివారిస్తుంది'},
          {'en': 'Improves energy levels', 'te': 'శక్తి స్థాయిలను మెరుగుపరుస్తుంది'},
        ],
      },
      {
        'titleEn': 'Calcium-Rich Foods',
        'titleTe': 'క్యాల్షియంతో సమృద్ధిగా ఉండే ఆహారాలు',
        'imagePath': 'assets/images/calcium_foods.jpg',
        'descriptionEn':
        'Calcium strengthens bones and teeth. Consume milk, curd, and ragi regularly.',
        'descriptionTe':
        'క్యాల్షియం ఎముకలు మరియు పళ్లను బలపరుస్తుంది. పాలు, పెరుగు, రాగి వంటి ఆహారాలు తరచుగా తీసుకోవాలి.',
        'benefits': [
          {'en': 'Strengthens bones and teeth', 'te': 'ఎముకలు మరియు పళ్లను బలపరుస్తుంది'},
          {'en': 'Supports muscle function', 'te': 'కండరాల పనితీరుకు మద్దతు ఇస్తుంది'},
        ],
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _localized("Nutrition Guide", "పోషకాహార మార్గదర్శిని"),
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
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // two cards per row
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.8,
          ),
          itemCount: nutrients.length,
          itemBuilder: (context, index) {
            final nutrient = nutrients[index];
            return _buildNutrientCard(context, nutrient);
          },
        ),
      ),
    );
  }

  Widget _buildNutrientCard(BuildContext context, Map<String, dynamic> nutrient) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NutritionDetailPage(
                locale: locale,
                nutrient: nutrient,
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              child: Image.asset(
                nutrient['imagePath']!,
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
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                _localized(nutrient['titleEn']!, nutrient['titleTe']!),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
