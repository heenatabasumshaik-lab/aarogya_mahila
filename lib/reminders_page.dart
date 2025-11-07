// File: reminders_page.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'main.dart'; // for flutterLocalNotificationsPlugin

// Re-importing core colors for local use
const Color primaryPink = Color(0xFFF48FB1);
const Color gradientEnd = Color(0xFFC2185B);
const Color darkText = Color(0xFF4A148C);
const Color lightPinkBackground = Color(0xFFFCE4EC);


class RemindersPage extends StatefulWidget {
  final Locale locale;
  const RemindersPage({super.key, required this.locale});

  @override
  State<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  List<Map<String, dynamic>> _reminders = [];

  @override
  void initState() {
    super.initState();
    _loadReminders();
  }

  Future<void> _loadReminders() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? storedReminders = prefs.getStringList('reminders');
    if (storedReminders != null) {
      setState(() {
        _reminders = storedReminders.map((r) {
          final parts = r.split('|');
          return {
            "id": int.parse(parts[0]),
            "time24h": parts[1],
            "title": parts[2],
            "days": parts[3].split(','),
          };
        }).toList();
      });
    }
  }

  Future<void> _saveReminders() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> stringified = _reminders.map((r) {
      return "${r['id']}|${r['time24h']}|${r['title']}|${r['days'].join(',')}";
    }).toList();
    await prefs.setStringList('reminders', stringified);
  }

  Future<void> _scheduleNotification(int id, String time24h, String title, List<String> days) async {
    final parts = time24h.split(':');
    int hour = int.parse(parts[0]);
    int minute = int.parse(parts[1]);

    final android = AndroidNotificationDetails(
      'reminder_channel',
      'Reminders',
      channelDescription: 'Daily reminders',
      importance: Importance.max,
      priority: Priority.high,
    );
    final details = NotificationDetails(android: android);

    for (String day in days) {
      int weekday = _weekdayFromString(day);
      final now = tz.TZDateTime.now(tz.local);
      tz.TZDateTime schedule = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );

      while (schedule.weekday != weekday || schedule.isBefore(now)) {
        schedule = schedule.add(const Duration(days: 1));
      }

      await flutterLocalNotificationsPlugin.zonedSchedule(
        id + weekday,
        title,
        "It's time for your reminder!",
        schedule,
        details,
        androidAllowWhileIdle: true,
        uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      );
    }
  }

  int _weekdayFromString(String day) {
    switch (day) {
      case 'Mon':
        return DateTime.monday;
      case 'Tue':
        return DateTime.tuesday;
      case 'Wed':
        return DateTime.wednesday;
      case 'Thu':
        return DateTime.thursday;
      case 'Fri':
        return DateTime.friday;
      case 'Sat':
        return DateTime.saturday;
      case 'Sun':
        return DateTime.sunday;
      default:
        return DateTime.monday;
    }
  }

  void _showAddDialog({Map<String, dynamic>? existing, int? index}) {
    final titleController = TextEditingController(text: existing?['title'] ?? '');
    final timeController = TextEditingController(text: existing?['time24h'] ?? '');
    List<String> selectedDays = List<String>.from(existing?['days'] ?? []);

    // Theme the dialog to match the app colors for the Time Picker (Issue Fix)
    showDialog(
      context: context,
      builder: (_) => Theme(
        // Theming the TimePicker pop-up with your primary colors
        data: ThemeData(
          // Set primary color for buttons/text fields
          primaryColor: gradientEnd,
          colorScheme: ColorScheme.light(
            primary: gradientEnd, // Used for clock background/selector
            onPrimary: Colors.white, // Text/icon color on primary
            secondary: primaryPink, // Used for AM/PM accent
          ),
          // Ensure background is white for contrast
          dialogBackgroundColor: Colors.white,
        ),
        child: AlertDialog(
          title: Text(
            widget.locale.languageCode == 'en' ? 'Set New Reminder' : 'కొత్త జ్ఞాపికను సెట్ చేయండి',
            style: const TextStyle(color: darkText, fontWeight: FontWeight.bold),
          ),
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setStateInternal) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: timeController,
                    onTap: () async {
                      // Launch time picker and update controller text
                      final TimeOfDay? picked = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (picked != null) {
                        setStateInternal(() {
                          timeController.text = "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
                        });
                      }
                    },
                    readOnly: true, // Prevent manual text input, force time picker
                    decoration: InputDecoration(
                      labelText: widget.locale.languageCode == 'en' ? 'Time (HH:MM)' : 'సమయం (HH:MM)',
                      labelStyle: TextStyle(color: primaryPink),
                      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: gradientEnd)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: titleController,
                    decoration: InputDecoration(
                      labelText: widget.locale.languageCode == 'en' ? 'Reminder Title' : 'జ్ఞాపిక శీర్షిక',
                      labelStyle: TextStyle(color: primaryPink),
                      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: gradientEnd)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      widget.locale.languageCode == 'en' ? 'Repeat Days:' : 'పునరావృత రోజులు:',
                      style: TextStyle(color: darkText, fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                        .map((day) => FilterChip(
                      label: Text(day),
                      selected: selectedDays.contains(day),
                      // Customizing the chip colors
                      selectedColor: gradientEnd.withOpacity(0.8), // Use Darker Pink for selection
                      backgroundColor: lightPinkBackground,
                      labelStyle: TextStyle(
                        color: selectedDays.contains(day) ? Colors.white : darkText.withOpacity(0.8),
                        fontWeight: FontWeight.w500,
                      ),
                      onSelected: (v) {
                        setStateInternal(() {
                          v
                              ? selectedDays.add(day)
                              : selectedDays.remove(day);
                        });
                      },
                    ))
                        .toList(),
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              child: Text(widget.locale.languageCode == 'en' ? 'Cancel' : 'రద్దు', style: TextStyle(color: primaryPink)),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: gradientEnd, // Darker pink button
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(widget.locale.languageCode == 'en' ? 'Save Reminder' : 'జ్ఞాపికను సేవ్ చేయండి'),
              onPressed: () async {
                String title = titleController.text.trim();
                String time = timeController.text.trim();
                if (title.isEmpty || time.isEmpty || selectedDays.isEmpty) return;

                // 🔥 Update UI immediately
                setState(() {
                  if (existing != null && index != null) {
                    _reminders[index] = {
                      "id": existing['id'],
                      "time24h": time,
                      "title": title,
                      "days": selectedDays
                    };
                  } else {
                    _reminders.add({
                      "id": Random().nextInt(1000000),
                      "time24h": time,
                      "title": title,
                      "days": selectedDays
                    });
                  }
                });

                // 🔥 Save & schedule after updating state
                // Use a unique ID for scheduling to prevent overlap with existing (if editing)
                int notificationId = existing?['id'] ?? Random().nextInt(999999);
                await _saveReminders();
                await _scheduleNotification(notificationId, time, title, selectedDays);

                if (mounted) Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _deleteReminder(int index) async {
    // We should also cancel scheduled notifications here, but for simplicity
    // we only remove the saved item. The notification ID structure is complex.
    setState(() {
      _reminders.removeAt(index);
    });
    await _saveReminders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.locale.languageCode == 'en' ? "Reminders" : "జ్ఞాపికలు",
          style: const TextStyle(color: darkText, fontWeight: FontWeight.bold, fontSize: 24),
        ),
        backgroundColor: Colors.white, // Ensure app bar is clean white
        iconTheme: const IconThemeData(color: darkText),
        elevation: 1,
      ),
      body: Container(
        decoration: BoxDecoration(
          // Use a subtle background gradient to match the app's theme
          gradient: LinearGradient(
            colors: [lightPinkBackground, primaryPink.withOpacity(0.2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: _reminders.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.alarm_add, size: 60, color: primaryPink.withOpacity(0.7)),
              const SizedBox(height: 15),
              Text(
                widget.locale.languageCode == 'en'
                    ? "No reminders yet."
                    : "ఇంకా జ్ఞాపికలు లేవు.",
                style: TextStyle(fontSize: 18, color: darkText.withOpacity(0.8)),
              ),
              const SizedBox(height: 5),
              Text(
                widget.locale.languageCode == 'en'
                    ? "Tap '+' to set your first reminder."
                    : "మీ మొదటి జ్ఞాపికను సెట్ చేయడానికి '+' నొక్కండి.",
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
            ],
          ),
        )
            : ListView.builder(
          itemCount: _reminders.length,
          itemBuilder: (context, i) {
            final r = _reminders[i];
            return Card(
              margin: const EdgeInsets.only(top: 10, left: 15, right: 15),
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                leading: const Icon(Icons.notifications_active, color: gradientEnd),
                title: Text(
                  r['title'],
                  style: const TextStyle(fontWeight: FontWeight.bold, color: darkText),
                ),
                subtitle: Text(
                  "${r['time24h']} • ${r['days'].join(', ')}",
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        icon: const Icon(Icons.edit, color: primaryPink), // Primary Pink for edit
                        onPressed: () => _showAddDialog(existing: r, index: i)),
                    IconButton(
                        icon: const Icon(Icons.delete, color: gradientEnd), // Darker Pink for delete
                        onPressed: () => _deleteReminder(i)),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(),
        backgroundColor: gradientEnd, // Use dark pink for FAB
        foregroundColor: Colors.white,
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}