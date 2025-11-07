import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math' as math;
import 'dart:async';

// Pages
import 'reminders_page.dart' show RemindersPage;
import 'awareness_page.dart' show AwarenessPage;
import 'settings_page.dart' show SettingsPage;
import 'profile_setup_page.dart' show ProfileSetupPage;
import 'general_tips_page.dart' show GeneralTipsPage;
import 'personalized_meal_planner.dart' show PersonalizedMealPlanner;
import 'recipe_diary_page.dart' show RecipeDiaryPage; // NEW: Import the Recipe Diary Page

// FIX: Custom colors must be defined or imported here if not defined in main.dart
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

// NEW: Custom Sleep Tracker Colors
const Color sleepBackground = Color(0xFF4A148C); // Dark purple tone for sleep page
const Color sleepAccent = Colors.white; // White for text/icons on dark background

class HomePage extends StatefulWidget {
  final Locale locale;
  final void Function(Locale) onLanguageChange;

  const HomePage({super.key, required this.locale, required this.onLanguageChange});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String _userName = 'User';
  int _waterIntakeCount = 0;
  int _dailyWaterGoal = 8;
  double _dailyGoalProgress = 0.0;

  // NEW: Sleep Tracker State
  String _sleepDurationString = '0 h 0 m';
  String _sleepTimeRange = 'Not logged';
  double _sleepProgress = 0.0; // Target is 8 hours

  static const String _lastResetDateKey = 'lastResetDate';
  static const String _lastSelectedIndexKey = 'lastSelectedIndex';
  static const String _dailyWaterGoalKey = 'dailyWaterGoal'; // KEY for water goal
  static const String _sleepDurationKey = 'sleepDurationHours'; // New Key for Sleep

  @override
  void initState() {
    super.initState();
    _checkAndResetDailyData();
    _loadSelectedIndex();
    // NEW: Load sleep data on initialization
    _loadSleepData();
  }

  // Load the selected index from storage
  Future<void> _loadSelectedIndex() async {
    final prefs = await SharedPreferences.getInstance();
    int lastIndex = prefs.getInt(_lastSelectedIndexKey) ?? 0;
    if (mounted) {
      setState(() {
        _selectedIndex = lastIndex;
      });
    }
  }

