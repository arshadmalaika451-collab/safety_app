import 'package:flutter/material.dart';

class SOSEmergencyScreen extends StatefulWidget {
  const SOSEmergencyScreen({super.key});

  @override
  State<SOSEmergencyScreen> createState() => _SOSEmergencyScreenState();
}

class _SOSEmergencyScreenState extends State<SOSEmergencyScreen> {
  bool isAlarmOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SOS Emergency"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // SOS Button
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isAlarmOn = true; // Alarm trigger
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Emergency Alert Activated!"),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(
                    vertical: 20, horizontal: 50),
                shape: const CircleBorder(),
              ),
              child: const Icon(Icons.warning, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 30),

            // Visual Feedback
            isAlarmOn
                ? const Text(
              "ALERT ON!",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            )
                : const Text(
              "Press SOS button in emergency",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
