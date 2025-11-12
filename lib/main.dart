import 'package:flutter/material.dart';
import 'core/routes.dart';
import 'core/theme.dart';
import 'pages/main_page.dart';

void main() {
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
      routes: appRoutes,
    );
  }
}
