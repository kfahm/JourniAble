import 'package:flutter/material.dart';
import '../widgets/hover_button.dart';
import '../widgets/back_button_image.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('lib/assets/images/main_bg.jpg', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.3)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: BackButtonImage(onTap: () => Navigator.pop(context)),
                  ),
                  const Spacer(flex: 2),
                  const Text(
                    'Login as...',
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(flex: 2),
                  Row(
                    children: [
                      const Spacer(),
                      Column(
                        children: [
                          Image.asset('lib/assets/images/student.png', height: 200),
                          const SizedBox(height: 12),
                          HoverButton(
                            label: 'Student Login',
                            color: const Color(0xFF449EAE),
                            height: 60,
                            onTap: () => Navigator.pushNamed(context, '/student'),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Column(
                        children: [
                          Image.asset('lib/assets/images/teacher.png', height: 200),
                          const SizedBox(height: 12),
                          HoverButton(
                            label: 'Teacher Login',
                            color: const Color(0xFF449EAE),
                            height: 60,
                            onTap: () => Navigator.pushNamed(context, '/teacher'),
                          ),
                        ],
                      ),
                      const Spacer(),
                    ],
                  ),
                  const Spacer(flex: 3),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
