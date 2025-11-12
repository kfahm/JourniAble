import 'package:flutter/material.dart';

class BackButtonImage extends StatelessWidget {
  final VoidCallback onTap;
  final double size;

  const BackButtonImage({
    super.key,
    required this.onTap,
    this.size = 70,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: GestureDetector(
        onTap: onTap,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Image.asset(
            'lib/assets/images/backbutton.png',
            width: 100,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}