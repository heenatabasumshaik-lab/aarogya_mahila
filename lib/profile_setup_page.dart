// File: profile_setup_page.dart (Now contains the entire multi-step flow)

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart'; // For the iOS-style number picker
import 'package:shared_preferences/shared_preferences.dart';

// Pages
import 'home_page.dart' show HomePage;
import 'loading_page.dart' show LoadingPage; // Import the new LoadingPage

// Custom pink colors matching the aesthetic
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color lightPink = Color(0xFFF8BBD0);
const Color darkText = Color(0xFF4A148C);

// --- New Reusable Components ---

// Component for the main input screen structure
class _InputScaffold extends StatelessWidget {
  final Locale locale;
  final String titleEn;
  final String titleTe;
  final Widget inputWidget;
  final VoidCallback onNext;
  final IconData? icon;

  const _InputScaffold({
    required this.locale,
    required this.titleEn,
    required this.titleTe,
    required this.inputWidget,
    required this.onNext,
    this.icon,
  });

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Navigator.canPop(context)
            ? IconButton(
          icon: const Icon(Icons.arrow_back, color: darkText),
          onPressed: () => Navigator.of(context).pop(),
        )
            : null,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Section
            Row(
              children: [
                Text(
                  _localized(titleEn, titleTe),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: darkText,
                  ),
                ),
                const SizedBox(width: 10),
                Icon(icon ?? Icons.help_outline, color: primaryPink, size: 30),
              ],
            ),
            Text(
              _localized("To personalize your plan", "మీ ప్రణాళికను వ్యక్తిగతీకరించడానికి"),
              style: TextStyle(
                fontSize: 16,
                color: darkText.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 80),

            // Input Widget (Name Field or Picker)
            Expanded(child: Center(child: inputWidget)),
            const SizedBox(height: 80),

            // Next Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: onNext,
                style: ElevatedButton.styleFrom(
                  backgroundColor: gradientEnd,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  _localized('NEXT', 'తరువాత'),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Component for the Number Picker (as seen in reference images)
class _NumberPicker extends StatefulWidget {
  final int min;
  final int max;
  final int initialValue;
  final ValueChanged<int> onValueChange;
  final String unit;

  const _NumberPicker({
    required this.min,
    required this.max,
    required this.initialValue,
    required this.onValueChange,
    required this.unit,
  });

  @override
  State<_NumberPicker> createState() => _NumberPickerState();
}

class _NumberPickerState extends State<_NumberPicker> {
  late FixedExtentScrollController _scrollController;
  late int _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.initialValue;
    // Set initial scroll position to the initial value
    _scrollController = FixedExtentScrollController(
      initialItem: widget.initialValue - widget.min,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 150,
          height: 200,
          child: CupertinoPicker.builder(
            scrollController: _scrollController,
            itemExtent: 60,
            onSelectedItemChanged: (index) {
              final newValue = widget.min + index;
              setState(() {
                _selectedValue = newValue;
              });
              widget.onValueChange(newValue);
            },
            childCount: widget.max - widget.min + 1,
            itemBuilder: (context, index) {
              final number = widget.min + index;
              return Center(
                child: Text(
                  '$number',
                  style: TextStyle(
                    fontSize: number == _selectedValue ? 50 : 36,
                    fontWeight: number == _selectedValue ? FontWeight.bold : FontWeight.w500,
                    color: number == _selectedValue ? darkText : Colors.grey.shade500,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Text(
          widget.unit,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: darkText,
          ),
        ),
      ],
    );
  }
}

// --- Multi-Step Profile Flow Pages ---

// 1. Name Input Page (The starting point)
class NameInputPage extends StatefulWidget {
  final Locale locale;
  final Function(Locale) onLanguageChange;

  const NameInputPage({super.key, required this.locale, required this.onLanguageChange});

  @override
  State<NameInputPage> createState() => _NameInputPageState();
}

class _NameInputPageState extends State<NameInputPage> {
  final TextEditingController _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _saveNameAndNavigate() async {
    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('name', _nameController.text.trim());

      if (context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AgeInputPage(locale: widget.locale, onLanguageChange: widget.onLanguageChange)),
        );
      }
    }
  }

  String _localized(String en, String te) {
    return widget.locale.languageCode == 'te' ? te : en;
  }

  @override
  Widget build(BuildContext context) {
    return _InputScaffold(
      locale: widget.locale,
      titleEn: "What is your name?",
      titleTe: "మీ పేరు ఏమిటి?",
      icon: Icons.person_pin,
      onNext: _saveNameAndNavigate,
      inputWidget: Form(
        key: _formKey,
        child: Container(
          width: 300,
          padding: const EdgeInsets.only(bottom: 16.0),
          child: TextFormField(
            controller: _nameController,
            style: const TextStyle(color: darkText, fontWeight: FontWeight.w500, fontSize: 20),
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              hintText: _localized("Enter Name", "పేరు నమోదు చేయండి"),
              hintStyle: const TextStyle(color: Colors.black54, fontSize: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(color: gradientEnd, width: 1.5),
              ),
              filled: true,
              fillColor: Colors.pink[50],
              contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) return _localized('Please enter your name', 'దయచేసి మీ పేరును నమోదు చేయండి');
              return null;
            },
          ),
        ),
      ),
    );
  }
}


