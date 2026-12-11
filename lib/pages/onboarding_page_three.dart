import 'package:flutter/material.dart';

import 'login_page.dart';
import 'onboarding_layout.dart';

class OnboardingPageThree extends StatelessWidget {
  const OnboardingPageThree({super.key});

  void _skipToLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      title: 'Build Your Chess Skills',
      description: 'Practice consistently and track your progress as you become a better player.',
      currentPage: 2,
      buttonText: 'Get Started',
      onNext: () => _skipToLogin(context),
      onSkip: () => _skipToLogin(context),
    );
  }
}
