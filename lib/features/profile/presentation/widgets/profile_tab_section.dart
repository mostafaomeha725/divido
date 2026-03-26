import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/screens/widgets/profile_completed_card.dart';
import 'package:divido/features/profile/presentation/widgets/all_feature_profile.dart';
import 'package:divido/features/profile/presentation/widgets/divido_voice_card.dart';
import 'package:divido/features/profile/presentation/widgets/profile_change_image.dart';
import 'package:divido/features/profile/presentation/widgets/profile_learn_card.dart';
import 'package:divido/features/profile/presentation/widgets/social_border.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProfileTabSection extends StatelessWidget {
  const ProfileTabSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 46.h),
      child: Column(
        children: [
          20.verticalSpace,
          ProfileChangeImage(),
          SizedBox(height: 24.h),
          ProfileCompletionCard(),
          SizedBox(height: 24.h),
          AllFeatureProfile(),
          SizedBox(height: 20.h),
          ProfileLearnsCard(),
          SizedBox(height: 20.h),
          DividosVoicesCard(),
          SizedBox(height: 48.h),
          ButtonLeftIcon.icon(
            width: double.infinity,
            textColor: const Color(0xffFB4E4E),
            borderColor: const Color(0xffD3D3D3),
            text: S.of(context).logout,
            textSize: 10.sp,
            textWeight: FontWeight.w400,
            onPressed: () => context.go(Routes.loginScreen),
            child: AppSVG(assetName: Assets.logout),
          ),
          SizedBox(height: 24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SocialBorder(
                assetName: Assets.hugeiconsfacebook,
                url: 'https://www.facebook.com/projectdivido/',
              ),
              SocialBorder(
                assetName: Assets.hugeiconsInstagram,
                url:
                    'https://www.instagram.com/projectdivido/?utm_source=ig_web_button_share_sheet',
              ),
              SocialBorder(
                assetName: Assets.hugeiconsNewTwitter,
                url: 'https://x.com/projectdivido',
              ),
              SocialBorder(
                assetName: Assets.svgsPintrest,
                url: 'https://www.pinterest.com/projectdivido/',
              ),
              SocialBorder(
                assetName: Assets.svgsTiktok,
                url: 'https://www.tiktok.com/@project.divido',
              ),
              SocialBorder(
                assetName: Assets.hugeiconslinkedin,
                url: 'https://www.linkedin.com/company/107747051',
              ),
            ],
          ),
          SizedBox(height: 24.h),
          AppSVG(assetName: Assets.logo, height: 18.h),
          SizedBox(height: 10.h),
          AppText(
            'Version 1.00',
            style: font10w400,
            alignment: AlignmentDirectional.center,
          ),
        ],
      ),
    );
  }
}
