import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/user_service.dart';
import 'student_landing_page.dart';
import 'teacher_landing_page_v2.dart';

class RoleRouter extends StatelessWidget {
  const RoleRouter({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final users = UserService();

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("Not logged in")),
      );
    }

    return FutureBuilder<Map<String, dynamic>?>(
      future: users.getUserProfile(user.uid),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snap.hasError) {
          return Scaffold(
            body: Center(
              child: Text("Error: ${snap.error}"),
            ),
          );
        }

        final data = snap.data;

        if (data == null) {
          return const Scaffold(
            body: Center(child: Text("User profile missing")),
          );
        }

        final role = data['role'] ?? 'student';

        switch (role) {
          case 'teacher':
            return const TeacherLandingPageV2();

          case 'developer':
            return const TeacherLandingPageV2();

          default:
            return const StudentLandingPage();
        }
      },
    );
  }
}
