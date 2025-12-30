import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "App Settings",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 20),
          SwitchListTile(
            title: const Text("Enable Notifications"),
            value: true,
            activeColor: Colors.teal,
            onChanged: (val) {
              // TODO: Handle notifications toggle
            },
          ),
          ListTile(
            leading: const Icon(Icons.palette, color: Colors.teal),
            title: const Text("Change Theme"),
            onTap: () {
              // TODO: Open theme selection
            },
          ),
          ListTile(
            leading: const Icon(Icons.account_circle, color: Colors.teal),
            title: const Text("Account Settings"),
            onTap: () {
              // TODO: Navigate to account settings
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.teal),
            title: const Text("Logout"),
            onTap: () {
              // TODO: Handle logout
              Navigator.pop(context); // example
            },
          ),
        ],
      ),
    );
  }
}
