// File: self_screening_page.dart

import 'package:flutter/material.dart';

// Import color constants
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class SelfScreeningPage extends StatelessWidget {
  final Locale locale;
  const SelfScreeningPage({super.key, required this.locale});

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  // --- Comprehensive Disease and Screening Data (10 Categories) ---
  final List<Map<String, dynamic>> healthConditions = const [
    // 1. HEART DISEASE (Cardiovascular Health)
    {
      "titleEn": "Cardiovascular Health (Heart Disease)",
      "titleTe": "గుండె ఆరోగ్యం (హృదయ వ్యాధులు)",
      "icon": Icons.favorite,
      "color": Color(0xFFE57373),
      "sections": [
        {
          "headingEn": "Causes & Risks",
          "headingTe": "కారణాలు & ప్రమాదాలు",
          "contentEn": "High BP, high cholesterol, smoking, obesity, diabetes, and lack of physical activity. Symptoms often differ in women (fatigue, jaw pain).",
          "contentTe": "అధిక BP, కొలెస్ట్రాల్, ధూమపానం, ఊబకాయం, మధుమేహం మరియు వ్యాయామం లేకపోవడం. మహిళల్లో లక్షణాలు తరచుగా భిన్నంగా ఉంటాయి (అలసట, దవడ నొప్పి).",
        },
        {
          "headingEn": "Early Signs & Realization",
          "headingTe": "ముందస్తు సంకేతాలు & గుర్తింపు",
          "contentEn": "Unusual fatigue, shortness of breath, pain in the jaw/back/stomach, and chest discomfort. Regular BP and cholesterol checks are essential.",
          "contentTe": "అసాధారణ అలసట, శ్వాస ఆడకపోవడం, దవడ/వెనుక/కడుపులో నొప్పి మరియు ఛాతీ అసౌకర్యం. క్రమం తప్పకుండా BP మరియు కొలెస్ట్రాల్ తనిఖీలు అవసరం.",
        },
        {
          "headingEn": "Prevention & Management",
          "headingTe": "నివారణ & నిర్వహణ",
          "contentEn": "Maintain healthy weight, regular exercise, balanced diet low in salt/fats, and manage stress.",
          "contentTe": "ఆరోగ్యకరమైన బరువును నిర్వహించండి, క్రమం తప్పకుండా వ్యాయామం చేయండి, తక్కువ ఉప్పు/కొవ్వులు ఉండే సమతుల్య ఆహారం మరియు ఒత్తిడిని నిర్వహించండి.",
        },
      ]
    },
    // 2. DIABETES (Sugar)
    {
      "titleEn": "Diabetes Mellitus (Sugar)",
      "titleTe": "మధుమేహం (షుగర్)",
      "icon": Icons.opacity,
      "color": Color(0xFFFFA726),
      "sections": [
        {
          "headingEn": "Causes & Risks",
          "headingTe": "కారణాలు & ప్రమాదాలు",
          "contentEn": "Inability to produce or properly use insulin. Risks include obesity, family history, and gestational diabetes during pregnancy.",
          "contentTe": "ఇన్సులిన్‌ను ఉత్పత్తి చేయడంలో లేదా సరిగ్గా ఉపయోగించడంలో అసమర్థత. ప్రమాదాలలో ఊబకాయం, కుటుంబ చరిత్ర మరియు గర్భధారణ సమయంలో మధుమేహం ఉన్నాయి.",
        },
        {
          "headingEn": "Early Signs & Realization",
          "headingTe": "ముందస్తు సంకేతాలు & గుర్తింపు",
          "contentEn": "Frequent urination, excessive thirst, sudden weight loss, blurred vision, and slow healing of cuts or sores. Get regular blood sugar tests.",
          "contentTe": "తరచుగా మూత్రవిసర్జన, అధిక దాహం, ఆకస్మిక బరువు తగ్గడం, దృష్టి మందగించడం మరియు గాయాలు నెమ్మదిగా మానడం. క్రమం తప్పకుండా రక్తంలో చక్కెర పరీక్షలు చేయించుకోండి.",
        },
        {
          "headingEn": "Prevention & Management",
          "headingTe": "నివారణ & నిర్వహణ",
          "contentEn": "Control weight, eat a high-fiber diet, limit sugar intake, and engage in regular physical activity (30 mins daily).",
          "contentTe": "బరువు నియంత్రించండి, అధిక ఫైబర్ ఆహారం తీసుకోండి, చక్కెర తీసుకోవడం పరిమితం చేయండి మరియు క్రమం తప్పకుండా శారీరక శ్రమ చేయండి (రోజుకు 30 నిమిషాలు).",
        },
      ]
    },
    // 3. PCOS (Polycystic Ovary Syndrome)
    {
      "titleEn": "Polycystic Ovary Syndrome (PCOS)",
      "titleTe": "పాలీసిస్టిక్ ఓవరీ సిండ్రోమ్ (PCOS)",
      "icon": Icons.female,
      "color": Color(0xFF66BB6A),
      "sections": [
        {
          "headingEn": "Causes & Risks",
          "headingTe": "కారణాలు & ప్రమాదాలు",
          "contentEn": "Linked to genetic factors, insulin resistance, and high levels of male hormones (androgens). Leading cause of irregular periods and fertility issues.",
          "contentTe": "జన్యుపరమైన అంశాలు, ఇన్సులిన్ నిరోధకత మరియు అధిక పురుష హార్మోన్ల స్థాయిలతో ముడిపడి ఉంది. అక్రమ పీరియడ్స్ మరియు సంతానోత్పత్తి సమస్యలకు దారితీస్తుంది.",
        },
        {
          "headingEn": "Early Signs & Realization",
          "headingTe": "ముందస్తు సంకేతాలు & గుర్తింపు",
          "contentEn": "Irregular menstrual cycles, excessive facial/body hair (hirsutism), severe acne, and unexplained weight gain.",
          "contentTe": "అక్రమ ఋతు చక్రాలు, అధిక ముఖ/శరీర వెంట్రుకలు, తీవ్రమైన మొటిమలు మరియు వివరించలేని బరువు పెరగడం.",
        },
        {
          "headingEn": "Prevention & Management",
          "headingTe": "నివారణ & నిర్వహణ",
          "contentEn": "Maintain a healthy lifestyle (regular exercise, low GI diet). Consult a doctor for hormonal or insulin management.",
          "contentTe": "ఆరోగ్యకరమైన జీవనశైలిని నిర్వహించండి (క్రమం తప్పకుండా వ్యాయామం, తక్కువ GI ఆహారం). హార్మోన్ల నిర్వహణ కోసం వైద్యుడిని సంప్రదించండి.",
        },
      ]
    },
    // 4. ANEMIA (Iron Deficiency)
    {
      "titleEn": "Anemia (Iron Deficiency)",
      "titleTe": "రక్తహీనత (ఐరన్ లోపం)",
      "icon": Icons.bloodtype,
      "color": Color(0xFFD32F2F),
      "sections": [
        {
          "headingEn": "Causes & Risks",
          "headingTe": "కారణాలు & ప్రమాదాలు",
          "contentEn": "Diet lacking in iron/folate, heavy menstrual bleeding, or pregnancy. Common risk in Indian women due to nutritional gaps.",
          "contentTe": "ఆహారంలో ఐరన్/ఫోలేట్ లేకపోవడం, అధిక ఋతు రక్తస్రావం లేదా గర్భధారణ. పోషకాహార లోపాల కారణంగా భారతీయ మహిళల్లో సాధారణ ప్రమాదం.",
        },
        {
          "headingEn": "Early Signs & Realization",
          "headingTe": "ముందస్తు సంకేతాలు & గుర్తింపు",
          "contentEn": "Extreme fatigue, pale skin, weakness, cold hands/feet, dizziness, and brittle nails. Request a complete blood count (CBC) test.",
          "contentTe": "తీవ్రమైన అలసట, లేత చర్మం, బలహీనత, చల్లని చేతులు/కాళ్ళు, మైకం మరియు పెళుసుగా ఉండే గోర్లు. పూర్తి రక్త గణన (CBC) పరీక్షను అడగండి.",
        },
        {
          "headingEn": "Prevention & Management",
          "headingTe": "నివారణ & నిర్వహణ",
          "contentEn": "Increase dietary iron (leafy greens, meat, beans), take prescribed iron supplements, and include Vitamin C for better absorption.",
          "contentTe": "ఆహారంలో ఐరన్ (ఆకుకూరలు, మాంసం, పప్పులు) పెంచండి, సూచించిన ఐరన్ సప్లిమెంట్లను తీసుకోండి మరియు మెరుగైన శోషణ కోసం విటమిన్ సి జోడించండి.",
        },
      ]
    },
    // 5. CANCER AWARENESS (General + Screening)
    {
      "titleEn": "Cancer Awareness & Screening",
      "titleTe": "క్యాన్సర్ అవగాహన & స్క్రీనింగ్",
      "icon": Icons.healing_outlined,
      "color": Color(0xFFFBC02D), // Yellow
      "sections": [
        {
          "headingEn": "Key Screenings",
          "headingTe": "ముఖ్య స్క్రీనింగ్‌లు",
          "contentEn": "Cervical Cancer (Pap Smear/HPV Test) for women 25+, and Mammography for women over 45 (or earlier if high risk).",
          "contentTe": "25+ వయస్సు గల మహిళలకు గర్భాశయ క్యాన్సర్ (పాప్ స్మియర్/HPV పరీక్ష), మరియు 45 ఏళ్లు పైబడిన వారికి (లేదా అధిక ప్రమాదం ఉంటే అంతకు ముందు) మామోగ్రఫీ.",
        },
        {
          "headingEn": "Body Changes Check (Self-Awareness)",
          "headingTe": "శరీర మార్పుల తనిఖీ",
          "contentEn": "Monthly self-awareness for any new lumps, thickening, unusual discharge, or persistent pain in the body. Consult a doctor for any unexpected change.",
          "contentTe": "శరీరం పైభాగంలో కొత్త గడ్డలు, మందం, అసాధారణ ఉత్సర్గ లేదా నిరంతర నొప్పి కోసం ప్రతి నెలా స్వీయ-తనిఖీ చేయండి. ఊహించని మార్పు కోసం వెంటనే వైద్యుడిని సంప్రదించండి.",
        },
        {
          "headingEn": "Prevention",
          "headingTe": "నివారణ",
          "contentEn": "Avoid tobacco, maintain healthy weight, limit alcohol, get vaccinations (HPV), and consume a diet rich in fruits and vegetables.",
          "contentTe": "పొగాకును నివారించండి, ఆరోగ్యకరమైన బరువును నిర్వహించండి, ఆల్కహాల్ పరిమితం చేయండి, టీకాలు వేయించుకోండి మరియు పండ్లు, కూరగాయలు సమృద్ధిగా ఉండే ఆహారం తీసుకోండి.",
        },
      ]
    },
    // 6. OSTEOPOROSIS (Bone Health)
    {
      "titleEn": "Osteoporosis (Bone Health)",
      "titleTe": "బోలు ఎముకల వ్యాధి (ఎముకల ఆరోగ్యం)",
      "icon": Icons.man_outlined,
      "color": Color(0xFF90A4AE), // Blue Gray
      "sections": [
        {
          "headingEn": "Causes & Risks",
          "headingTe": "కారణాలు & ప్రమాదాలు",
          "contentEn": "Primary risk is menopause (due to decreased estrogen). Lack of calcium and Vitamin D, low body weight, and aging are factors.",
          "contentTe": "ప్రధాన ప్రమాదం మెనోపాజ్ (ఈస్ట్రోజెన్ తగ్గడం వల్ల). కాల్షియం మరియు విటమిన్ డి లోపం, తక్కువ శరీర బరువు మరియు వృద్ధాప్యం కారణాలు.",
        },
        {
          "headingEn": "Early Signs & Management",
          "headingTe": "ముందస్తు సంకేతాలు & నిర్వహణ",
          "contentEn": "Often silent until a bone breaks. Prevention involves sufficient Calcium and Vitamin D intake (milk, sunlight), and weight-bearing exercise.",
          "contentTe": "ఎముక విరిగే వరకు లక్షణాలు తరచుగా కనిపించవు. నివారణలో తగినంత కాల్షియం మరియు విటమిన్ డి (పాలు, సూర్యరశ్మి) తీసుకోవడం మరియు బరువు మోసే వ్యాయామం ఉంటాయి.",
        },
      ]
    },
    // 7. THYROID DISORDERS
    {
      "titleEn": "Thyroid Disorders",
      "titleTe": "థైరాయిడ్ రుగ్మతలు",
      "icon": Icons.sick,
      "color": Color(0xFF4DB6AC), // Cyan
      "sections": [
        {
          "headingEn": "Causes & Risks",
          "headingTe": "కారణాలు & ప్రమాదాలు",
          "contentEn": "Autoimmune conditions (Hashimoto's/Graves'), iodine deficiency/excess, and hormonal changes. More common in women.",
          "contentTe": "ఆటో ఇమ్యూన్ పరిస్థితులు, అయోడిన్ లోపం/అధికం మరియు హార్మోన్ల మార్పులు. మహిళల్లో సర్వసాధారణం.",
        },
        {
          "headingEn": "Early Signs & Management",
          "headingTe": "ముందస్తు సంకేతాలు & నిర్వహణ",
          "contentEn": "Fatigue, unexplained weight changes, mood swings, changes in menstrual cycle, and sensitivity to cold/heat. Requires blood test (TSH).",
          "contentTe": "అలసట, వివరించలేని బరువు మార్పులు, మానసిక కల్లోలం, ఋతు చక్రంలో మార్పులు మరియు చలి/వేడికి సున్నితత్వం. రక్త పరీక్ష (TSH) అవసరం.",
        },
      ]
    },
    // 8. URINARY TRACT INFECTIONS (UTI)
    {
      "titleEn": "Urinary Tract Infections (UTI)",
      "titleTe": "మూత్ర నాళాల ఇన్ఫెక్షన్లు (UTI)",
      "icon": Icons.wc,
      "color": Color(0xFF9575CD), // Purple
      "sections": [
        {
          "headingEn": "Causes & Risks",
          "headingTe": "కారణాలు & ప్రమాదాలు",
          "contentEn": "Bacterial infection, poor hygiene, and female anatomy (shorter urethra). Very common in women.",
          "contentTe": "బాక్టీరియా సంక్రమణ, పేలవమైన పరిశుభ్రత మరియు స్త్రీ శరీర నిర్మాణ శాస్త్రం (చిన్న మూత్రనాళం). మహిళల్లో సర్వసాధారణం.",
        },
        {
          "headingEn": "Early Signs & Prevention",
          "headingTe": "ముందస్తు సంకేతాలు & నివారణ",
          "contentEn": "Pain/burning during urination, frequent urge to urinate, cloudy urine, and lower abdominal pain. Prevention: Drink plenty of water and maintain hygiene.",
          "contentTe": "మూత్రవిసర్జన సమయంలో నొప్పి/మంట, తరచుగా మూత్ర విసర్జన చేయాలనే కోరిక, మేఘావృత మూత్రం మరియు పొత్తికడుపు నొప్పి. నివారణ: పుష్కలంగా నీరు త్రాగండి మరియు పరిశుభ్రత పాటించండి.",
        },
      ]
    },
    // 9. HYPERTENSION (High BP)
    {
      "titleEn": "Hypertension (High BP)",
      "titleTe": "హైపర్ టెన్షన్ (అధిక BP)",
      "icon": Icons.monitor_heart,
      "color": Color(0xFF64B5F6), // Blue
      "sections": [
        {
          "headingEn": "Causes & Risks",
          "headingTe": "కారణాలు & ప్రమాదాలు",
          "contentEn": "Often silent. Risks include poor diet (high salt), stress, obesity, kidney issues, and hormonal birth control.",
          "contentTe": "తరచుగా లక్షణాలు కనిపించవు. ప్రమాదాలలో పేలవమైన ఆహారం (అధిక ఉప్పు), ఒత్తిడి, ఊబకాయం, మూత్రపిండాల సమస్యలు మరియు హార్మోన్ల జనన నియంత్రణ ఉన్నాయి.",
        },
        {
          "headingEn": "Early Signs & Realization",
          "headingTe": "ముందస్తు సంకేతాలు & గుర్తింపు",
          "contentEn": "Usually symptomless. Severe cases cause headache, dizziness, and blurred vision. Only recognized through **regular BP checks**.",
          "contentTe": "సాధారణంగా లక్షణాలు కనిపించవు. తీవ్రమైన సందర్భాలలో తలనొప్పి, మైకం మరియు మసక దృష్టి వస్తాయి. **క్రమం తప్పకుండా BP తనిఖీలు** ద్వారా మాత్రమే గుర్తించబడుతుంది.",
        },
        {
          "headingEn": "Prevention",
          "headingTe": "నివారణ",
          "contentEn": "Reduce sodium and processed foods, limit stress, maintain physical activity, and consume fruits/vegetables.",
          "contentTe": "సోడియం మరియు ప్రాసెస్ చేసిన ఆహారాలను తగ్గించండి, ఒత్తిడిని పరిమితం చేయండి, శారీరక శ్రమను కొనసాగించండి మరియు పండ్లు/కూరగాయలు తినండి.",
        },
      ]
    },
    // 10. DEPRESSION/ANXIETY (Mental Health)
    {
      "titleEn": "Depression & Anxiety (Mental Health)",
      "titleTe": "డిప్రెషన్ & ఆందోళన (మానసిక ఆరోగ్యం)",
      "icon": Icons.self_improvement,
      "color": Color(0xFFB39DDB), // Light Purple
      "sections": [
        {
          "headingEn": "Causes & Risks",
          "headingTe": "కారణాలు & ప్రమాదాలు",
          "contentEn": "Hormonal fluctuations, social stress, financial burdens, and lack of support. Women are more commonly affected by depression than men.",
          "contentTe": "హార్మోన్ల హెచ్చుతగ్గులు, సామాజిక ఒత్తిడి, ఆర్థిక భారం మరియు మద్దతు లేకపోవడం. పురుషుల కంటే మహిళలు డిప్రెషన్‌తో ఎక్కువగా బాధపడుతున్నారు.",
        },
        {
          "headingEn": "Early Signs & Management",
          "headingTe": "ముందస్తు సంకేతాలు & నిర్వహణ",
          "contentEn": "Persistent sadness, loss of interest in activities, fatigue, changes in sleep/appetite. Seek support, practice mindfulness, and speak to a confidant.",
          "contentTe": "నిరంతర విచారం, కార్యకలాపాలపై ఆసక్తి కోల్పోవడం, అలసట, నిద్ర/ఆకలిలో మార్పులు. మద్దతు కోరండి, మైండ్‌ఫుల్‌నెస్ సాధన చేయండి మరియు నమ్మకమైన వ్యక్తితో మాట్లాడండి.",
        },
      ]
    },
  ];
  // --- End Content Data ---

  Widget _buildDiseaseCard(Map<String, dynamic> condition) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.3), blurRadius: 8)],
        border: Border.all(color: condition['color'] as Color, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(condition['icon'] as IconData, color: darkText, size: 32),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _localized(condition['titleEn']!, condition['titleTe']!),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: darkText,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 25),

          // --- Dynamic Sections ---
          ...(condition['sections'] as List<Map<String, String>>).map((section) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _localized(section['headingEn']!, section['headingTe']!),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: gradientEnd,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _localized(section['contentEn']!, section['contentTe']!),
                    style: TextStyle(
                      fontSize: 15,
                      color: darkText.withOpacity(0.9),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _localized("Disease & Screening Awareness", "వ్యాధి మరియు స్క్రీనింగ్ అవగాహన"),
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
              _localized("Know Your Body: Causes, Signs, and Prevention", "మీ శరీరాన్ని తెలుసుకోండి: కారణాలు, సంకేతాలు మరియు నివారణ"),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: darkText,
              ),
            ),
            const Divider(height: 30, color: Colors.transparent),
            ...healthConditions.map(_buildDiseaseCard).toList(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}