import 'package:flutter/material.dart';

class MyReportsScreen extends StatelessWidget {
  const MyReportsScreen({super.key});

  Widget reportCard({
    required String title,
    required String date,
    required String status,
    required Color statusColor,
  }) {
    return Card(
      elevation: 3,
      child: ListTile(
        leading: const Icon(
          Icons.description,
          color: Colors.blue,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(date),
        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            color: statusColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget safetyTip(String tip) {
    return Card(
      child: ListTile(
        leading: const Icon(
          Icons.tips_and_updates,
          color: Colors.orange,
        ),
        title: Text(tip),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Reports"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Submitted Reports",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            reportCard(
              title: "Bullying Incident",
              date: "July 25, 2026",
              status: "Pending",
              statusColor: Colors.orange,
            ),

            reportCard(
              title: "Unsafe Facility",
              date: "July 22, 2026",
              status: "Under Review",
              statusColor: Colors.blue,
            ),

            reportCard(
              title: "Medical Emergency",
              date: "July 18, 2026",
              status: "Resolved",
              statusColor: Colors.green,
            ),

            const SizedBox(height: 30),

            const Text(
              "Campus Safety Tips",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            safetyTip(
              "Report suspicious activities immediately.",
            ),

            safetyTip(
              "Keep emergency contact numbers accessible.",
            ),

            safetyTip(
              "Follow evacuation procedures during emergencies.",
            ),

            safetyTip(
              "Stay calm and seek assistance from school personnel.",
            ),
          ],
        ),
      ),
    );
  }
}