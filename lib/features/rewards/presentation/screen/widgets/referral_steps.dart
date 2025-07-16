import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/step_item_referral_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReferralSteps extends StatelessWidget {
  const ReferralSteps({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StepItemReferralCard(
            number: '1',
            title: S().inviteAFriendTitle,
            description: S().inviteAFriendDesc,
            showLine: true,
          ),
          StepItemReferralCard(
            number: '2',
            title: S().theyGet150Title,
            description: S().theyGet150Desc,
            showLine: true,
          ),
          StepItemReferralCard(
            number: '3',
            title: S().theyGet150Title,
            description: S().youGet150Desc,
            showLine: false,
          ),
          SizedBox(height: 16.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: AppText(
              S().bonusNote,
              style: font12w400.copyWith(
                fontSize: 12.sp,
                color: const Color(0XFF8A8A8A),
              ),
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }
}
