import 'package:flutter/material.dart';

class HoverButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final Color color;
  final double? width;
  final double? height;
  final Color? hoverColor;
  final BorderRadiusGeometry borderRadius;
  final EdgeInsetsGeometry padding;

  const HoverButton({
    super.key,
    required this.label,
    required this.onTap,
    this.color = Colors.orangeAccent,
    this.width,
    this.height,
    this.hoverColor,
    this.borderRadius = const BorderRadius.all(Radius.circular(14)),
    this.padding = const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
  });

  @override
  State<HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<HoverButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bgColor = _isHovered
        ? (widget.hoverColor ?? widget.color.withOpacity(0.85))
        : widget.color;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            // 🔹 Dynamic text scaling: proportional to button height
            double fontSize = (widget.height ?? constraints.maxHeight) * 0.4;
            // Keep it within reasonable range
            // fontSize = fontSize.clamp(28, 40);

            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: widget.width,
              height: widget.height,
              padding: widget.padding,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: widget.borderRadius,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: _isHovered ? 12 : 8,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    widget.label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: fontSize,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
