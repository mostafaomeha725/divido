import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyNotificationScreenBody extends StatelessWidget {
  const EmptyNotificationScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 256.w,
          height: 256.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            // ignore: deprecated_member_use
            color: Colors.grey.withOpacity(0.1),
          ),
          padding: EdgeInsets.all(24.w),
          child: AppSVG(assetName: Assets.newNotification),
        ),
        SizedBox(height: 16.h),

        AppText(
          S().noNewNotifications,
          alignment: AlignmentDirectional.center,
          style: font18w700,
        ),
        SizedBox(height: 16.h),
        AppText(
          S().caughtUp,
          alignment: AlignmentDirectional.center,
          style: font16w400,
        ),
        AppText(
          S().letYouKnow,
          alignment: AlignmentDirectional.center,

          textAlign: TextAlign.center,
          style: font16w400,
        ),
      ],
    );
  }
}
