import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';

// Notifications
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

// Pages - Using 'show' to resolve potential ambiguities
import 'home_page.dart'; // FIX: Importing all of home_page.dart now
import 'settings_page.dart' show SettingsPage;
import 'reminders_page.dart' show RemindersPage;
import 'awareness_page.dart';

// Profile Setup Imports (from profile_setup_page.dart)
import 'profile_setup_page.dart' show NameInputPage, AgeInputPage, HeightInputPage, WeightInputPage, ConditionInputPage;

// Loading Page Import
import 'loading_page.dart' show LoadingPage;

// FIX: Custom colors consolidated here (Previously in multiple files)
const Color primaryPink = Color(0xFFF48FB1);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);
const Color gradientEnd = Color(0xFFC2185B);


// Notification plugin (Assuming this is defined externally or globally as needed)
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

// ===================================================
// CRITICAL FIX: ENTRY POINT RESTORED
// ===================================================
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize timezone
  tz.initializeTimeZones();

  // Initialize notifications
  const AndroidInitializationSettings initializationSettingsAndroid =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initializationSettings =
  InitializationSettings(android: initializationSettingsAndroid);

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  runApp(const MyApp());
}
// ===================================================

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale('en');
  Key _appKey = UniqueKey();

  // Flag to manage initial navigation flow (to bypass splash screen on language change)
  bool _isInitialLaunch = true;

  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString('languageCode') ?? 'en';
    setState(() {
      _locale = Locale(langCode);
    });
  }

  void _changeLanguage(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('languageCode', locale.languageCode);

    setState(() {
      _locale = locale;
      // Change the key whenever the locale changes to force MaterialApp rebuild.
      _appKey = UniqueKey();
    });
  }

  // This function is crucial for determining the immediate widget state
  Widget _getInitialHome() {
    final prefs = SharedPreferences.getInstance();

    // Check if we are past the initial launch phase
    if (!_isInitialLaunch) {
      // FIX: HomePage is now properly imported
      return HomePage(locale: _locale, onLanguageChange: _changeLanguage);
    }

    // If it's the first build, show the Splash Screen
    return SplashScreen(
      locale: _locale,
      onLanguageChange: _changeLanguage,
      onSplashComplete: () async {
        // Callback executed by SplashScreen after its timer finishes
        final initialPrefs = await prefs;
        bool profileCompleted = initialPrefs.getBool('profileCompleted') ?? false;

        // Only set the initialLaunch flag to false if we land on HomePage
        if (profileCompleted && mounted) {
          setState(() {
            _isInitialLaunch = false;
          });
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      key: _appKey,
      title: "Aarogya Mahila",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: lightPinkBackground,
        useMaterial3: true,
      ),
      locale: _locale,
      home: _getInitialHome(),
      routes: {
        '/settings': (context) =>
            SettingsPage(locale: _locale, onLanguageChange: _changeLanguage),
        '/reminders': (context) => RemindersPage(locale: _locale),
        '/loading': (context) => LoadingPage(locale: _locale, onLanguageChange: _changeLanguage),
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  final Locale locale;
  final Function(Locale) onLanguageChange;
  final VoidCallback onSplashComplete;

  const SplashScreen({super.key, required this.locale, required this.onLanguageChange, required this.onSplashComplete});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 1500), () {
      _navigateNext();
    });
  }

  String _localized(String en, String te) {
    return widget.locale.languageCode == 'te' ? te : en;
  }

  Future<void> _navigateNext() async {
    if (_isNavigating || !mounted) return;
    _isNavigating = true;

    final prefs = await SharedPreferences.getInstance();
    bool profileCompleted = prefs.getBool('profileCompleted') ?? false;

    widget.onSplashComplete();

    if (profileCompleted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          // FIX: HomePage is now properly imported
            builder: (_) => HomePage(locale: widget.locale, onLanguageChange: widget.onLanguageChange)
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => NameInputPage(locale: widget.locale, onLanguageChange: widget.onLanguageChange)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [lightPinkBackground, primaryPink],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/logo.png',
              height: 100,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            Text(
              _localized("AAROGYA MAHILA", "ఆరోగ్య మహిళ"),
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                color: darkText,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _localized("Women Wellness & Awareness", "మహిళల ఆరోగ్యం & అవగాహన"),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: darkText.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 50),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(darkText),
            ),
          ],
        ),
      ),
    );
  }
}