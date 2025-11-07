// File: general_tips_page.dart

import 'package:flutter/material.dart';

// Import color constants
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class GeneralTipsPage extends StatelessWidget {
  final Locale locale;
  const GeneralTipsPage({super.key, required this.locale});

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  // --- Content Data: 20 General Health Tips (Combined) ---
  final List<Map<String, dynamic>> generalTips = const [
    // Health & Wellness (1-8)
    {
      "titleEn": "Stay Hydrated",
      "titleTe": "తగినంత నీరు త్రాగండి",
      "detailsEn": "Drink 8-10 glasses of water daily. Hydration improves energy, skin health, and digestion.",
      "detailsTe": "రోజుకు 8-10 గ్లాసుల నీరు త్రాగాలి. నీరు శక్తి, చర్మ ఆరోగ్యం మరియు జీర్ణక్రియను మెరుగుపరుస్తుంది.",
      "icon": Icons.opacity,
    },
    {
      "titleEn": "Prioritize Sleep",
      "titleTe": "నిద్రకు ప్రాధాన్యత ఇవ్వండి",
      "detailsEn": "Aim for 7-9 hours of quality sleep every night. Essential for hormonal balance.",
      "detailsTe": "ప్రతి రాత్రి 7–9 గంటల నాణ్యమైన నిద్రను లక్ష్యంగా పెట్టుకోండి. హార్మోన్ల సమతుల్యతకు ఇది అవసరం.",
      "icon": Icons.nights_stay_outlined,
    },
    {
      "titleEn": "Daily Movement",
      "titleTe": "రోజువారీ శారీరక శ్రమ",
      "detailsEn": "Try to get at least 30 minutes of walking or light exercise most days of the week.",
      "detailsTe": "వారంలో చాలా రోజులు కనీసం 30 నిమిషాలు నడవడానికి లేదా తేలికపాటి వ్యాయామం చేయడానికి ప్రయత్నించండి.",
      "icon": Icons.directions_run_outlined,
    },
    {
      "titleEn": "Reduce Processed Foods",
      "titleTe": "ప్రాసెస్ చేసిన ఆహారాలు తగ్గించండి",
      "detailsEn": "Focus on fresh, whole foods and homemade meals to improve nutrient intake.",
      "icon": Icons.no_food,
      "detailsTe": "పోషకాహారాన్ని మెరుగుపరచడానికి కూరగాయలు, పండ్లు మరియు ఇంట్లో తయారుచేసిన భోజనం వంటి తాజా, పూర్తి ఆహారాలపై దృష్టి పెట్టండి.",
    },
    {
      "titleEn": "Calcium & Iron Intake",
      "titleTe": "కాల్షియం & ఐరన్ తీసుకోవడం",
      "detailsEn": "Ensure adequate intake of dairy and iron-rich foods (spinach, lentils) to prevent anemia and maintain bone density.",
      "detailsTe": "రక్తహీనతను నివారించడానికి మరియు ఎముకల సాంద్రతను నిర్వహించడానికి పాల ఉత్పత్తులు మరియు ఐరన్-రిచ్ ఆహారాలు (పాలకూర, పప్పులు) తగినంతగా తీసుకోవడం నిర్ధారించుకోండి.",
      "icon": Icons.food_bank_outlined,
    },
    {
      "titleEn": "Manage Stress Daily",
      "titleTe": "ప్రతి రోజు ఒత్తిడిని నిర్వహించండి",
      "detailsEn": "Practice deep breathing, meditation, or spend time outdoors to manage daily stress.",
      "detailsTe": "రోజువారీ ఒత్తిడిని నిర్వహించడానికి లోతైన శ్వాస, ధ్యానం సాధన చేయండి లేదా ఆరుబయట గడపండి.",
      "icon": Icons.self_improvement,
    },
    {
      "titleEn": "Mindful Eating",
      "titleTe": "మైండ్‌ఫుల్ ఈటింగ్",
      "detailsEn": "Eat slowly without distractions. This aids digestion and helps recognize when you are full.",
      "detailsTe": "అంతరాయాలు లేకుండా నెమ్మదిగా తినండి. ఇది జీర్ణక్రియకు సహాయపడుతుంది మరియు మీరు నిండుగా ఉన్నప్పుడు గుర్తించడానికి సహాయపడుతుంది.",
      "icon": Icons.lunch_dining,
    },
    {
      "titleEn": "Know Your Cycle",
      "titleTe": "మీ ఋతుచక్రం తెలుసుకోండి",
      "detailsEn": "Track your menstrual cycle to anticipate and prepare for hormonal changes and mood swings.",
      "detailsTe": "హార్మోన్ల మార్పులు మరియు మానసిక కల్లోలం అంచనా వేయడానికి మీ ఋతు చక్రం ట్రాక్ చేయండి.",
      "icon": Icons.calendar_today,
    },

    // Hair & Skin Care (9-14)
    {
      "titleEn": "Protein for Hair",
      "titleTe": "జుట్టుకు ప్రోటీన్",
      "detailsEn": "Consume adequate protein (eggs, paneer, sprouts) as hair is primarily made of protein (keratin).",
      "detailsTe": "జుట్టు ప్రధానంగా ప్రోటీన్ (కెరాటిన్) తో తయారు చేయబడినందున తగినంత ప్రోటీన్ (గుడ్లు, పనీర్, మొలకలు) తీసుకోండి.",
      "icon": Icons.person_add_alt,
    },
    {
      "titleEn": "Omega-3 for Shine",
      "titleTe": "మెరుపు కోసం ఒమేగా-3",
      "detailsEn": "Include healthy fats like walnuts, flaxseeds, or fish oil for scalp health and hair shine.",
      "detailsTe": "జుట్టు ఆరోగ్యానికి మరియు మెరుపు కోసం వాల్నట్, అవిసె గింజలు లేదా చేప నూనె వంటి ఆరోగ్యకరమైన కొవ్వులను తీసుకోండి.",
      "icon": Icons.grass_outlined,
    },
    {
      "titleEn": "Sun Protection",
      "titleTe": "సూర్య రక్షణ",
      "detailsEn": "Always use a scarf or natural oils when going out to protect your skin and hair from harsh sun.",
      "detailsTe": "మీ చర్మం మరియు జుట్టును రక్షించడానికి బయటకు వెళ్ళేటప్పుడు ఎల్లప్పుడూ స్కార్ఫ్ లేదా సహజ నూనెలు ఉపయోగించండి.",
      "icon": Icons.wb_sunny_outlined,
    },
    {
      "titleEn": "Gentle Hair Care",
      "titleTe": "తేలికపాటి జుట్టు సంరక్షణ",
      "detailsEn": "Avoid harsh chemical treatments and tight hairstyles that pull on the roots.",
      "detailsTe": "జుట్టు మూలాలను లాగే కఠినమైన రసాయన చికిత్సలు మరియు గట్టి హెయిర్ స్టైల్స్ మానుకోండి.",
      "icon": Icons.content_cut_outlined,
    },
    {
      "titleEn": "Cleanse Skin Daily",
      "titleTe": "చర్మం శుభ్రపరచండి",
      "detailsEn": "Wash your face twice a day (morning and night) to remove dirt, oil, and impurities.",
      "detailsTe": "మురికి, నూనె మరియు మలినాలను తొలగించడానికి రోజుకు రెండుసార్లు (ఉదయం మరియు రాత్రి) ముఖం కడగాలి.",
      "icon": Icons.face_retouching_natural,
    },
    {
      "titleEn": "Use Natural Moisturisers",
      "titleTe": "సహజ మాయిశ్చరైజర్లు ఉపయోగించండి",
      "detailsEn": "Use light, natural oils (like almond or coconut oil) to lock in moisture after bathing.",
      "detailsTe": "స్నానం చేసిన తర్వాత తేమను నిలుపుకోవడానికి తేలికపాటి, సహజ నూనెలు (బాదం లేదా కొబ్బరి నూనె వంటివి) ఉపయోగించండి.",
      "icon": Icons.water_drop_outlined,
    },

    // Safety & Screening (15-20)
    {
      "titleEn": "Check Your BP",
      "titleTe": "మీ BP ని తనిఖీ చేయండి",
      "detailsEn": "Regularly check your blood pressure, especially if there is a family history of hypertension.",
      "detailsTe": "మీ రక్తపోటును క్రమం తప్పకుండా తనిఖీ చేయండి, ముఖ్యంగా కుటుంబంలో హైపర్‌టెన్షన్ చరిత్ర ఉంటే.",
      "icon": Icons.monitor_heart,
    },
    {
      "titleEn": "Look for Lumps",
      "titleTe": "గడ్డల కోసం చూడండి",
      "detailsEn": "Perform a simple monthly self-check of your upper body and underarms for any new lumps or changes.",
      "detailsTe": "కొత్త గడ్డలు లేదా మార్పుల కోసం మీ శరీరం పైభాగం మరియు చంకలలో సరళమైన నెలవారీ స్వీయ-తనిఖీ చేయండి.",
      "icon": Icons.search,
    },
    {
      "titleEn": "Be Aware of Anemia",
      "titleTe": "రక్తహీనత గురించి తెలుసుకోండి",
      "detailsEn": "Do not ignore extreme fatigue or pallor. Consult a doctor for a simple blood test.",
      "detailsTe": "తీవ్రమైన అలసట లేదా పాలిపోవడాన్ని విస్మరించవద్దు. సాధారణ రక్త పరీక్ష కోసం వైద్యుడిని సంప్రదించండి.",
      "icon": Icons.warning_amber_outlined,
    },
    {
      "titleEn": "Maintain Gut Health",
      "titleTe": "జీర్ణ ఆరోగ్యం నిర్వహించండి",
      "detailsEn": "Eat fermented foods (curd, buttermilk) to maintain healthy gut flora and aid digestion.",
      "icon": Icons.local_drink_outlined,
      "detailsTe": "ఆరోగ్యకరమైన గట్ ఫ్లోరాను నిర్వహించడానికి మరియు జీర్ణక్రియకు సహాయపడటానికి పులియబెట్టిన ఆహారాలు (పెరుగు, మజ్జిగ) తినండి.",
    },
    {
      "titleEn": "Keep Records",
      "titleTe": "రికార్డులు ఉంచండి",
      "detailsEn": "Keep track of your cycle, persistent symptoms, or any unusual changes to discuss with your doctor.",
      "icon": Icons.event_note_outlined,
      "detailsTe": "మీ వైద్యుడితో చర్చించడానికి మీ చక్రం, నిరంతర లక్షణాలు లేదా ఏదైనా అసాధారణ మార్పులను ట్రాక్ చేయండి.",
    },
    {
      "titleEn": "Stay Positive",
      "titleTe": "సానుకూలంగా ఉండండి",
      "detailsEn": "Mental wellness is essential. Talk to friends or family and engage in activities you enjoy.",
      "icon": Icons.sentiment_satisfied_alt,
      "detailsTe": "మానసిక ఆరోగ్యం చాలా అవసరం. స్నేహితులు లేదా కుటుంబ సభ్యులతో మాట్లాడండి మరియు మీరు ఆనందించే కార్యకలాపాలలో పాల్గొనండి.",
    },
  ];
  // --- End Content Data ---

  Widget _buildTipCard(Map<String, dynamic> tip) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(tip['icon'] as IconData, color: primaryPink, size: 36),
        title: Text(
          _localized(tip['titleEn']!, tip['titleTe']!),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: darkText),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Text(
            _localized(tip['detailsEn']!, tip['detailsTe']!),
            style: TextStyle(fontSize: 14, color: darkText.withOpacity(0.8), height: 1.4),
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
          _localized("General Health Tips", "సాధారణ ఆరోగ్య చిట్కాలు"),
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
              _localized("Foundational Pillars of Wellness", "శ్రేయస్సు యొక్క ప్రాథమిక స్తంభాలు"),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: darkText,
              ),
            ),
            const Divider(height: 30, color: Colors.transparent),
            // Display all 20 tips
            ...generalTips.map(_buildTipCard).toList(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}