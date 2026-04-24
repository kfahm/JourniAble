import 'package:flutter/material.dart';

import '../pages/main_page.dart';
import '../pages/login_page.dart';
import '../pages/login_form_page.dart';
// import '../pages/teacher_landing_page.dart';
import '../pages/teacher_landing_page_v2.dart';
import '../pages/student_landing_page.dart';
import '../pages/role_router.dart';
import '../pages/unity_page.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case '/':
      return MaterialPageRoute(builder: (_) => const MainPage());

    case '/login':
      return MaterialPageRoute(builder: (_) => const LoginPage());

    case '/loginForm':
      final args = settings.arguments;
      final roleHint =
          (args is Map && args['role'] is String) ? args['role'] as String : null;

      return MaterialPageRoute(
        builder: (_) => LoginFormPage(roleHint: roleHint),
      );

    case '/role':
      return MaterialPageRoute(builder: (_) => const RoleRouter());

    case '/teacher':
      return MaterialPageRoute(builder: (_) => const TeacherLandingPageV2());

    case '/student':
      return MaterialPageRoute(builder: (_) => const StudentLandingPage());

    case '/unity':
      final args = settings.arguments;
      final moduleName = (args is Map && args['moduleName'] is String)
          ? args['moduleName'] as String
          : 'Module 1';

      return MaterialPageRoute(
        builder: (_) => UnityPage(moduleName: moduleName),
      );

    default:
      return MaterialPageRoute(
        builder: (_) => const Scaffold(
          body: Center(child: Text('Route not found')),
        ),
      );
  }
}