// 2. Age Input Page
class AgeInputPage extends StatefulWidget {
  final Locale locale;
  final Function(Locale) onLanguageChange;

  const AgeInputPage({super.key, required this.locale, required this.onLanguageChange});

  @override
  State<AgeInputPage> createState() => _AgeInputPageState();
}

class _AgeInputPageState extends State<AgeInputPage> {
  int _selectedAge = 25; // Default age

  void _saveAgeAndNavigate() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('age', _selectedAge);

    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => HeightInputPage(locale: widget.locale, onLanguageChange: widget.onLanguageChange)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return _InputScaffold(
      locale: widget.locale,
      titleEn: "How old are you?",
      titleTe: "మీ వయస్సు ఎంత?",
      icon: Icons.cake,
      onNext: _saveAgeAndNavigate,
      inputWidget: _NumberPicker(
        min: 15,
        max: 99,
        initialValue: _selectedAge,
        onValueChange: (val) => _selectedAge = val,
        unit: 'Yrs',
      ),
    );
  }
}

// 3. Height Input Page
class HeightInputPage extends StatefulWidget {
  final Locale locale;
  final Function(Locale) onLanguageChange;

  const HeightInputPage({super.key, required this.locale, required this.onLanguageChange});

  @override
  State<HeightInputPage> createState() => _HeightInputPageState();
}

class _HeightInputPageState extends State<HeightInputPage> {
  int _selectedHeight = 165; // Default height in cm

  void _saveHeightAndNavigate() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('height', _selectedHeight.toDouble());

    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => WeightInputPage(locale: widget.locale, onLanguageChange: widget.onLanguageChange)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return _InputScaffold(
      locale: widget.locale,
      titleEn: "How tall are you?",
      titleTe: "మీ ఎత్తు ఎంత?",
      // FIX: Changed Icons.ruler_sharp to Icons.height due to potential compatibility issues
      icon: Icons.height,
      onNext: _saveHeightAndNavigate,
      inputWidget: _NumberPicker(
        min: 120,
        max: 220,
        initialValue: _selectedHeight,
        onValueChange: (val) => _selectedHeight = val,
        unit: 'cm',
      ),
    );
  }
}


// 4. Weight Input Page
class WeightInputPage extends StatefulWidget {
  final Locale locale;
  final Function(Locale) onLanguageChange;

  const WeightInputPage({super.key, required this.locale, required this.onLanguageChange});

  @override
  State<WeightInputPage> createState() => _WeightInputPageState();
}

class _WeightInputPageState extends State<WeightInputPage> {
  int _selectedWeight = 60; // Default weight in kg

  void _saveWeightAndNavigate() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('weight', _selectedWeight.toDouble());

    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ConditionInputPage(locale: widget.locale, onLanguageChange: widget.onLanguageChange)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return _InputScaffold(
      locale: widget.locale,
      titleEn: "What is your weight?",
      titleTe: "మీ బరువు ఎంత?",
      icon: Icons.monitor_weight,
      onNext: _saveWeightAndNavigate,
      inputWidget: _NumberPicker(
        min: 30,
        max: 150,
        initialValue: _selectedWeight,
        onValueChange: (val) => _selectedWeight = val,
        unit: 'kg',
      ),
    );
  }
}

