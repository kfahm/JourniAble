import 'package:flutter/material.dart';

import '../pages/main_page.dart';
import '../pages/login_page.dart';
import '../pages/login_form_page.dart';
// import '../pages/teacher_landing_page.dart';
import '../pages/teacher_landing_page_v2.dart';
import '../pages/student_landing_page.dart';
import '../pages/role_router.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case '/':
      return MaterialPageRoute(builder: (_) => const MainPage());

    case '/login':
      return MaterialPageRoute(builder: (_) => const LoginPage());

    case '/loginForm':
      // Optional: role hint passed from LoginPage
      final args = settings.arguments;
      final roleHint = (args is Map && args['role'] is String) ? args['role'] as String : null;

      return MaterialPageRoute(
        builder: (_) => LoginFormPage(roleHint: roleHint),
      );

    case '/role':
      return MaterialPageRoute(builder: (_) => const RoleRouter());


    case '/teacher':
      return MaterialPageRoute(builder: (_) => const TeacherLandingPageV2());

    case '/student':
      return MaterialPageRoute(builder: (_) => const StudentLandingPage());

    default:
      return MaterialPageRoute(
        builder: (_) => const Scaffold(
          body: Center(child: Text('Route not found')),
        ),
      );
  }
}
