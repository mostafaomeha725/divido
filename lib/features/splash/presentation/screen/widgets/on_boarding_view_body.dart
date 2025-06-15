import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/splash/presentation/screen/widgets/onboarding_page.dart';
import 'package:divido/features/splash/presentation/screen/widgets/page_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:divido/generated/l10n.dart';

class OnBoardingViewBody extends StatelessWidget {
  final PageController pageController = PageController();

  OnBoardingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Stack(
          children: [
            PageView(
              controller: pageController,
              reverse: true,
              children: [
                OnboardingPage(
                  "",
                  issubtitle: false,
                  image: Assets.onboardingOne,
                  title: S.of(context).ownRealEstateTitle,
                ),
                OnboardingPage(
                  S.of(context).justTapSubtitle,
                  image: Assets.onboardingTwo,
                  title: S.of(context).noBanksTitle,
                ),
                OnboardingPage(
                  S.of(context).investLowEntrySubtitle,
                  image: Assets.onboardingThree,
                  title: S.of(context).startWith25kTitle,
                ),
                OnboardingPage(
                  S.of(context).earnRentalSubtitle,
                  image: Assets.onboardingFour,
                  title: S.of(context).trackReturnsTitle,
                ),
                OnboardingPage(
                  S.of(context).trustedByExpertsSubtitle,
                  image: Assets.onboardingFive,
                  title: S.of(context).buildWealthTitle,
                ),
              ],
            ),
            PageIndicator(pageController: pageController),
            Positioned(
              bottom: 60.h,
              left: 20.w,
              right: 20.w,
              child: Column(
                children: [
                  AppButton(
                    text: S.of(context).signUp,
                    textSize: 18.sp,
                    textWeight: FontWeight.w500,
                    color: const Color(0xffFF7000),
                    onPressed: () {},
                  ),
                  SizedBox(height: 16.h),
                  AppButton(
                    text: S.of(context).login,
                    textSize: 20.sp,
                    textWeight: FontWeight.w500,
                    textColor: Colors.black,
                    color: const Color.fromARGB(255, 179, 175, 175),
                    onPressed: () {},
                  ),
                  SizedBox(height: 24.h),
                  AppText(
                    S.of(context).continueAsGuest,
                    alignment: AlignmentDirectional.center,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
