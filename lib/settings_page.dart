// File: settings_page.dart

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// FIX: Updated import to use the new starting point of the profile flow
import 'profile_setup_page.dart' show NameInputPage;

// Custom colors based on your design
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class SettingsPage extends StatefulWidget {
  final Locale locale;
  final Function(Locale) onLanguageChange;

  const SettingsPage({super.key, required this.locale, required this.onLanguageChange});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _healthConditions = '';
  bool _mealReminderEnabled = true;
  bool _waterReminderEnabled = true;
  int _currentWaterGoal = 8; // Local state to display current goal

  static const String _dailyWaterGoalKey = 'dailyWaterGoal';

  @override
  void initState() {
    super.initState();
    _loadHealthConditions();
    _loadReminderSettings();
    _loadCurrentGoal(); // Load the current goal on init
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadHealthConditions();
  }

  // Helper to sync local goal state with storage
  Future<void> _loadCurrentGoal() async {
    final prefs = await SharedPreferences.getInstance();
    final goal = prefs.getInt(_dailyWaterGoalKey) ?? 8;
    if (mounted) {
      setState(() {
        _currentWaterGoal = goal;
      });
    }
  }

  String _localized(String en, String te) {
    return widget.locale.languageCode == 'te' ? te : en;
  }

  Future<void> _loadHealthConditions() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> conditions = [];

    final currentLangCode = widget.locale.languageCode;

    if (prefs.getBool('hasHeartDisease') ?? false) conditions.add(currentLangCode == 'te' ? 'గుండె జబ్బు' : 'Heart Disease');
    if (prefs.getBool('hasDiabetes') ?? false) conditions.add(currentLangCode == 'te' ? 'మధుమేహం' : 'Diabetes');
    if (prefs.getBool('hasPCOS') ?? false) conditions.add(currentLangCode == 'te' ? 'PCOS' : 'PCOS');
    if (prefs.getBool('isPregnant') ?? false) conditions.add(currentLangCode == 'te' ? 'గర్భిణి' : 'Pregnant');
    if (conditions.isEmpty) conditions.add(currentLangCode == 'te' ? 'ఏమీ లేదు' : 'None');

    if (mounted) {
      setState(() {
        _healthConditions = conditions.join(', ');
      });
    }
  }

  Future<void> _loadReminderSettings() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _mealReminderEnabled = prefs.getBool('mealReminderEnabled') ?? true;
        _waterReminderEnabled = prefs.getBool('waterReminderEnabled') ?? true;
      });
    }
  }

  Future<void> _handleReminderToggle(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
    if (mounted) {
      setState(() {
        if (key == 'mealReminderEnabled') {
          _mealReminderEnabled = value;
        } else if (key == 'waterReminderEnabled') {
          _waterReminderEnabled = value;
        }
      });
    }
  }

  Future<void> _saveLanguage(String code) async {
    widget.onLanguageChange(Locale(code));

    // Ensure the new locale is applied before reloading data
    await Future.delayed(const Duration(milliseconds: 10));
    _loadHealthConditions();
  }

  // Dialog to set the new water goal
  Future<void> _showGoalDialog() async {
    final TextEditingController controller = TextEditingController(text: _currentWaterGoal.toString());

    final result = await showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(_localized("Set Daily Water Goal", "రోజువారీ నీటి లక్ష్యాన్ని సెట్ చేయండి"), style: const TextStyle(color: darkText)),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            autofocus: true,
            decoration: InputDecoration(
              labelText: _localized("Glasses (e.g., 8, 10, 12)", "గ్లాసులు"),
              suffixText: _localized("glasses", "గ్లాసులు"),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: Text(_localized("Cancel", "రద్దు చేయండి"), style: const TextStyle(color: primaryPink))),
            ElevatedButton(
              onPressed: () {
                final goal = int.tryParse(controller.text);
                if (goal != null && goal > 0) {
                  Navigator.pop(context, goal);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: gradientEnd),
              child: Text(_localized("Save", "సేవ్ చేయండి")),
            ),
          ],
        );
      },
    );

    if (result != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_dailyWaterGoalKey, result);

      // Update local state and trigger full app rebuild for consistency
      await _loadCurrentGoal();
      widget.onLanguageChange(widget.locale);

      // Display confirmation
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_localized("Water goal set to $result glasses!", "$result గ్లాసులకు నీటి లక్ష్యం సెట్ చేయబడింది!"))),
        );
      }
    }
  }


  Widget _buildCardHeader(String titleEn, String titleTe) {
    return Padding(
      padding: const EdgeInsets.only(top: 25.0, bottom: 10.0, left: 10.0),
      child: Text(
        _localized(titleEn, titleTe),
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w900,
          color: darkText,
        ),
      ),
    );
  }

  Widget _buildCard({required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20.0),
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSettingTile({required String titleEn, required String titleTe, String? subtitleEn, String? subtitleTe, VoidCallback? onTap, Widget? trailing}) {
    return ListTile(
      visualDensity: VisualDensity.compact,
      title: Text(_localized(titleEn, titleTe), style: const TextStyle(color: darkText, fontWeight: FontWeight.w500)),
      subtitle: (subtitleEn != null)
          ? Text(_localized(subtitleEn, subtitleTe!), style: TextStyle(color: Colors.grey.shade600))
          : null,
      trailing: trailing,
      onTap: onTap,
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
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 100.0,
            backgroundColor: lightPinkBackground,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(bottom: 16, left: 20, right: 20),
              centerTitle: false,
              title: Text(
                _localized("Settings", "సెట్టింగ్‌లు"),
                style: const TextStyle(
                  color: darkText,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              background: const SizedBox(),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --- ACCOUNT ---
                      _buildCardHeader("Account", "ఖాతా"),
                      _buildCard(
                        children: [
                          _buildSettingTile(
                            titleEn: "Edit Profile Information",
                            titleTe: "ప్రొఫైల్ సమాచారాన్ని సవరించండి",
                            onTap: () {
                              // FIX 1/2: Changed ProfileSetupPage to NameInputPage
                              Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                  NameInputPage(locale: widget.locale, onLanguageChange: widget.onLanguageChange)
                              )).then((_) => _loadHealthConditions());
                            },
                          ),
                          // Change Password Placeholder REMOVED
                        ],
                      ),

                      // --- REMINDERS & NOTIFICATIONS ---
                      _buildCardHeader("Reminders & Notifications", "జ్ఞాపికలు & నోటిఫికేషన్‌లు"),
                      _buildCard(
                        children: [
                          _buildSettingTile(
                            titleEn: "Set Daily Water Goal",
                            titleTe: "రోజువారీ నీటి లక్ష్యాన్ని సెట్ చేయండి",
                            subtitleEn: "Current Goal: $_currentWaterGoal glasses",
                            subtitleTe: "ప్రస్తుత లక్ష్యం: $_currentWaterGoal గ్లాసులు",
                            onTap: _showGoalDialog, // OPEN NEW DIALOG
                          ),
                          _buildSettingTile(
                            titleEn: "Meal Reminders",
                            titleTe: "ఆహార జ్ఞాపికలు",
                            trailing: Switch(
                              value: _mealReminderEnabled,
                              onChanged: (val) => _handleReminderToggle('mealReminderEnabled', val),
                              activeColor: gradientEnd,
                            ),
                          ),
                          _buildSettingTile(
                            titleEn: "Water Reminders",
                            titleTe: "నీటి జ్ఞాపికలు",
                            trailing: Switch(
                              value: _waterReminderEnabled,
                              onChanged: (val) => _handleReminderToggle('waterReminderEnabled', val),
                              activeColor: gradientEnd,
                            ),
                          ),
                        ],
                      ),

                      // --- HEALTH & PREFERENCES ---
                      _buildCardHeader("Health & Preferences", "ఆరోగ్యం & ప్రాధాన్యతలు"),
                      _buildCard(
                        children: [
                          _buildSettingTile(
                            titleEn: "My Health Conditions",
                            titleTe: "నా ఆరోగ్య పరిస్థితులు",
                            subtitleEn: _healthConditions,
                            subtitleTe: _healthConditions,
                            onTap: () {
                              // FIX 2/2: Changed ProfileSetupPage to NameInputPage
                              Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                  NameInputPage(locale: widget.locale, onLanguageChange: widget.onLanguageChange)
                              )).then((_) => _loadHealthConditions());
                            },
                          ),

                          _buildSettingTile(
                            titleEn: "Language (English / తెలుగు)",
                            titleTe: "భాష (English / తెలుగు)",
                            trailing: Switch(
                              value: widget.locale.languageCode == 'te',
                              onChanged: (isTelugu) {
                                final newLang = isTelugu ? 'te' : 'en';
                                _saveLanguage(newLang);
                              },
                              activeColor: gradientEnd,
                            ),
                          ),
                        ],
                      ),

                      // Privacy Policy removed

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}