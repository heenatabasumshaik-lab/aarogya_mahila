import 'package:flutter/material.dart';

// Custom colors based on your design
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class NutritionPage extends StatelessWidget {
  final Locale locale;
  const NutritionPage({super.key, required this.locale});

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  Widget _buildNutritionCard({required String titleEn, required String titleTe, required String subtitleEn, required String subtitleTe, required IconData icon}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 3,
      child: ListTile(
        contentPadding: const EdgeInsets.all(16.0),
        leading: Icon(icon, color: gradientEnd, size: 36),
        title: Text(
          _localized(titleEn, titleTe),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: darkText,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            _localized(subtitleEn, subtitleTe),
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Note: The Scaffold and AppBar are handled by HomePage for BottomNavigationBar consistency.
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _localized("Nutritious Foods for Women", "మహిళల కోసం పోషకాహార ఆహారాలు"),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: darkText,
              ),
            ),
            const Divider(height: 30),

            _buildNutritionCard(
              titleEn: "Green Leafy Vegetables",
              titleTe: "ఆకుకూరలు",
              subtitleEn: "Rich in Iron, Folate, and Vitamin K. Essential for blood health and pregnancy.",
              subtitleTe: "ఇనుము, ఫోలేట్ మరియు విటమిన్ K లో సమృద్ధిగా ఉంటాయి. రక్త ఆరోగ్యం మరియు గర్భధారణకు చాలా అవసరం.",
              icon: Icons.grass,
            ),
            _buildNutritionCard(
              titleEn: "Dairy (Milk, Yogurt)",
              titleTe: "పాల ఉత్పత్తులు (పాలు, పెరుగు)",
              subtitleEn: "Excellent source of Calcium and Vitamin D for strong bones and preventing osteoporosis.",
              subtitleTe: "బలమైన ఎముకలు మరియు ఆస్టియోపొరోసిస్ నివారణకు కాల్షియం మరియు విటమిన్ డి యొక్క అద్భుతమైన వనరు.",
              icon: Icons.local_drink,
            ),
            _buildNutritionCard(
              titleEn: "Pulses and Beans",
              titleTe: "పప్పులు మరియు బీన్స్",
              subtitleEn: "High in fiber and protein, aiding digestion and stabilizing blood sugar levels.",
              subtitleTe: "పీచు మరియు ప్రోటీన్ అధికంగా ఉండి, జీర్ణక్రియకు మరియు రక్తంలో చక్కెర స్థాయిలను స్థిరీకరించడానికి సహాయపడుతుంది.",
              icon: Icons.nature_people,
            ),
            _buildNutritionCard(
              titleEn: "Eggs and Lean Meat",
              titleTe: "గుడ్లు మరియు లీన్ మాంసం",
              subtitleEn: "Source of high-quality protein and Vitamin B12, crucial for energy and nerve function.",
              subtitleTe: "శక్తి మరియు నరాల పనితీరుకు కీలకమైన అధిక-నాణ్యత ప్రోటీన్ మరియు విటమిన్ B12 వనరు.",
              icon: Icons.egg,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}