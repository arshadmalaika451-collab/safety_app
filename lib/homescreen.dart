import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'safetymap.dart';
import 'sosemergency.dart';
import 'reportingscreen.dart';
import 'alertscreen.dart';
import 'ProfileScreen.dart';
import 'settingscreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSafetyAlertOn = false;
  Color sosColor = Colors.teal; // initial SOS color
  File? _selectedImage;

  void startSOSAlert() {
    setState(() {
      sosColor = Colors.redAccent;
    });
  }

  void stopSOSAlert() {
    setState(() {
      sosColor = Colors.teal;
      isSafetyAlertOn = true; // switch ON after emergency
    });
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final XFile? image =
    await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Safety Alerts switch
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Safety Alerts",
                    style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Switch(
                    value: isSafetyAlertOn,
                    onChanged: (val) {
                      setState(() {
                        isSafetyAlertOn = val;
                      });
                    },
                    activeColor: Colors.teal,
                    activeTrackColor: Colors.teal.shade200,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.0, // square tiles mobile friendly
                  children: [
                    _buildTile(
                      context,
                      icon: Icons.report,
                      label: "Report Incident",
                      color: Colors.teal,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => ReportIncident()),
                        );
                      },
                    ),
                    _buildTile(
                      context,
                      icon: Icons.notifications,
                      label: "Alerts",
                      color: Colors.teal,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AlertsScreen()),
                        );
                      },
                    ),
                    _buildTile(
                      context,
                      icon: FontAwesomeIcons.user,
                      label: "Profile",
                      color: Colors.teal,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const ProfileScreen()),
                        );
                      },
                    ),
                    _buildSOSTile(context),
                    _buildTile(
                      context,
                      icon: Icons.map,
                      label: "Safety Map",
                      color: Colors.teal,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SafetyMapScreen()),
                        );
                      },
                    ),
                    _buildTile(
                      context,
                      icon: FontAwesomeIcons.gear,
                      label: "Settings",
                      color: Colors.teal,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SettingsScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSOSTile(BuildContext context) {
    return InkWell(
      onTap: () {
        startSOSAlert();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SOSEmergencyScreen()),
        ).then((_) => stopSOSAlert());
      },
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          color: sosColor,
          borderRadius: BorderRadius.circular(15),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.warning,
              size: 40,
              color: Colors.white,
            ),
            SizedBox(height: 10),
            Text(
              "SOS",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTile(BuildContext context,
      {required IconData icon,
        required String label,
        required Color color,
        required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
