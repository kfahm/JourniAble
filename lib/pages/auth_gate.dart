import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'login_form_page.dart';
import 'role_router.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // While Firebase is checking current auth state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;

        // Not signed in
        if (user == null) {
          return const LoginFormPage();
        }

        // Signed in
        return const RoleRouter();
      },
    );
  }
}
