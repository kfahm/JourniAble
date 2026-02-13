import 'package:flutter/material.dart';
import '../widgets/hover_button.dart';
import '../widgets/page_scaffold.dart';
import '../widgets/logout_button_image.dart';

class TeacherLandingPage extends StatelessWidget {
  const TeacherLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      showBackButton: false, 
      topLeftWidget: const LogoutButtonImage(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double buttonWidth = constraints.maxWidth * 0.4;
          final double buttonHeight = constraints.maxHeight * 0.1;

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 50),

              // Status box
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.smart_toy_rounded, color: Colors.white, size: 32),
                    SizedBox(width: 12),
                    Text(
                      "No Bot connected",
                      style: TextStyle(
                        fontSize: 26,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            blurRadius: 8,
                            color: Colors.black45,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: constraints.maxHeight * 0.06),

              HoverButton(
                label: "Connect a JourniAble Bot",
                width: buttonWidth,
                height: buttonHeight,
                onTap: () {},
              ),

              SizedBox(height: constraints.maxHeight * 0.03),

              HoverButton(
                label: "Scan play area",
                width: buttonWidth,
                height: buttonHeight,
                color: const Color(0xFF449EAE),
                onTap: () {},
              ),

              SizedBox(height: constraints.maxHeight * 0.03),

              HoverButton(
                label: "Settings",
                width: buttonWidth,
                height: buttonHeight,
                onTap: () {},
              ),

              SizedBox(height: constraints.maxHeight * 0.03),

              HoverButton(
                label: "Help",
                width: buttonWidth,
                height: buttonHeight,
                color: const Color(0xFF449EAE),
                onTap: () {},
              ),
            ],
          );
        },
      ),
    );
  }
}
