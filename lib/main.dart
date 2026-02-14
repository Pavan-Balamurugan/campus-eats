import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const CampusEatsApp());
}

class CampusEatsApp extends StatelessWidget {
  const CampusEatsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CampusEats',
      theme: ThemeData(
        primaryColor: const Color(0xFFE65100),
        scaffoldBackgroundColor: const Color(0xFFFFF3E0),
        fontFamily: 'Roboto',
      ),
      home: const LoginScreen(),
    );
  }
}