  // Save the active index to storage
  Future<void> _saveSelectedIndex(int index) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_lastSelectedIndexKey, index);
  }

  String _localized(String en, String te) {
    return widget.locale.languageCode == 'te' ? te : en;
  }

  // NEW: Manual function to format TimeOfDay object to 'hh:mm a' string
  String _formatTimeOfDay(int hour, int minute) {
    final TimeOfDay time = TimeOfDay(hour: hour, minute: minute);
    final hours = time.hourOfPeriod;
    final minutes = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hours:$minutes $period';
  }

  Future<void> _checkAndResetDailyData() async {
    final prefs = await SharedPreferences.getInstance();

    // FETCH GOAL FIRST
    _dailyWaterGoal = prefs.getInt(_dailyWaterGoalKey) ?? 8;

    final lastResetString = prefs.getString(_lastResetDateKey);
    final todayString = DateTime.now().toIso8601String().substring(0, 10);

    if (lastResetString != todayString) {
      await prefs.setInt('waterCount', 0);
      await prefs.setString(_lastResetDateKey, todayString);
    }

    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('name') ?? 'User';
      _waterIntakeCount = prefs.getInt('waterCount') ?? 0;
      // Ensure the goal is the latest saved value
      _dailyWaterGoal = prefs.getInt(_dailyWaterGoalKey) ?? 8;
      _dailyGoalProgress = (_waterIntakeCount / _dailyWaterGoal).clamp(0.0, 1.0);
    });
  }

  // NEW: Function to load sleep data
  Future<void> _loadSleepData() async {
    final prefs = await SharedPreferences.getInstance();
    // Sleep duration stored in minutes
    final totalSleepMinutes = prefs.getInt('totalSleepMinutes') ?? 0;
    final sleepStartHour = prefs.getInt('sleepStartHour') ?? 0;
    final sleepStartMinute = prefs.getInt('sleepStartMinute') ?? 0;
    final sleepEndHour = prefs.getInt('sleepEndHour') ?? 0;
    final sleepEndMinute = prefs.getInt('sleepEndMinute') ?? 0;

    // Fixed 8-hour target (480 minutes)
    const int sleepGoalMinutes = 480;

    setState(() {
      int hours = totalSleepMinutes ~/ 60;
      int minutes = totalSleepMinutes % 60;
      _sleepDurationString = '$hours h $minutes m';
      _sleepProgress = (totalSleepMinutes / sleepGoalMinutes).clamp(0.0, 1.0);

      if (totalSleepMinutes > 0) {
        // Use manual formatter instead of DateFormat
        String startFormat = _formatTimeOfDay(sleepStartHour, sleepStartMinute);
        String endFormat = _formatTimeOfDay(sleepEndHour, sleepEndMinute);

        _sleepTimeRange = '$startFormat - $endFormat';
      } else {
        _sleepTimeRange = _localized("Not logged", "లాగిన్ చేయబడలేదు");
      }
    });
  }

  Future<void> _incrementWaterIntake() async {
    final prefs = await SharedPreferences.getInstance();
    int newCount = _waterIntakeCount + 1;
    await prefs.setInt('waterCount', newCount);
    await _loadUserData();
  }

  // CRITICAL FIX: Direct function to change the tab index
  void _setTabIndex(int index) {
    _saveSelectedIndex(index); // Save index for persistence
    setState(() {
      _selectedIndex = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    final Key settingsPageKey = widget.key ?? UniqueKey();

    final List<Widget> pages = [
      _HomeDashboard(
        locale: widget.locale,
        userName: _userName,
        waterCount: _waterIntakeCount,
        waterGoal: _dailyWaterGoal,
        progress: _dailyGoalProgress,
        onAddWater: _incrementWaterIntake,
        // NEW: Pass sleep data and refresh callback
        sleepDurationString: _sleepDurationString,
        sleepTimeRange: _sleepTimeRange,
        sleepProgress: _sleepProgress,
        onSleepUpdate: _loadSleepData, // Function to refresh the Home page after recording sleep
      ),
      RemindersPage(locale: widget.locale),
      AwarenessPage(locale: widget.locale),
      SettingsPage(
        key: settingsPageKey,
        locale: widget.locale,
        onLanguageChange: widget.onLanguageChange,
      ),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: gradientEnd,
        unselectedItemColor: Colors.grey.shade500,
        backgroundColor: Colors.white,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          _setTabIndex(index); // Use the central function for tab changes
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_outlined),
            activeIcon: const Icon(Icons.home),
            label: _localized("Home", "హోమ్"),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.alarm_outlined),
            activeIcon: const Icon(Icons.alarm),
            label: _localized("Reminders", "జ్ఞాపికలు"),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.health_and_safety_outlined),
            activeIcon: const Icon(Icons.health_and_safety),
            label: _localized("Awareness", "అవగాహన"),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings_outlined),
            activeIcon: const Icon(Icons.settings),
            label: _localized("Settings", "సెట్టింగ్‌లు"),
          ),
        ],
      ),
    );
  }
}

// Custom Dashboard Widget for the Home Tab
class _HomeDashboard extends StatelessWidget {
  final Locale locale;
  final String userName;
  final int waterCount;
  final int waterGoal;
  final double progress;
  final VoidCallback onAddWater;
  // NEW: Sleep data fields
  final String sleepDurationString;
  final String sleepTimeRange;
  final double sleepProgress;
  final VoidCallback onSleepUpdate;

  const _HomeDashboard({
    required this.locale,
    required this.userName,
    required this.waterCount,
    required this.waterGoal,
    required this.progress,
    required this.onAddWater,
    required this.sleepDurationString,
    required this.sleepTimeRange,
    required this.sleepProgress,
    required this.onSleepUpdate,
    super.key,
  });

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  // --- Utility Widgets ---

