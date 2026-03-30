import 'package:flutter/material.dart';
import 'core/routes.dart';
import 'core/theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
// import 'package:flutter_unity_widget/flutter_unity_widget.dart';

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
    );
  }
}
