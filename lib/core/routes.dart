import 'package:flutter/material.dart';
import '../pages/main_page.dart';
import '../pages/login_page.dart';
import '../pages/teacher_landing_page.dart';
// import '../pages/student_landing_page.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const MainPage(),
  '/login': (context) => const LoginPage(),
  '/teacher': (context) => const TeacherLandingPage(),
  // '/student': (context) => const StudentLandingPage(),
};
