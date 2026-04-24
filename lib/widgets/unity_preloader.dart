import 'package:flutter/material.dart';
import 'package:flutter_embed_unity/flutter_embed_unity.dart';

class UnityPreloader extends StatelessWidget {
  const UnityPreloader({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: true,
      child: Offstage(
        offstage: true,
        child: SizedBox(
          width: 1,
          height: 1,
          child: EmbedUnity(
            onMessageFromUnity: (String message) {
              debugPrint('From Unity preload: $message');
            },
          ),
        ),
      ),
    );
  }
}