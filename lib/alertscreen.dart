import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> alerts = [
      {
        "title": "Fire Alert near Park Avenue",
        "time": "2 minutes ago",
        "status": "Open"
      },
      {
        "title": "Medical Emergency reported",
        "time": "10 minutes ago",
        "status": "Open"
      },
      {
        "title": "Suspicious Activity Alert",
        "time": "30 minutes ago",
        "status": "Resolved"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Recent Alerts"),
        backgroundColor: Colors.teal,
      ),
      backgroundColor: Colors.teal.shade50,
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: Icon(
                Icons.notification_important,
                color: alert["status"] == "Open" ? Colors.red : Colors.green,
                size: 40,
              ),
              title: Text(
                alert["title"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
              subtitle: Text("${alert["time"]} • Status: ${alert["status"]}"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                // TODO: Show alert details if needed
              },
            ),
          );
        },
      ),
    );
  }
}
