import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/referral/data/model/referral_stats_response.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/step_item_referral_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReferralSteps extends StatelessWidget {
  const ReferralSteps({
    super.key,
    this.steps = const [],
    this.note,
  });

  final List<ReferralStep> steps;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final displaySteps = steps.isNotEmpty
        ? steps
        : [
            ReferralStep(title: S().inviteAFriendTitle, description: S().inviteAFriendDesc),
            ReferralStep(title: S().theyGet150Title, description: S().theyGet150Desc),
            ReferralStep(title: S().theyGet150Title, description: S().youGet150Desc),
          ];
    final displayNote = note ?? S().bonusNote;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...displaySteps.asMap().entries.map((entry) {
            final i = entry.key;
            final step = entry.value;
            return StepItemReferralCard(
              number: '${i + 1}',
              title: step.title,
              description: step.description,
              showLine: i < displaySteps.length - 1,
            );
          }),
          SizedBox(height: 16.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: AppText(
              displayNote,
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
