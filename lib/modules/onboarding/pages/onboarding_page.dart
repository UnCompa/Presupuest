import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'OnBoardingPage',
          style: ShadTheme.of(context).textTheme.h1Large,
        ),
      ),
    );
  }
}
