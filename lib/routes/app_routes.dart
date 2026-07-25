import 'package:flutter/material.dart';

import '../screens/login/login_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/report/report_screen.dart';
import '../screens/emergency/emergency_screen.dart';
import '../screens/reports/my_reports_screen.dart';
import '../screens/resources/safety_resources_screen.dart';

class AppRoutes {
  // Route Names
  static const String login = '/';
  static const String dashboard = '/dashboard';
  static const String report = '/report';
  static const String emergency = '/emergency';
  static const String resources = '/resources';
  static const String myReports = '/myReports';

  // Route Map
  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    dashboard: (context) => const DashboardScreen(),
    report: (context) => const ReportScreen(),
    emergency: (context) => const EmergencyScreen(),
    resources: (context) => const SafetyResourcesScreen(),
    myReports: (context) => const MyReportsScreen(),
  };
}