import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/referral/data/model/referral_stats_response.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/step_item_referral_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReferralSteps extends StatelessWidget {
  const ReferralSteps({super.key, this.steps = const [], this.note});

  final List<ReferralStep> steps;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final stepIcons = [Assets.one, Assets.two, Assets.three];
    final displaySteps = steps.isNotEmpty
        ? steps
        : [
            ReferralStep(
              title: S().inviteAFriendTitle,
              description: S().inviteAFriendDesc,
            ),
            ReferralStep(
              title: S().theyGet150Title,
              description: S().theyGet150Desc,
            ),
            ReferralStep(
              title: S().theyGet150Title,
              description: S().youGet150Desc,
            ),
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
              iconAsset: i < stepIcons.length ? stepIcons[i] : null,
              title: step.title,
              description: step.description,
              showLine: i < displaySteps.length - 1,
            );
          }),
          SizedBox(height: 16.h),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsetsDirectional.only(
                  start: 16.w,
                  end: 108.w,
                  top: 16.h,
                  bottom: 16.h,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E7DC),
                  borderRadius: BorderRadius.circular(18.r),
                ),
                child: AppText(
                  displayNote,
                  style: font12w500.copyWith(color: const Color(0xFFFF6F00)),
                  overflow: TextOverflow.visible,
                ),
              ),
              PositionedDirectional(
                end: 1.w,
                top: -28.h,
                child: AppSVG(
                  assetName: Assets.isolationMode,
                  width: 108.w,
                  height: 132.h,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
