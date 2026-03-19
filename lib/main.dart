import 'package:flutter/material.dart';
import 'landing_screen.dart';

void main() {
  runApp(const FertilizerApp());
}

class FertilizerApp extends StatelessWidget {
  const FertilizerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Fertilizer App',
      debugShowCheckedModeBanner: false, // removes the debug banner
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.green.shade50,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LandingScreen(),
    );
  }
}