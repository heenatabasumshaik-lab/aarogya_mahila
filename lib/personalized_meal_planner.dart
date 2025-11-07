// File: personalized_meal_planner.dart (The dedicated 30-Day planner for the Home page)

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// FIX: Ensure both data and detail page are correctly imported
import 'meal_plan_data.dart';
import 'daily_meal_detail.dart'; // Import DailyMealDetail class

// Custom colors
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightYellow = Color(0xFFFFFDE7);

class PersonalizedMealPlanner extends StatefulWidget {
  final Locale locale;

  const PersonalizedMealPlanner({super.key, required this.locale});

  @override
  State<PersonalizedMealPlanner> createState() => _PersonalizedMealPlannerState();
}

class _PersonalizedMealPlannerState extends State<PersonalizedMealPlanner> {
  String _activePlanKey = 'normal';
  String _planTitleEn = 'Normal Nutrition for Women';
  String _planTitleTe = 'సాధారణ మహిళల పోషకాహారం';
  bool _isLoading = true; // Added loading state

  final List<int> _days = List.generate(30, (i) => i + 1);

  @override
  void initState() {
    super.initState();
    _determineMealPlan();
  }

  String _localized(String en, String te) {
    return widget.locale.languageCode == 'te' ? te : en;
  }

  // CRITICAL LOGIC: Determines the single active meal plan based on profile
  Future<void> _determineMealPlan() async {
    final prefs = await SharedPreferences.getInstance();

    // Priority: Heart > Diabetes > PCOS > Normal
    if (prefs.getBool('hasHeartDisease') ?? false) {
      _activePlanKey = 'heart';
      _planTitleEn = 'Heart Healthy Meal Plan';
      _planTitleTe = 'గుండె ఆరోగ్యకరమైన ఆహార ప్రణాళిక';
    } else if (prefs.getBool('hasDiabetes') ?? false) {
      _activePlanKey = 'diabetes';
      _planTitleEn = 'Diabetes (Sugar) Friendly Meal Plan';
      _planTitleTe = 'మధుమేహం (షుగర్) స్నేహపూర్వక ఆహార ప్రణాళిక';
    } else if (prefs.getBool('hasPCOS') ?? false) {
      _activePlanKey = 'pcos';
      _planTitleEn = 'PCOS Friendly Meal Plan';
      _planTitleTe = 'PCOS స్నేహపూర్వక ఆహార ప్రణాళిక';
    } else {
      _activePlanKey = 'normal';
      _planTitleEn = '30 Days Normal Nutrition Plan';
      _planTitleTe = '30 రోజుల సాధారణ పోషకాహార ప్రణాళిక';
    }

    if (mounted) {
      setState(() {
        _isLoading = false; // Finished loading
      });
    }
  }

  void _navigateToMealDetail(int day) {
    // Get the DailyPlan data based on the active key and day number
    final dailyPlan = allMealPlans[_activePlanKey]?[day];

    // FIX: Check if the specific day's data exists before navigating
    if (dailyPlan != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          // Ensure this class name is correct: DailyMealDetail
          builder: (context) => DailyMealDetail(
            locale: widget.locale,
            dailyPlan: dailyPlan,
            day: day,
            planTitle: _localized(_planTitleEn, _planTitleTe),
          ),
        ),
      );
    } else {
      // Optional: Show a message if data for that day is truly missing
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_localized("Meal plan data for Day $day is currently unavailable.", "రోజు $day కొరకు ఆహార ప్రణాళిక డేటా ప్రస్తుతం అందుబాటులో లేదు."))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(darkText)),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _localized("Meal Plan", "ఆహార ప్రణాళిక"),
          style: const TextStyle(color: darkText, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: darkText),
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Top Card (Matching Reference Image) ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: lightYellow,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "30 Days",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: darkText),
                        ),
                        Text(
                          _localized(_planTitleEn, _planTitleTe),
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: darkText),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _localized("Free recipes customized for you.", "మీ కోసం అనుకూలీకరించిన ఉచిత వంటకాలు."),
                          style: TextStyle(fontSize: 14, color: darkText.withOpacity(0.8)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // --- Day Grid ---
            Text(
              _localized("Select a Day", "ఒక రోజును ఎంచుకోండి"),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: darkText),
            ),
            const Divider(color: primaryPink),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.0,
              ),
              itemCount: _days.length,
              itemBuilder: (context, index) {
                final day = _days[index];
                return ElevatedButton(
                  onPressed: () => _navigateToMealDetail(day),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: darkText,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    elevation: 3,
                  ),
                  child: Text(
                    _localized("Day $day", "రోజు $day"),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}