  Widget _buildCircularProgressIndicator() {
    double angle = 2 * math.pi * progress;
    String percentage = (progress * 100).toInt().toString();

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 140,
              height: 140,
              child: CustomPaint(
                painter: _CircularProgressPainter(
                  progress: progress,
                  baseColor: primaryPink.withOpacity(0.3),
                  progressColor: gradientEnd,
                ),
              ),
            ),
            Text(
              '$percentage%',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: darkText,
              ),
            ),
            Positioned(
              top: 0,
              child: Transform.rotate(
                angle: angle - (math.pi / 2),
                child: const Icon(Icons.circle, size: 10, color: gradientEnd),
              ),
            )
          ],
        ),
        Text(
          _localized("DAILY GOAL", "రోజువారీ లక్ష్యం"),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: darkText.withOpacity(0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildWaterTracker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              // Display current count vs. loaded goal
              '${waterCount}/${waterGoal}',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: gradientEnd,
              ),
            ),
            const SizedBox(width: 5),
            const Icon(Icons.opacity, color: primaryPink, size: 30),
          ],
        ),
        Text(
          _localized("Glasses Water Intake", "గ్లాసుల నీటి వినియోగం"),
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: onAddWater,
          style: ElevatedButton.styleFrom(
            backgroundColor: darkText,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            elevation: 3,
          ),
          child: Text(
            _localized("+ Add Water", "+ నీరు జోడించండి"),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ],
    );
  }

  // Function to build a feature card
  Widget _buildFeatureCard(BuildContext context, {required String titleEn, required String titleTe, required IconData icon, required VoidCallback onTap}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          width: double.infinity,
          child: Row(
            children: [
              Icon(icon, color: gradientEnd, size: 28),
              const SizedBox(width: 15),
              Text(
                _localized(titleEn, titleTe),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: darkText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // NEW: Widget for the Sleep Tracker Card
  Widget _buildSleepTrackerCard(BuildContext context) {
    bool isLogged = sleepProgress > 0.0;

    // Determine the icon and text based on whether sleep is logged
    Widget mainContent;

    mainContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Sleep Duration (Prominently displayed)
            Text(
              sleepDurationString,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: darkText,
              ),
            ),
            // Time Range (Right side)
            Text(
              isLogged ? sleepTimeRange : '',
              style: TextStyle(
                fontSize: 14,
                color: gradientEnd,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        // Target
        Text(
          _localized("Target: 8 Hours", "లక్ష్యం: 8 గంటలు"),
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () async {
          // Navigation to the time picker page
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SleepTrackerPage(locale: locale),
            ),
          );
          // Refresh data when returning from the sleep input page
          onSleepUpdate();
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Text(
                _localized("Sleep Tracker", "నిద్ర ట్రాకర్"), // Clear Heading
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: darkText,
                ),
              ),
              const Divider(height: 20),

              // MAIN CONTENT
              mainContent,

              const Divider(height: 20),

              // Sleep Record Button (Matches look of reference image)
              Row(
                children: [
                  Icon(Icons.add_circle, color: gradientEnd, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    _localized("Sleep record", "నిద్ర రికార్డు"),
                    style: TextStyle(fontSize: 16, color: darkText, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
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
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Section (Logo and Welcome) - REMAINS
            Padding(
              padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LOGO
                  Center(
                    child: Image.asset(
                      'assets/logo.png',
                      height: 48,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Center(
                    child: Text(
                      'AAROGYA MAHILA',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: darkText,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    _localized("Welcome Back,", "తిరిగి స్వాగతం,") + ' $userName!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: darkText.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildCircularProgressIndicator(),
                      _buildWaterTracker(),
                    ],
                  ),
                ],
              ),
            ),

            // FEATURE HUB SECTION
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HEADING: Discover
                  Text(
                    _localized("Discover", "కనుగొను"),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: darkText,
                    ),
                  ),
                  const Divider(height: 30),

                  // FEATURE BUTTON 1: Health Tips
                  _buildFeatureCard(
                    context,
                    titleEn: "Health Tips",
                    titleTe: "ఆరోగ్య చిట్కాలు",
                    icon: Icons.lightbulb_outline,
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => GeneralTipsPage(locale: locale)
                          )
                      );
                    },
                  ),
                  const SizedBox(height: 10),

                  // FEATURE BUTTON 2: Meal Plan
                  _buildFeatureCard(
                    context,
                    titleEn: "Meal Plan",
                    titleTe: "ఆహార ప్రణాళిక",
                    icon: Icons.restaurant_menu,
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => PersonalizedMealPlanner(locale: locale)
                          )
                      );
                    },
                  ),
                  const SizedBox(height: 10),

                  // FEATURE BUTTON 3: Sleep Tracker
                  _buildSleepTrackerCard(context),
                  const SizedBox(height: 10), // Add spacing

                  // NEW FEATURE BUTTON 4: Recipe Diary (Added here)
                  _buildFeatureCard(
                    context,
                    titleEn: "Recipe Diary",
                    titleTe: "వంటకాల డైరీ",
                    icon: Icons.book_outlined,
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => RecipeDiaryPage(locale: locale)
                          )
                      );
                    },
                  ),

                ],
              ),
            ),
            // End Feature Hub Section
          ],
        ),
      ),
    );
  }
}

