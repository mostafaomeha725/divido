import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/features/splash/presentation/screen/widgets/onboarding_page.dart';
import 'package:divido/features/splash/presentation/screen/widgets/page_indicator.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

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
                  title: S().ownRealEstateTitle,
                ),
                OnboardingPage(
                  S().justTapSubtitle,
                  image: Assets.onboardingTwo,
                  title: S().noBanksTitle,
                ),
                OnboardingPage(
                  S().investLowEntrySubtitle,
                  image: Assets.onboardingThree,
                  title: S().startWith25kTitle,
                ),
                OnboardingPage(
                  S.of(context).earnRentalSubtitle,
                  image: Assets.onboardingFour,
                  title: S.of(context).trackReturnsTitle,
                ),
                OnboardingPage(
                  S().trustedByExpertsSubtitle,
                  image: Assets.onboardingFive,
                  title: S().buildWealthTitle,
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
                    onPressed: () {
                      GoRouter.of(
                        context,
                      ).push(Routes.registerScreen);
                    },
                  ),
                  SizedBox(height: 16.h),
                  AppButton(
                    text: S.of(context).login,
                    textSize: 20.sp,
                    textWeight: FontWeight.w500,
                    textColor: Colors.black,
                    color: const Color.fromARGB(255, 179, 175, 175),
                    onPressed: () {
                      GoRouter.of(context).push(Routes.loginScreen);
                    },
                  ),
                  SizedBox(height: 24.h),

                  // AppText(
                  //   S.of(context).continueAsGuest,
                  //   alignment: AlignmentDirectional.center,
                  //   style: TextStyle(
                  //     fontSize: 14.sp,
                  //     fontWeight: FontWeight.w400,
                  //     decoration: TextDecoration.underline,
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
