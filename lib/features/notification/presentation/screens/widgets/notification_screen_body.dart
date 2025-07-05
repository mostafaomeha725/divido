import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/notification/presentation/screens/widgets/notification_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class NotificationScreenBody extends StatelessWidget {
  const NotificationScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(height: 48.h),
            AppText(S().today, style: font18w700),
            SizedBox(height: 8.h),
            NotificationCard(isActive: true),
            NotificationCard(isActive: true),
            SizedBox(height: 24.h),
            AppText(S().yesterday, style: font18w700),
            SizedBox(height: 8.h),
            NotificationCard(),
            NotificationCard(),
            SizedBox(height: 24.h),
            AppText(S().earliest, style: font18w700),
            SizedBox(height: 8.h),
            NotificationCard(),
            SizedBox(height: 24.h),
            AppButton(
              text: S().seePreviousNotifications,
              onPressed: () {
                GoRouter.of(context).push(Routes.emptyNotificationsScreen);
              },
              color: Colors.white,
              borderColor: const Color(0xffFF7000),
              textColor: const Color(0xffFF7000),
              textWeight: FontWeight.w700,
              textSize: 18.sp,
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
