import 'package:flutter/material.dart';
import 'package:juicy_app/screen/Splash/splash_screen.dart';

void main() {
  runApp(const JuicyApp());
}

class JuicyApp extends StatelessWidget {
  const JuicyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JUICY',
      theme: ThemeData(
        primaryColor: const Color(0xFF1F77D0),
        scaffoldBackgroundColor: const Color(0xFFF5F8FF),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
