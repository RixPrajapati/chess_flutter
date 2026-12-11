
import 'package:flutter/material.dart';
import 'login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const _green = Color(0xFF245E49);

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Chess Logo
            Container(
              width: 100,
              height: 100,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFECEFED),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Text(
                '♞',
                style: TextStyle(
                  fontSize: 60,
                  color: _green,
                  height: 1,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // App Name
            const Text(
              'Chess Coach AI',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFF202522),
              ),
            ),

            const SizedBox(height: 8),

            // Subtitle
            const Text(
              'Learn. Analyze. Improve.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF46504B),
              ),
            ),

            const SizedBox(height: 35),

            // Loading Indicator
            const SizedBox(
              width: 25,
              height: 25,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: _green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
