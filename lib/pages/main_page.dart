import 'package:flutter/material.dart';
import '../widgets/hover_button.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'lib/assets/images/main_bg.jpg',
            fit: BoxFit.cover,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Image.asset(
                  'lib/assets/images/JourniAble_maintext.png',
                  height: MediaQuery.of(context).size.height * 0.4,
                  fit: BoxFit.contain,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(50.0),
                child: HoverButton(
                  label: 'Start',
                  color: Colors.orangeAccent,
                  width: 175,
                  height: 100,
                  onTap: () => Navigator.pushNamed(context, '/login'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
