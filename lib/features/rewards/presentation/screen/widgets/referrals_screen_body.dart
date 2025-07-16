import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/refer_and_earn_card.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/referral_stats..dart';
import 'package:divido/features/rewards/presentation/screen/widgets/referral_steps.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

class ReferralsScreenBody extends StatelessWidget {
  const ReferralsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30.h),
            const ReferAndEarnCard(),
            SizedBox(height: 30.h),
            AppText(
              S().yourReferralStats,
              style: font16w600.copyWith(fontSize: 16.sp),
              alignment: AlignmentDirectional.center,
            ),
            const ReferralStats(),
            SizedBox(height: 30.h),
            const ReferralSteps(),
            SizedBox(height: 60.h),
            ButtonLeftIcon.icon(
              width: double.infinity,
              color: const Color(0xffFF7000),
              text: S().shareLink,
              textSize: 16.sp,
              textWeight: FontWeight.w400,
              onPressed: () {
                const referralLink = 'https://divido.app/invite?code=123456';
                Share.share(referralLink, subject: 'Join me on Divido!');
              },
              child: Icon(Icons.ios_share, size: 22.sp),
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}
