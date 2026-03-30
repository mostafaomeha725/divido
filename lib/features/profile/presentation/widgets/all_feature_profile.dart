import 'dart:io';

import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/features/home/presentation/screens/main_navigation_screen.dart';
import 'package:divido/features/how_divido_works.dart';
import 'package:divido/features/profile/presentation/widgets/feature_profile.dart';
import 'package:divido/features/public_content/public_content_screen.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_review/in_app_review.dart';

class AllFeatureProfile extends StatelessWidget {
  AllFeatureProfile({super.key});
  final InAppReview inAppReview = InAppReview.instance;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: const Color(0xffF6F6F6),
          ),
          child: Column(
            children: [
              FeatureProfile(
                assetName: Assets.user,
                title: S.of(context).myAccount,
                onTap: () {
                  GoRouter.of(context).push(Routes.accountInfoScreen);
                },
              ),
              FeatureProfile(
                title: S.of(context).savedProperties,
                assetName: Assets.savedProperties,
                onTap: () {
                  GoRouter.of(context).push(Routes.bookMarksScreen);
                },
              ),
              FeatureProfile(
                title: S.of(context).preferences,
                assetName: Assets.preferences,
                onTap: () {
                  GoRouter.of(context).push(Routes.preferencesScreen);
                },
              ),
              FeatureProfile(
                title: S.of(context).securityPrivacy,
                assetName: Assets.securitylock,
                onTap: () {
                  GoRouter.of(
                    context,
                  ).push(Routes.securityAndPrivacyScreen);
                },
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: const Color(0xffF6F6F6),
          ),
          child: Column(
            children: [
              FeatureProfile(
                title: S.of(context).investmentPotentialCalculator,
                assetName: Assets.investmentPotentialCalculator,
                onTap: () {
                  mainNavigationKey.currentState?.goToTab(2);
                },
              ),
              SizedBox(height: 14.h),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: const Color(0xffF6F6F6),
          ),
          child: Column(
            children: [
              FeatureProfile(
                title: S.of(context).aboutDivido,
                assetName: Assets.aboutDivido,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PublicContentScreen(
                        title: S.of(context).aboutDivido,
                      ),
                    ),
                  );
                },
              ),
              FeatureProfile(
                title: S.of(context).howDividoWorks,
                assetName: Assets.howDividoWorks,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HowDividoWorksScreen(),
                    ),
                  );
                },
              ),
              FeatureProfile(
                title: S.of(context).helpSupport,
                assetName: Assets.helpAndSupport,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PublicContentScreen(
                        title: S.of(context).helpSupport,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
        SizedBox(height: 20.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 22.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: const Color(0xffF6F6F6),
          ),
          child: Column(
            children: [
              FeatureProfile(
                assetName: Assets.referAfriend,
                title: S.of(context).referFriend,
                onTap: () {
                  context.push(Routes.referralsScreen);
                },
              ),
              FeatureProfile(
                title: S.of(context).rateUs,
                assetName: Assets.rateUs,
                onTap: () async {
                  if (await inAppReview.isAvailable()) {
                    if (Platform.isIOS) {
                      inAppReview.requestReview();
                    } else {
                      inAppReview.openStoreListing();
                    }
                  }
                },
              ),
              FeatureProfile(
                title: S.of(context).feedbackSurvey,
                assetName: Assets.feedbackSurvey,
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ],
    );
  }
}
