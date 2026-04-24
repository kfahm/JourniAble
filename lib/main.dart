import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/routes.dart';
import 'core/theme.dart';
import 'firebase_options.dart';
import 'widgets/unity_preloader.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JourniAble',
      theme: JourniAbleTheme.lightTheme,
      initialRoute: '/',
      onGenerateRoute: generateRoute,
      
      /// This wraps the entire app UI and injects a hidden Unity widget
      /// so Unity starts loading as soon as the app launches.
      builder: (context, child) {
        return Stack(
          children: [
            if (child != null) child,
            const UnityPreloader(),
          ],
        );
      },
    );
  }
}