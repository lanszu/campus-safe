import 'package:flutter/material.dart';

class SafetyResourcesScreen extends StatelessWidget {
  const SafetyResourcesScreen({super.key});

  Widget safetyCard(IconData icon, String title, String description) {
    return Card(
      elevation: 3,
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.blue,
          size: 35,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Safety Resources"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            safetyCard(
              Icons.local_fire_department,
              "Fire Safety",
              "Know evacuation routes and stay calm during emergencies.",
            ),

            safetyCard(
              Icons.public,
              "Earthquake Safety",
              "Drop, Cover, and Hold. Evacuate only when safe.",
            ),

            safetyCard(
              Icons.lock,
              "Lockdown Procedure",
              "Stay inside the classroom and follow school instructions.",
            ),

            safetyCard(
              Icons.medical_services,
              "First Aid",
              "Immediately report injuries to the school clinic.",
            ),
          ],
        ),
      ),
    );
  }
}