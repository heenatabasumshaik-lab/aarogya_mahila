// File: schemes_list_page.dart

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Import for opening links

// Import color constants
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);

class SchemesListPage extends StatelessWidget {
  final Locale locale;
  final List<Map<String, dynamic>> schemes;

  const SchemesListPage({
    super.key,
    required this.locale,
    required this.schemes,
  });

  String _localized(String en, String te) {
    return locale.languageCode == 'te' ? te : en;
  }

  // Helper function to extract and translate the detail key/value pairs
  List<Widget> _buildDetailWidgets(Map<String, String> details) {
    final bool isTelugu = locale.languageCode == 'te';
    List<Widget> detailWidgets = [];

    // Iterate over all keys in the detail map. We only check for keys ending in 'En'
    details.forEach((key, value) {
      if (key.endsWith('En')) {
        final baseKey = key.substring(0, key.length - 2); // e.g., "Focus"
        final teKey = baseKey + 'Te'; // e.g., "FocusTe"

        // Use the baseKey for the label (e.g., "Focus")
        final String localizedLabel = _localized(baseKey, baseKey);

        // Get the localized value
        final localizedValue = isTelugu ? (details[teKey] ?? value) : value;

        detailWidgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // Display the key bolded (e.g., "Focus:")
                  localizedLabel + ':',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: darkText, fontSize: 16),
                ),
                Text(
                  localizedValue,
                  style: TextStyle(color: darkText.withOpacity(0.8), fontSize: 15),
                ),
              ],
            ),
          ),
        );
      }
    });
    return detailWidgets;
  }

  // NEW HELPER: Function to launch URL safely
  Future<void> _launchURL(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_localized("Could not open application link.", "దరఖాస్తు లింక్‌ను తెరవలేకపోయింది."))),
      );
    }
  }

  void _showDetailsDialog(BuildContext context, String titleEn, String titleTe, Map<String, String> details) {
    // Check if the Apply Link exists in the details map (using its English key)
    final String? applyLink = details['ApplyLinkEn'];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text(_localized(titleEn, titleTe), style: const TextStyle(color: darkText)),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildDetailWidgets(details),
            ),
          ),
          actions: [
            // APPLY BUTTON (Conditionally shown if link exists)
            if (applyLink != null)
              ElevatedButton.icon(
                onPressed: () => _launchURL(context, applyLink),
                icon: const Icon(Icons.open_in_new),
                label: Text(_localized("Apply Now", "ఇప్పుడే దరఖాస్తు చేయండి")),
                style: ElevatedButton.styleFrom(
                  backgroundColor: gradientEnd,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(_localized("Close", "మూసివేయి"), style: const TextStyle(color: primaryPink)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _localized("Nutrition Schemes", "పోషణ పథకాలు"),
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
          padding: const EdgeInsets.all(16),
          children: schemes.map((scheme) {
            return _buildSchemeCard(
              context: context,
              titleEn: scheme['titleEn']!,
              titleTe: scheme['titleTe']!,
              subtitleEn: scheme['subtitleEn']!,
              subtitleTe: scheme['subtitleTe']!,
              icon: scheme['icon'] as IconData,
              details: scheme['details'] as Map<String, String>,
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildSchemeCard({
    required BuildContext context,
    required String titleEn,
    required String titleTe,
    required String subtitleEn,
    required String subtitleTe,
    required IconData icon,
    required Map<String, String> details,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(15),
        onTap: () => _showDetailsDialog(context, titleEn, titleTe, details),
        child: ListTile(
          contentPadding: const EdgeInsets.all(12),
          leading: Icon(icon, color: gradientEnd, size: 32),
          title: Text(
            _localized(titleEn, titleTe),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: darkText),
          ),
          subtitle: Text(
            _localized(subtitleEn, subtitleTe),
            style: TextStyle(fontSize: 14, color: darkText.withOpacity(0.7)),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: primaryPink),
        ),
      ),
    );
  }
}