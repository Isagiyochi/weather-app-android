import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool Location = false;
  bool notifications = true;

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      Location = prefs.getBool("darkMode") ?? false;
      notifications = prefs.getBool("notifications") ?? true;
    });
  }

  Future<void> updateSetting(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(key, value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("App Settings")),

      body: ListView(
        children: [
          SwitchListTile(
            title: const Text("Location"),
            value: Location,
            onChanged: (val) {
              setState(() => Location = val);
              updateSetting("Location", val);
            },
          ),

          SwitchListTile(
            title: const Text("Notifications"),
            value: notifications,
            onChanged: (val) {
              setState(() => notifications = val);
              updateSetting("notifications", val);
            },
          ),
        ],
      ),
    );
  }
}
