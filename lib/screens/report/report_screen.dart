import 'package:flutter/material.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> incidentTypes = [
      'Bullying',
      'Harassment',
      'Accident',
      'Medical Emergency',
      'Unsafe Facility',
      'Suspicious Activity',
      'Others',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Report Incident"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Submit a Safety Report",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Please provide the necessary information below.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Incident Type",
                border: OutlineInputBorder(),
              ),
              items: incidentTypes.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (value) {},
            ),

            const SizedBox(height: 20),

            TextField(
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: "Description",
                hintText: "Describe what happened...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.photo_camera),
              label: const Text("Upload Photo (Optional)"),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Report submitted (placeholder).",
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Submit Report",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}