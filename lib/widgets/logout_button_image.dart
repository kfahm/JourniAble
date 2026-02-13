import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LogoutButtonImage extends StatelessWidget {
  final double size;

  const LogoutButtonImage({
    super.key,
    this.size = 64,
  });

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    if (context.mounted) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/',
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: GestureDetector(
        onTap: () => _logout(context),
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Image.asset(
            'lib/assets/images/logout.png',
            width: size,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
