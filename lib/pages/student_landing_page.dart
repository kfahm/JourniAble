import 'dart:math';

import 'package:flutter/material.dart';
import '../widgets/logout_button_image.dart';
import '../widgets/page_scaffold.dart';
import 'unity_page.dart';

class StudentLandingPage extends StatelessWidget {
  const StudentLandingPage({super.key});
  static const backgroundImage = 'lib/assets/images/plain_bg.png';

  void _handleModuleTap(BuildContext context, int moduleNumber) {
    if (moduleNumber == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const UnityPage(
            moduleName: 'Module 1',
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Module $moduleNumber is not available yet.'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      backgroundImage: backgroundImage,
      showBackButton: false,
      topLeftWidget: const LogoutButtonImage(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double moduleSize =
              min(constraints.maxWidth, constraints.maxHeight) * 0.5;
          final double moduleTitleSize =
              min(constraints.maxWidth, constraints.maxHeight) * 0.05;
          final double iconSize = constraints.maxWidth * 0.08;

          return Stack(
            children: [
              /// -------------------------------
              /// TOP RIGHT: Coins + Shop Icon
              /// -------------------------------
              Positioned(
                top: 10,
                right: 10,
                child: Row(
                  children: [
                    // Coin icon + number
                    Row(
                      children: [
                        Image.asset(
                          'lib/assets/images/coin_icon.png',
                          width: iconSize * 0.6,
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          "10",
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),

                    // Shop icon
                    GestureDetector(
                      onTap: () {
                        // TODO: Go to shop page
                      },
                      child: Image.asset(
                        'lib/assets/images/shop_icon.png',
                        width: iconSize,
                      ),
                    ),
                  ],
                ),
              ),

              /// -------------------------------
              /// BOTTOM RIGHT: Profile Icon
              /// -------------------------------
              Positioned(
                bottom: 10,
                right: 10,
                child: GestureDetector(
                  onTap: () {
                    // TODO: Go to profile page
                  },
                  child: Image.asset(
                    'lib/assets/images/profile_icon.png',
                    width: iconSize,
                  ),
                ),
              ),

              /// -------------------------------
              /// MAIN CONTENT: Horizontal Modules
              /// -------------------------------
              Center(
                child: SizedBox(
                  height: constraints.maxHeight * 0.65,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 60),
                    children: [
                      for (int i = 1; i <= 5; i++)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              /// Module Title
                              Text(
                                "Module $i",
                                style: TextStyle(
                                  fontFamily: 'KumarOne',
                                  fontSize: moduleTitleSize,
                                  fontWeight: FontWeight.w900,
                                  color: const Color(0xFFB6E6FF),
                                  shadows: const [
                                    Shadow(
                                      blurRadius: 8,
                                      color: Colors.black45,
                                      offset: Offset(2, 2),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 12),

                              /// Module Image
                              GestureDetector(
                                onTap: () => _handleModuleTap(context, i),
                                child: Container(
                                  width: moduleSize,
                                  height: moduleSize,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        'lib/assets/images/module_$i.png',
                                      ),
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}