import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const ChefKartApp());
}

class ChefKartApp extends StatelessWidget {
  const ChefKartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ChefKart Assignment',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(), // Starts the app at the Home Screen
    );
  }
}