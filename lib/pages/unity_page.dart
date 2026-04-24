import 'package:flutter/material.dart';
import 'package:flutter_embed_unity/flutter_embed_unity.dart';
import '../widgets/back_button_image.dart';

class UnityPage extends StatelessWidget {
  final String moduleName;

  const UnityPage({
    super.key,
    required this.moduleName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Embeds Unity content in the background
          EmbedUnity(
            onMessageFromUnity: (String message) {
              debugPrint('From Unity: $message');
            },
          ),
          
          // Back button in the top-left corner
          SafeArea(
            child: BackButtonImage(
              onTap: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}