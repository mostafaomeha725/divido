import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/profile/presentation/screen/widgets/feature_preferences.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SecurityAndPrivacyScreenBody extends StatelessWidget {
  const SecurityAndPrivacyScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          SizedBox(height: 32.h),
          FeaturePreferences(
            assetName: Assets.privacyPolicy,
            title: S().privacyPolicy,
            onTap: () {},
            ispreferences: false,
          ),
          SizedBox(height: 16.h),
          FeaturePreferences(
            assetName: Assets.checkmarkcircle,
            title: S().termsAndConditions,
            onTap: () {},
            ispreferences: false,
          ),
        ],
      ),
    );
  }
}
