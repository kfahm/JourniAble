import 'package:flutter/material.dart';
import '../widgets/page_scaffold.dart';
import '../widgets/hover_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      onBack: () => Navigator.pop(context),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double imageHeight = constraints.maxHeight * 0.28;
          final double buttonHeight = constraints.maxHeight * 0.08;
          final double buttonWidth = constraints.maxWidth * 0.28;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: constraints.maxHeight * 0.10),

              const Text(
                "Login as...",
                style: TextStyle(
                  fontSize: 32,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      blurRadius: 8,
                      color: Colors.black54,
                      offset: Offset(2, 2),
                    )
                  ],
                ),
              ),

              SizedBox(height: constraints.maxHeight * 0.06),

              Row(
                children: [
                  const Spacer(),

                  /// STUDENT COLUMN
                  Column(
                    children: [
                      Image.asset(
                        'lib/assets/images/student.png',
                        height: imageHeight,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 12),
                      HoverButton(
                        label: "Student Login",
                        color: const Color(0xFF449EAE),
                        width: buttonWidth,
                        height: buttonHeight,
                        onTap: () => Navigator.pushNamed(context, '/loginForm', arguments: {'role': 'student'}),
                      ),
                    ],
                  ),

                  const Spacer(),

                  /// TEACHER COLUMN
                  Column(
                    children: [
                      Image.asset(
                        'lib/assets/images/teacher.png',
                        height: imageHeight,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 12),
                      HoverButton(
                        label: "Teacher Login",
                        color: const Color(0xFF449EAE),
                        width: buttonWidth,
                        height: buttonHeight,
                        onTap: () => Navigator.pushNamed(context, '/loginForm', arguments: {'role': 'teacher'}),
                      ),
                    ],
                  ),

                  const Spacer(),
                ],
              ),

              SizedBox(height: constraints.maxHeight * 0.15),
            ],
          );
        },
      ),
    );
  }
}
