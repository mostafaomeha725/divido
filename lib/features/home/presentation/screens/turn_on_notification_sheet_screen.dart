import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ShowTurnOnNotificationSheet {
  static Future<void> showTurnOnNotificationSheet({
    required BuildContext context,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      barrierColor: Colors.black,
      widgets: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          children: [
            AppSVG(assetName: Assets.turnOnNotification),
            SizedBox(height: 24.h),
            AppText(
              S().turnOnNotifications,
              style: font18w700,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 8.h),
            AppText(
              S().turnOnNotificationsDescription,
              style: font14w400.copyWith(color: Color(0xff8A8A8A)),
              maxLines: 3,
              textAlign: TextAlign.center,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 28.h),
            AppButton(
              height: 48.h,
              textColor: Colors.black,
              textSize: 20,
              textWeight: FontWeight.w500,
              text: S().notNow,
              onPressed: () {
                GoRouter.of(
                  context,
                ).pushReplacement(Routes.mainNavigationScreen);
              },
              // ignore: deprecated_member_use
              color: Colors.grey.withOpacity(0.3),
            ),
            SizedBox(height: 16.h),

            AppButton(
              height: 48.h,
              text: S().turnOnNotifications,
              textSize: 18,
              textWeight: FontWeight.w500,
              onPressed: () {
                GoRouter.of(
                  context,
                ).pushReplacement(Routes.mainNavigationScreen);
              },
              color: Color(0xffFF7000),
            ),
          ],
        ),
      ),
      onPressed: () {
        GoRouter.of(context).pushReplacement(Routes.mainNavigationScreen);
      },
      height: 475.h,
    );
  }
}
