import 'package:flutter/material.dart';
import 'Intro.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // Removed 'const' here
      home: Scaffold(
        body: Center(
          child: MyApp(), // Removed 'const' here
        ),
      ),
    );
  }
}