// 5. Health Conditions Input Page (Final Step)
class ConditionInputPage extends StatefulWidget {
  final Locale locale;
  final Function(Locale) onLanguageChange;

  const ConditionInputPage({super.key, required this.locale, required this.onLanguageChange});

  @override
  State<ConditionInputPage> createState() => _ConditionInputPageState();
}

class _ConditionInputPageState extends State<ConditionInputPage> {
  bool _hasHeartDisease = false;
  bool _hasDiabetes = false;
  bool _hasPCOS = false;
  bool _isPregnant = false;
  bool _hasNone = true;

  String _localized(String en, String te) {
    return widget.locale.languageCode == 'te' ? te : en;
  }

  void _handleDiseaseToggle(String condition, bool? val) {
    setState(() {
      final isChecked = val ?? false;

      if (condition == 'Heart Disease') _hasHeartDisease = isChecked;
      else if (condition == 'Diabetes (Sugar)') _hasDiabetes = isChecked;
      else if (condition == 'PCOS') _hasPCOS = isChecked;
      else if (condition == 'Pregnant') _isPregnant = isChecked;
      else if (condition == 'None of the above') _hasNone = isChecked;

      if (condition == 'None of the above' && _hasNone) {
        _hasHeartDisease = _hasDiabetes = _hasPCOS = _isPregnant = false;
      } else if (condition != 'None of the above' && isChecked) {
        _hasNone = false;
      } else if (!_hasHeartDisease && !_hasDiabetes && !_hasPCOS && !_isPregnant) {
        _hasNone = true;
      }
    });
  }

  void _saveConditionsAndNavigate() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('hasHeartDisease', _hasHeartDisease);
    await prefs.setBool('hasDiabetes', _hasDiabetes);
    await prefs.setBool('hasPCOS', _hasPCOS);
    await prefs.setBool('isPregnant', _isPregnant);
    await prefs.setBool('hasNone', _hasNone);

    // Navigate to the new LoadingPage
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LoadingPage(
            locale: widget.locale,
            onLanguageChange: widget.onLanguageChange,
          ),
        ),
      );
    }
  }

  Widget _buildConditionItem(String titleEn, String titleTe, bool value, Function(bool?) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          // Custom Radio/Checkbox Style
          GestureDetector(
            onTap: () => onChanged(!value),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: value ? gradientEnd : Colors.white,
                border: Border.all(
                  color: value ? gradientEnd : Colors.grey.shade400,
                  width: 2.0,
                ),
              ),
              child: value ? const Center(child: Icon(Icons.check, size: 16, color: Colors.white)) : null,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              _localized(titleEn, titleTe),
              style: TextStyle(
                fontSize: 16,
                color: value ? darkText : Colors.black87,
                fontWeight: value ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: darkText),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Section
            const Text(
              'DO YOU HAVE ANY HEALTH CONDITIONS?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: darkText,
              ),
            ),
            Text(
              _localized("To personalize your plan", "మీ ప్రణాళికను వ్యక్తిగతీకరించడానికి"),
              style: TextStyle(
                fontSize: 16,
                color: darkText.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 40),

            // Health Conditions List
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(25.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildConditionItem('Heart Disease', 'గుండె జబ్బు', _hasHeartDisease, (val) => _handleDiseaseToggle('Heart Disease', val)),
                    _buildConditionItem('Diabetes (Sugar)', 'మధుమేహం (షుగర్)', _hasDiabetes, (val) => _handleDiseaseToggle('Diabetes (Sugar)', val)),
                    _buildConditionItem('PCOS (Polycystic Ovary Syndrome)', 'PCOS (పాలీసిస్టిక్ ఓవరీ సిండ్రోమ్)', _hasPCOS, (val) => _handleDiseaseToggle('PCOS', val)),
                    _buildConditionItem('Pregnant', 'గర్భిణి', _isPregnant, (val) => _handleDiseaseToggle('Pregnant', val)),
                    const Divider(height: 30),
                    _buildConditionItem('None of the above', 'పైవేవీ లేవు', _hasNone, (val) => _handleDiseaseToggle('None of the above', val)),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Icon(Icons.female, color: darkText, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          _localized('Woman', 'మహిళ'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: darkText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Save & Continue Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _saveConditionsAndNavigate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: gradientEnd,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  _localized('SAVE & CONTINUE', 'సేవ్ చేసి కొనసాగించండి'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}