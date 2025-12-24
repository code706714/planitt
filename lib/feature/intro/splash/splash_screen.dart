import 'package:flutter/material.dart';
import 'package:planit/feature/intro/onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState(); // ✅ لازم تكون هنا في الأول

    Future.delayed(const Duration(milliseconds: 1500), () {
      Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => OnboardingScreen()),
);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset(
          'assets/images/logo.jpeg',
          width: 402,
          height: 313,
        ),
      ),
    );
  }
}
