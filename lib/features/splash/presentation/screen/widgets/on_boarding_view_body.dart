

import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/splash/presentation/screen/widgets/onboarding_page.dart';
import 'package:divido/features/splash/presentation/screen/widgets/page_indicator.dart';
import 'package:flutter/material.dart';


class OnBoardingViewBody extends StatelessWidget {
  final PageController pageController = PageController();

  OnBoardingViewBody({super.key});

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection: TextDirection.rtl, 
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Stack(
          children: [
            PageView(
              controller: pageController,
              reverse: true, 
              children: [
                OnboardingPage("",issubtitle: false ,image: Assets.onboardingone,title: 'Own Real Estate, One Share at a Time.',),
                OnboardingPage("Just tap, choose, and invest.",image: Assets.onboardingtwo,title: ' No banks. Minimal paperwork.',),
                OnboardingPage("Invest in real estate with a low entry point & exit anytime.",image: Assets.onboardingthree,title: 'Start with Just  25K EGP',),
                OnboardingPage("Earn rental income & your property share grows in value monthly.",image: Assets.onboardingfour,title: 'Track Your Monthly Returns',),
                OnboardingPage("Trusted by leading real estate experts & everyday investors building wealth.",image: Assets.onboardingfive,title: 'Let’s Build Wealth Together ',),
              ],
            ),
           PageIndicator(pageController: pageController),
            Positioned(
              bottom: 60,
              left: 20,
              right: 20,
              child: Column(children: [
             AppButton(text: 'Sign up',textSize: 18 ,textWeight: FontWeight.w500 ,color: Color(0xffFF7000),onPressed: () {
              
            },),
            SizedBox(height: 16,),
              AppButton(textColor: Colors.black, text: 'Login', textSize: 20 ,textWeight: FontWeight.w500,color: Color.fromARGB(255, 179, 175, 175),onPressed: () {
              
            },),
            SizedBox(height: 24,),
            AppText('Continue as guest',alignment: AlignmentDirectional.center,style: TextStyle(fontSize: 14,fontWeight: FontWeight.w400,    decoration: TextDecoration.underline, ),)
              ],)
            ),
          ],
        ),
      ),
    );
  }
}

