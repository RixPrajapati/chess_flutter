import 'package:flutter/material.dart';

import 'login_page.dart';
import 'onboarding_layout.dart';
import 'onboarding_page_two.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _skipToLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
    );
  }

  void _nextPage(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const OnboardingPageTwo()));
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      title: 'Play & Practice Chess',
      description: 'Play games on a clean 8×8 board and practice your moves at your own pace.',
      currentPage: 0,
      buttonText: 'Next',
      onNext: () => _nextPage(context),
      onSkip: () => _skipToLogin(context),
    );
  }
}
