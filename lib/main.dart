import 'package:flutter/material.dart';
import 'pages/home_screen.dart';

void main() {
  runApp(const TilawatiQuest());
}

class TilawatiQuest extends StatelessWidget {
  const TilawatiQuest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tilawati Quest',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
