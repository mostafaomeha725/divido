import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/main_steps_widget.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_successful_sheet.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'agree_and_condition.dart';

class AgreementScreenBody extends StatefulWidget {
  const AgreementScreenBody({super.key});

  @override
  State<AgreementScreenBody> createState() => _AgreementScreenBodyState();
}

class _AgreementScreenBodyState extends State<AgreementScreenBody> {
  bool allChecked = false;

  void updateAllChecked(bool isAllChecked) {
    setState(() {
      allChecked = isAllChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: AppText(S().regulationMessage),
                ),
                SizedBox(height: 24.h),
                MainStepsWidget(progressone: 1, progresstwo: 1),
                const Divider(color: Colors.grey, thickness: 0.4),
                SizedBox(height: 24.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: AppText(S().youreAlmostDone, style: font18w500),
                ),
                SizedBox(height: 6.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: AppText(
                    S().legalCheckNotice,
                    style: font14w400.copyWith(color: const Color(0xff8A8A8A)),
                  ),
                ),
                SizedBox(height: 20.h),
                AgreeAndCondition(onStatusChanged: updateAllChecked),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(20.0.w),
          child: ButtonLeftIcon.icon(
            width: double.infinity,
            text: S().agreeAndSubmit,
            onPressed: allChecked
                ? () {
                    ShowSuccessfulSheet.showSuccessfulSheet(context: context);
                  }
                : null,
            color: allChecked
                ? const Color(0xffFF7000)
                // ignore: deprecated_member_use
                : const Color(0xffFF7000).withOpacity(0.3),
            textColor: Colors.white,
            radius: 12.r,
            height: 50.h,
            textSize: 16.sp,
            textWeight: FontWeight.w500,
            child: const Icon(Icons.check_circle_outline, color: Colors.white),
          ),
        ),
      ],
    );
  }
}
