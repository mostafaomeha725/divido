import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/features/home/presentation/screens/widgets/home_tab_section.dart';
import 'package:flutter/material.dart';

import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HomeTabSection();
  }
}

class NotificationPromptCard extends StatelessWidget {
  final VoidCallback onAllowPressed;
  final VoidCallback onNotNowPressed;

  const NotificationPromptCard({
    super.key,
    required this.onAllowPressed,
    required this.onNotNowPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 340.w,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 15.r,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 8.h),
            AppSVG(
              assetName: Assets
                  .turnOnNotification, // 🔁 ضع المسار المناسب لصورة الإشعارات
              width: 140.w,
              height: 140.w,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 24.h),
            AppText(
              'Turn on notifications',
              style: font16w700,
              //     alignment: Alignment.center,
            ),
            SizedBox(height: 12.h),
            AppText(
              'Turn on notifications for real-time investment updates.',
              style: font12w400.copyWith(color: Colors.grey.shade700),
              textAlign: TextAlign.center,
              //  alignment: Alignment.center,
            ),
            SizedBox(height: 24.h),
            TextButton(
              onPressed: onNotNowPressed,
              child: Text(
                'Not Now',
                style: font14w500.copyWith(color: Colors.grey.shade600),
              ),
            ),
            SizedBox(height: 8.h),
            AppButton(
              text: 'Turn On Notifications',
              onPressed: onAllowPressed,
              height: 48.h,
              color: const Color(0xFFFF7000),
              textSize: 14.sp,
              textWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
