import 'package:flutter/material.dart';

class IncidentDetailScreen extends StatelessWidget {
  final String title;
  final String category;
  final String description;
  final String severity;
  final bool isVerifiedUser;

  const IncidentDetailScreen({
    super.key,
    required this.title,
    required this.category,
    required this.description,
    required this.severity,
    required this.isVerifiedUser,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Incident Details"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Title: $title",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            Text(
              "Category: $category",
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 10),

            Text(
              "Severity: $severity",
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 10),

            Text(
              "Description: $description",
              style: const TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 20),

            Text(
              isVerifiedUser
                  ? "User Trust Level: Verified User"
                  : "User Trust Level: Unverified User",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: isVerifiedUser ? Colors.green : Colors.red,
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Incident marked successfully"),
                    ),
                  );
                },
                child: const Text("Mark as Important"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
