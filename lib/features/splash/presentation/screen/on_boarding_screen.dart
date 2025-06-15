
import 'package:divido/features/splash/presentation/screen/widgets/Appbar_onboarding_Screen.dart';
import 'package:divido/features/splash/presentation/screen/widgets/on_boarding_view_body.dart';
import 'package:flutter/material.dart';


class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppbaronboardingScreen()
      ),
      body:  OnBoardingViewBody(),
    );
  }
}