// Custom Painter for the Circular Progress Indicator (Unchanged)
class _CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color baseColor;
  final Color progressColor;

  _CircularProgressPainter({
    required this.progress,
    required this.baseColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    Paint basePaint = Paint()
      ..color = baseColor
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10.0;

    Paint progressPaint = Paint()
      ..color = progressColor
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10.0;

    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = math.min(size.width / 2, size.height / 2);

    // Draw background circle
    canvas.drawCircle(center, radius, basePaint);

    // Draw progress arc
    double sweepAngle = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2, // Start at the top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

// NEW: Sleep Tracker Input Page (Unchanged since last fix)
class SleepTrackerPage extends StatefulWidget {
  final Locale locale;

  const SleepTrackerPage({super.key, required this.locale});

  @override
  State<SleepTrackerPage> createState() => _SleepTrackerPageState();
}

class _SleepTrackerPageState extends State<SleepTrackerPage> {
  // Default values to reflect 10:00 PM to 6:00 AM (8 hours)
  TimeOfDay _fallAsleepTime = const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay _wakeUpTime = const TimeOfDay(hour: 6, minute: 0);
  Duration _sleepDuration = const Duration(hours: 8);

  @override
  void initState() {
    super.initState();
    _loadPreviousSleepTimes();
  }

  String _localized(String en, String te) {
    return widget.locale.languageCode == 'te' ? te : en;
  }

  // Load previous sleep times if available
  Future<void> _loadPreviousSleepTimes() async {
    final prefs = await SharedPreferences.getInstance();
    // Use sensible defaults if no data exists
    int startHour = prefs.getInt('sleepStartHour') ?? 22;
    int startMinute = prefs.getInt('sleepStartMinute') ?? 0;
    int endHour = prefs.getInt('sleepEndHour') ?? 6;
    int endMinute = prefs.getInt('sleepEndMinute') ?? 0;

    // Must be run in setState to update the initial time displayed
    setState(() {
      _fallAsleepTime = TimeOfDay(hour: startHour, minute: startMinute);
      _wakeUpTime = TimeOfDay(hour: endHour, minute: endMinute);
      _calculateDuration();
    });
  }

  void _calculateDuration() {
    // Create DateTime objects for calculation
    // Start time is on day 1
    DateTime start = DateTime(2000, 1, 1, _fallAsleepTime.hour, _fallAsleepTime.minute);

    // End time is either on day 1 or day 2 (for midnight crossover)
    DateTime end = DateTime(2000, 1, 1, _wakeUpTime.hour, _wakeUpTime.minute);

    // If wake up time is earlier than fall asleep time, it means it's the next day.
    if (end.isBefore(start)) {
      end = end.add(const Duration(days: 1));
    }

    // Must be run in setState to update the displayed duration
    setState(() {
      _sleepDuration = end.difference(start);
    });
  }

  // Time selection logic
  Future<void> _selectTime(BuildContext context, {required bool isStart}) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isStart ? _fallAsleepTime : _wakeUpTime,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: gradientEnd, // Header background color
              onPrimary: Colors.white, // Header text color
              onSurface: darkText, // Clock hand/text color
            ),
            buttonTheme: ButtonThemeData(
              colorScheme: ColorScheme.light(primary: primaryPink),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      // This setState is crucial for updating the time displayed on the page
      setState(() {
        if (isStart) {
          _fallAsleepTime = picked;
        } else {
          _wakeUpTime = picked;
        }
        _calculateDuration();
      });
    }
  }

  Future<void> _saveSleepData() async {
    final prefs = await SharedPreferences.getInstance();

    // Save start/end times
    await prefs.setInt('sleepStartHour', _fallAsleepTime.hour);
    await prefs.setInt('sleepStartMinute', _fallAsleepTime.minute);
    await prefs.setInt('sleepEndHour', _wakeUpTime.hour);
    await prefs.setInt('sleepEndMinute', _wakeUpTime.minute);

    // Save total duration in minutes
    await prefs.setInt('totalSleepMinutes', _sleepDuration.inMinutes);

    // Go back to the home screen
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sleepHours = _sleepDuration.inHours;
    final sleepMinutes = _sleepDuration.inMinutes % 60;

    // Custom Sleep Tracker colors
    const Color trackerBgColor = Color(0xFF4A148C);
    const Color trackerLineColor = Colors.white54;
    const Color trackerTextColor = Colors.white;


    return Scaffold(
      appBar: AppBar(
        title: Text(_localized("Today", "ఈ రోజు")),
        backgroundColor: trackerBgColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: const [], // Removed unnecessary icons
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [trackerBgColor, Color(0xFF6C208C)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // Sleep Moon/Star Graphic (Simplified)
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 40),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white12, width: 2),
                          color: Colors.transparent,
                        ),
                      ),
                      const Icon(Icons.nightlight_round, color: Colors.white, size: 70),
                      Positioned(
                        top: 15,
                        right: 15,
                        child: Icon(Icons.star, color: Colors.yellow.shade200, size: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '$sleepHours h $sleepMinutes m',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: trackerTextColor,
                    ),
                  ),
                  Text(
                    _localized("Sleep duration", "నిద్ర సమయం"),
                    style: TextStyle(fontSize: 18, color: trackerTextColor.withOpacity(0.8)),
                  ),
                ],
              ),
            ),

            // Fall Asleep Time Picker
            _buildTimePickerTile(
              context,
              _fallAsleepTime,
              _localized("Fall asleep", "నిద్రలోకి జారుకోండి"),
              _fallAsleepTime.hour >= 20 ? _localized('Yesterday', 'నిన్న') : _localized('Today', 'ఈ రోజు'),
              // Pass the function to enable time selection on tap
                  (ctx) => _selectTime(ctx, isStart: true),
            ),
            const SizedBox(height: 40),

            // Wake Up Time Picker
            _buildTimePickerTile(
              context,
              _wakeUpTime,
              _localized("Wake up", "మేల్కొనండి"),
              // Logic for day label
              (_wakeUpTime.hour < _fallAsleepTime.hour || (_wakeUpTime.hour == _fallAsleepTime.hour && _wakeUpTime.minute <= _fallAsleepTime.minute))
                  ? _localized('Tomorrow', 'రేపు')
                  : _localized('Today', 'ఈ రోజు'),
              // Pass the function to enable time selection on tap
                  (ctx) => _selectTime(ctx, isStart: false),
            ),

            const Spacer(),

            // Done Button
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveSleepData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPink,
                    foregroundColor: darkText,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(
                    _localized("Done", "పూర్తయింది"),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Refined Tile to match the timeline visual style
  Widget _buildTimePickerTile(
      BuildContext context, TimeOfDay time, String label, String dayLabel, Function(BuildContext) onTap) {
    const Color trackerTextColor = Colors.white;
    const Color trackerLineColor = Colors.white54;

    return Column(
      children: [
        // Time Display Row and Tap Detector (Fixed to cover the entire area)
        GestureDetector(
          onTap: () => onTap(context), // Allows time selection by tapping the area
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    dayLabel,
                    style: TextStyle(fontSize: 14, color: trackerTextColor.withOpacity(0.7)),
                  ),
                  Text(
                    time.format(context), // Displays time in system format (e.g., 10:00 PM)
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: trackerTextColor,
                    ),
                  ),
                  const SizedBox(width: 50),
                ],
              ),

              // Horizontal Line
              Container(
                height: 1,
                width: double.infinity,
                color: trackerLineColor,
                margin: const EdgeInsets.symmetric(vertical: 10),
              ),
            ],
          ),
        ),

        // Label and Vertical Tick Mark Alignment
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Center Vertical Tick Mark
            Container(
              width: 3,
              height: 30,
              color: trackerLineColor,
              margin: const EdgeInsets.only(right: 8),
            ),
            // Label
            Text(
              label,
              style: const TextStyle(fontSize: 18, color: trackerTextColor),
            ),
          ],
        ),
      ],
    );
  }
}