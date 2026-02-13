import 'package:flutter/material.dart';
import 'back_button_image.dart';

/// A common layout wrapper for all JourniAble pages.
/// It ensures consistent padding, background, and optional back button.
class PageScaffold extends StatelessWidget {
  final Widget child;
  final bool showBackButton;
  final VoidCallback? onBack;
  final String? backgroundImage;
  final Color? backgroundColor;
  final Color overlayColor;
  final Widget? topLeftWidget;

  const PageScaffold({
    super.key,
    required this.child,
    this.showBackButton = true,
    this.onBack,
    this.backgroundImage = 'lib/assets/images/main_bg.jpg',
    this.backgroundColor,
    this.overlayColor = const Color.fromRGBO(0, 0, 0, 0.3),
    this.topLeftWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          if (backgroundColor != null)
            Container(color: backgroundColor)
          else if (backgroundImage != null)
            Image.asset(
              backgroundImage!,
              fit: BoxFit.cover,
            ),

          // Dark overlay for readability
          Container(color: overlayColor),

          // Page content area
          SafeArea(
            // child: Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Stack(
                children: [
                  
                  // Top-left action (Back / Logout / Custom)
                  if (topLeftWidget != null)
                    Row(
                      children: [
                        const SizedBox(width: 16),
                        Column(
                          children: [
                            const SizedBox(height: 20),
                            Align(
                              alignment: Alignment.topLeft,
                              child: topLeftWidget!,
                            ),
                          ],
                        )
                      ]
                    )
                  else if (showBackButton)
                    Align(
                      alignment: Alignment.topLeft,
                      child: BackButtonImage(
                        onTap: onBack ?? () => Navigator.pop(context),
                      ),
                    ),


                  // Main child content
                  Align(
                    alignment: Alignment.topCenter,
                    child: child,
                  ),
                ],
              ),
            ),
          // ),
        ],
      ),
    );
  }
}
