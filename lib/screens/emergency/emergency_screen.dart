import 'package:flutter/material.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  Widget contactCard(
    IconData icon,
    String office,
    String number,
    Color color,
  ) {
    return Card(
      elevation: 3,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          office,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(number),
        trailing: const Icon(Icons.phone),
      ),
    );
  }

  Widget emergencyProcedure(String title, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.red),
        title: Text(title),
        subtitle: const Text("Tap to view procedures (Coming Soon)"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency Help"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Emergency Contacts",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            contactCard(
              Icons.school,
              "Guidance Office",
              "(000) 111-1111",
              Colors.blue,
            ),

            contactCard(
              Icons.local_hospital,
              "School Clinic",
              "(000) 222-2222",
              Colors.green,
            ),

            contactCard(
              Icons.security,
              "Security Office",
              "(000) 333-3333",
              Colors.orange,
            ),

            contactCard(
              Icons.account_balance,
              "Principal's Office",
              "(000) 444-4444",
              Colors.purple,
            ),

            const SizedBox(height: 30),

            const Text(
              "Emergency Procedures",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            emergencyProcedure(
              "Fire Emergency",
              Icons.local_fire_department,
            ),

            emergencyProcedure(
              "Earthquake",
              Icons.public,
            ),

            emergencyProcedure(
              "Lockdown",
              Icons.lock,
            ),
          ],
        ),
      ),
    );
  }
}