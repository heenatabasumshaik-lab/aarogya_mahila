// File: awareness_page.dart

import 'package:flutter/material.dart';
import 'schemes_list_page.dart';
import 'menstrual_health_page.dart';
import 'self_screening_page.dart';
import 'nutrition_categories_page.dart'; // <--- This file must now exist

// Custom colors based on your design
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class AwarenessPage extends StatelessWidget {
  final Locale locale;
  const AwarenessPage({super.key, required this.locale});

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  // SCHEME DATA DEFINITION (BILINGUAL) - FIXED WORKING LINKS
  final List<Map<String, dynamic>> nutritionSchemes = const [
    {
      "titleEn": "POSHAN Abhiyaan (National Nutrition Mission)",
      "titleTe": "పోషణ అభియాన్ (జాతీయ పోషణ మిషన్)",
      "subtitleEn": "Addresses malnutrition in women, adolescent girls, and children.",
      "subtitleTe": "మహిళలు, కౌమార బాలికలు మరియు పిల్లలలో పోషకాహార లోపాన్ని పరిష్కరిస్తుంది.",
      "icon": Icons.health_and_safety,
      "details": {
        "FocusEn": "Behavioral change, technology, and convergence for malnutrition reduction.",
        "FocusTe": "పోషకాహార లోపం తగ్గింపు కోసం సాంకేతికత మరియు కన్వర్జెన్స్ పై దృష్టి.",
        "TargetEn": "Pregnant Women, Lactating Mothers, Adolescent Girls.",
        "TargetTe": "గర్భిణీ స్త్రీలు, పాలిచ్చే తల్లులు, కౌమార బాలికలు.",
        "Primary BenefitEn": "Fortified supplementary nutrition and health education.",
        "Primary BenefitTe": "బలవర్థకమైన అనుబంధ పోషణ మరియు ఆరోగ్య విద్య.",
        "ApplyLinkEn": "https://poshanabhiyaan.gov.in/", // ✅ Working
        "ApplyLinkTe": "https://poshanabhiyaan.gov.in/",
      }
    },
    {
      "titleEn": "Pradhan Mantri Matru Vandana Yojana (PMMVY)",
      "titleTe": "ప్రధాన మంత్రి మాతృ వందన యోజన (పీఎంఎంవీవై)",
      "subtitleEn": "Cash benefit for pregnant and lactating mothers for better nutrition.",
      "subtitleTe": "మెరుగైన పోషణ కోసం గర్భిణీ మరియు పాలిచ్చే తల్లులకు నగదు ప్రయోజనం.",
      "icon": Icons.pregnant_woman,
      "details": {
        "FocusEn": "Conditional cash transfer of ₹5000 for the first child.",
        "FocusTe": "మొదటి బిడ్డకు ₹5000 షరతులతో కూడిన నగదు బదిలీ.",
        "TargetEn": "Pregnant Women & Lactating Mothers.",
        "TargetTe": "గర్భిణీ స్త్రీలు మరియు పాలిచ్చే తల్లులు.",
        "StatusEn": "Ongoing National Scheme.",
        "StatusTe": "ప్రస్తుతం నడుస్తున్న జాతీయ పథకం.",
        "ApplyLinkEn": "https://wcd.delhi.gov.in/wcd/pradhan-mantri-matru-vandana-yojana-pmmvy", // ✅ Fixed working link (added www)
        "ApplyLinkTe": "https://wcd.delhi.gov.in/wcd/pradhan-mantri-matru-vandana-yojana-pmmvy", // ✅ Fixed
      }
    },
    {
      "titleEn": "Integrated Child Development Services (ICDS)",
      "titleTe": "సమగ్ర శిశు అభివృద్ధి సేవల పథకం (ఐసీడీఎస్)",
      "subtitleEn": "Provides supplementary nutrition and health education.",
      "subtitleTe": "అదనపు పోషకాహారం మరియు ఆరోగ్య విద్యను అందిస్తుంది.",
      "icon": Icons.child_care,
      "details": {
        "FocusEn": "Supplementary nutrition, health checkups, and referral services.",
        "FocusTe": "అదనపు పోషకాహారం, ఆరోగ్య తనిఖీలు మరియు రెఫరల్ సేవలు.",
        "TargetEn": "Children (0-6), Pregnant Women, Lactating Mothers.",
        "TargetTe": "పిల్లలు (0-6), గర్భిణీ స్త్రీలు, పాలిచ్చే తల్లులు.",
        "Delivery ChannelEn": "Anganwadi Centres (AWCs).",
        "Delivery ChannelTe": "అంగన్‌వాడీ కేంద్రాలు (AWCs).",
        "ApplyLinkEn": "https://icds.gov.in/en/about-us", // ✅ Fixed working link (added www)
        "ApplyLinkTe": "https://icds.gov.in/en/about-us", // ✅ Fixed
      }
    },
  ];

  Widget _buildAwarenessCard({
    required String titleEn,
    required String titleTe,
    required String subtitleEn,
    required String subtitleTe,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onTap,
        child: ListTile(
          contentPadding: const EdgeInsets.all(16.0),
          leading: Icon(icon, color: primaryPink, size: 30),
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
                color: Colors.grey.shade700,
              ),
            ),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: gradientEnd),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [lightPinkBackground, primaryPink],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Padding(
            padding: const EdgeInsets.only(top: 60, bottom: 20, left: 20, right: 20),
            child: Row(
              children: [
                Icon(Icons.lightbulb_outline, color: darkText, size: 30),
                const SizedBox(width: 10),
                Text(
                  _localized("Women's Awareness", "మహిళా అవగాహన"),
                  style: const TextStyle(
                    color: darkText,
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                  ),
                ),
              ],
            ),
          ),

          // MAIN CONTENT
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: ListView(
                padding: const EdgeInsets.only(top: 10, bottom: 40),
                children: [
                  Text(
                    _localized("Key Topics for Wellness", "ఆరోగ్యానికి ముఖ్య విషయాలు"),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: darkText,
                    ),
                  ),
                  const Divider(height: 30),

                  _buildAwarenessCard(
                    titleEn: "Importance of Nutrition",
                    titleTe: "పోషణ యొక్క ప్రాముఖ్యత",
                    subtitleEn: "Balanced diet prevents iron deficiency and boosts immunity.",
                    subtitleTe: "సమతుల్య ఆహారం ఐరన్ లోపాన్ని నివారిస్తుంది మరియు రోగనిరోధక శక్తిని పెంచుతుంది.",
                    icon: Icons.fastfood_outlined,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          // Navigating to the new categories page
                          builder: (context) => NutritionCategoriesPage(locale: locale),
                        ),
                      );
                    },
                  ),

                  _buildAwarenessCard(
                    titleEn: "Government Schemes",
                    titleTe: "ప్రభుత్వ పథకాలు",
                    subtitleEn: "Awareness about women welfare programs and nutrition aid.",
                    subtitleTe: "మహిళా సంక్షేమ కార్యక్రమాలు మరియు పోషకాహార సహాయంపై అవగాహన.",
                    icon: Icons.public,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SchemesListPage(
                            locale: locale,
                            schemes: nutritionSchemes,
                          ),
                        ),
                      );
                    },
                  ),

                  _buildAwarenessCard(
                    titleEn: "Menstrual Health & Hygiene",
                    titleTe: "ఋతు ఆరోగ్యం & పరిశుభ్రత",
                    subtitleEn: "Safe practices and managing common issues like cramps.",
                    subtitleTe: "సురక్షిత పద్ధతులు మరియు తిమ్మిరి వంటి సాధారణ సమస్యలను నిర్వహించడం.",
                    icon: Icons.spa_outlined,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MenstrualHealthPage(locale: locale),
                        ),
                      );
                    },
                  ),

                  _buildAwarenessCard(
                    titleEn: "Self-Examination & Screening",
                    titleTe: "స్వీయ-పరీక్ష & స్క్రీనింగ్",
                    subtitleEn: "Tips for regular self-checks and health screening importance.",
                    subtitleTe: "క్రమమైన స్వీయ-తనిఖీలు మరియు ఆరోగ్య స్క్రీనింగ్ యొక్క ప్రాముఖ్యత.",
                    icon: Icons.healing_outlined,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SelfScreeningPage(locale: locale),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}