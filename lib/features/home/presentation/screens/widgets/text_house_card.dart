import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class TextHouseCard extends StatelessWidget {
  const TextHouseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 24.h),
          AppText(S().startWith25k, style: font16w700),
          SizedBox(height: 8.h),
          AppText(
            S().realEstateJourney,
            style: font10w400.copyWith(
              color: const Color(0XFF1E1710),
            ),
            overflow: TextOverflow.visible,
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.only(right: 64.w),
            child: AppButton(
              contentPadding: EdgeInsets.zero,
              text: S().learnMore,
              onPressed: () {
                context.push(Routes.learnWithDividoScreen);
              },
              height: 36.h,
              textSize: 14.sp,
              textWeight: FontWeight.w400,
              color: const Color(0xffFF7000),
            ),
          ),
        ],
      ),
    );
  }
}
