import 'package:flutter/material.dart';

import 'login_page.dart';
import 'onboarding_layout.dart';
import 'onboarding_page_three.dart';

class OnboardingPageTwo extends StatelessWidget {
  const OnboardingPageTwo({super.key});

  void _skipToLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginPage()),
    );
  }

  void _nextPage(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const OnboardingPageThree()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      title: 'Learn from Every Move',
      description: 'Review positions and understand the ideas behind stronger chess decisions.',
      currentPage: 1,
      buttonText: 'Next',
      onNext: () => _nextPage(context),
      onSkip: () => _skipToLogin(context),
    );
  }
}
