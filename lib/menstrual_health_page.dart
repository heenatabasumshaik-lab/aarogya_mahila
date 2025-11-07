// File: menstrual_health_page.dart

import 'package:flutter/material.dart';

// Import color constants
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class MenstrualHealthPage extends StatelessWidget {
  final Locale locale;
  const MenstrualHealthPage({super.key, required this.locale});

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  // --- Content Data ---
  final List<Map<String, dynamic>> tips = const [
    {
      "titleEn": "Maintain Good Hygiene",
      "titleTe": "మంచి పరిశుభ్రత పాటించండి",
      "icon": Icons.clean_hands,
      "pointsEn": [
        "Change sanitary pads/cups every 4–6 hours, even on light flow days.",
        "Wash your hands before and after changing products.",
        "Use mild soap and water to clean the genital area during bathing. Avoid commercial intimate washes.",
      ],
      "pointsTe": [
        "తేలికపాటి రక్తస్రావం ఉన్న రోజుల్లో కూడా ప్రతి 4–6 గంటలకు శానిటరీ ప్యాడ్‌లు/కప్‌లు మార్చండి.",
        "ఉత్పత్తులను మార్చే ముందు మరియు తర్వాత మీ చేతులు కడుక్కోండి.",
        "స్నానం చేసేటప్పుడు జననేంద్రియ ప్రాంతాన్ని శుభ్రం చేయడానికి తేలికపాటి సబ్బు మరియు నీటిని ఉపయోగించండి. వాణిజ్య ఇంటీమేట్ వాష్‌లను నివారించండి.",
      ],
    },
    {
      "titleEn": "Pain Management Tips",
      "titleTe": "నొప్పి నిర్వహణ చిట్కాలు",
      "icon": Icons.medical_services_outlined,
      "pointsEn": [
        "Apply a warm compress or heating pad to your abdomen.",
        "Stay hydrated by drinking plenty of water.",
        "Engage in light exercise like walking or gentle stretching (Yoga).",
      ],
      "pointsTe": [
        "మీ పొత్తికడుపుపై ​​వేడి కాపడం లేదా హీటింగ్ ప్యాడ్‌ను ఉంచండి.",
        "తగినంత నీరు త్రాగటం ద్వారా హైడ్రేటెడ్‌గా ఉండండి.",
        "నడక లేదా సున్నితమైన సాగదీయడం (యోగా) వంటి తేలికపాటి వ్యాయామం చేయండి.",
      ],
    },
    {
      "titleEn": "Dietary Advice",
      "titleTe": "ఆహార సలహా",
      "icon": Icons.local_dining,
      "pointsEn": [
        "Increase intake of iron-rich foods (spinach, jaggery, lentils) to combat blood loss.",
        "Reduce caffeine and salty foods to lessen bloating.",
        "Consume plenty of fresh fruits and vegetables.",
      ],
      "pointsTe": [
        "రక్త నష్టాన్ని ఎదుర్కోవడానికి ఇనుము అధికంగా ఉండే ఆహారాన్ని (పాలకూర, బెల్లం, పప్పులు) పెంచండి.",
        "ఉబ్బరం తగ్గించడానికి కెఫీన్ మరియు ఉప్పుతో కూడిన ఆహారాన్ని తగ్గించండి.",
        "తాజా పండ్లు మరియు కూరగాయలను పుష్కలంగా తినండి.",
      ],
    },
  ];
  // --- End Content Data ---

  Widget _buildTipCard(Map<String, dynamic> tip) {
    // CRITICAL FIX: Directly select the correct list using the ternary operator
    final List<String> currentPoints = locale.languageCode == 'te'
        ? tip['pointsTe'] as List<String>
        : tip['pointsEn'] as List<String>;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(tip['icon'] as IconData, color: gradientEnd, size: 28),
              const SizedBox(width: 10),
              Text(
                _localized(tip['titleEn']!, tip['titleTe']!),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
            ],
          ),
          const Divider(height: 20),
          // FIX: Map over the correctly selected List<String>
          ...currentPoints
              .map((point) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0, left: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ', style: TextStyle(color: darkText)),
                Expanded(
                  child: Text(
                    point,
                    style: TextStyle(fontSize: 15, color: darkText.withOpacity(0.9)),
                  ),
                ),
              ],
            ),
          ))
              .toList(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _localized("Menstrual Health & Hygiene", "ఋతు ఆరోగ్యం & పరిశుభ్రత"),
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
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              _localized("Essential Tips for Comfort and Health", "ఆరోగ్యం మరియు సౌలభ్యం కోసం ముఖ్యమైన చిట్కాలు"),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: darkText,
              ),
            ),
            const Divider(height: 30, color: Colors.transparent),
            ...tips.map(_buildTipCard).toList(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}