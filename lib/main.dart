import 'package:flutter/material.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const CampusSafeApp());
}

class CampusSafeApp extends StatelessWidget {
  const CampusSafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Campus Safe',
      initialRoute: AppRoutes.login,
      routes: AppRoutes.routes,
    );
  }
}