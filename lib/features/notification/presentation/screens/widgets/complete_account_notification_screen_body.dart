import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/notification/presentation/screens/widgets/check_icon_card.dart';
import 'package:divido/features/notification/presentation/screens/widgets/step_account_card.dart';
import 'package:divido/features/profile/data/model/account_info_response.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CompleteAccountNotificationScreenBody extends StatelessWidget {
  const CompleteAccountNotificationScreenBody({
    super.key,
    required this.setupSteps,
  });

  final SetupSteps setupSteps;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 34.h),
      child: Column(
        children: [
          SizedBox(height: 48.h),
          CheckIconCard(),
          SizedBox(height: 16.h),
          AppText(
            S().completeAccountSetup,
            style: font16w600.copyWith(
              color: const Color(0xffFF7000),
            ),
          ),
          SizedBox(height: 6.h),
          AppText(
            S().regulationsInfo,
            style: font14w400,
            overflow: TextOverflow.visible,
          ),
          SizedBox(height: 16.h),
          StepAccountCard(
            isActive: setupSteps.register,
            title: S().step1,
            subtitle: S().accountCreation,
            time: '2 Mins',
          ),
          StepAccountCard(
            isActive: setupSteps.completeData,
            title: S().step2,
            subtitle: S().personalInformation,
            time: '2 Mins',
          ),
          StepAccountCard(
            isActive: setupSteps.verification,
            title: S().step3,
            subtitle: S().verification,
            time: '2 Mins',
          ),
          StepAccountCard(
            isActive: setupSteps.termsAndConditions,
            title: S().step4,
            subtitle: S().termsAndConditions,
            time: '2 Mins',
          ),
          const Spacer(),
          AppButton(
            height: 48.h,
            text: S().continueText,
            textSize: 18.sp,
            textWeight: FontWeight.w500,
            onPressed: () {},
            color: const Color(0xffFF7000),
          ),
          SizedBox(height: 16.h),
          AppButton(
            height: 48.h,
            textColor: Colors.black,
            textSize: 20.sp,
            textWeight: FontWeight.w500,
            text: S().doThisLater,
            onPressed: () {
              GoRouter.of(context).pop();
            },
            // ignore: deprecated_member_use
            color: Colors.grey.withOpacity(0.3),
          ),
        ],
      ),
    );
  }
}
