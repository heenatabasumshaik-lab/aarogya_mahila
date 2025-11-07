// File: loading_page.dart

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Pages
import 'home_page.dart'; // FIX: Importing all of home_page.dart now

// FIX: Custom colors defined locally or imported (Using local definition for safety)
const Color primaryPink = Color(0xFFF48FB1);
const Color darkText = Color(0xFF4A148C);
const Color gradientEnd = Color(0xFFC2185B);

class LoadingPage extends StatefulWidget {
  final Locale locale;
  final Function(Locale) onLanguageChange;

  const LoadingPage({super.key, required this.locale, required this.onLanguageChange});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _progressAnimation;
  int _displayProgress = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3), // Total time for "generation"
    );

    // Animate from 0 to 1 (0% to 100%)
    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller)
      ..addListener(() {
        setState(() {
          _displayProgress = (_progressAnimation.value * 100).toInt();
        });
      });

    // Start the animation
    _controller.forward();

    // Navigate after the animation completes
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _navigateToHome();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _localized(String en, String te) {
    return widget.locale.languageCode == 'te' ? te : en;
  }

  Future<void> _navigateToHome() async {
    final prefs = await SharedPreferences.getInstance();
    // Mark profile as completed just before navigating to home
    await prefs.setBool('profileCompleted', true);

    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          // FIX: HomePage is now properly imported
          builder: (context) => HomePage(
            locale: widget.locale,
            onLanguageChange: widget.onLanguageChange,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _localized("Generating the best plan for you", "మీ కోసం ఉత్తమ ప్రణాళికను రూపొందిస్తోంది"),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: darkText,
              ),
            ),
            const SizedBox(height: 80),
            SizedBox(
              width: 150,
              height: 150,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Circular Progress Indicator using the animated value
                  SizedBox(
                    width: 150,
                    height: 150,
                    child: CircularProgressIndicator(
                      value: _progressAnimation.value,
                      strokeWidth: 15,
                      valueColor: const AlwaysStoppedAnimation<Color>(gradientEnd),
                      backgroundColor: primaryPink.withOpacity(0.3),
                    ),
                  ),
                  // Progress Percentage Text
                  Text(
                    '$_displayProgress%',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: darkText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}