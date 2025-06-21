import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/screens/turn_on_notification_sheet_screen.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ShowSuccessfulSheet {
  static Future<void> showSuccessfulSheet({
    required BuildContext context,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          children: [
            AppSVG(assetName: Assets.success),
            AppText(
              S().profileSubmitted,
              style: font18w700,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 8.h),
            AppText(
              S().underReview,
              style: font14w400.copyWith(color: Color(0xff8A8A8A)),
              maxLines: 3,
              textAlign: TextAlign.center,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 28.h),
            AppButton(
              text: S().startNow,
              onPressed: () {
                ShowTurnOnNotificationSheet.showTurnOnNotificationSheet(
                  context: context,
                );
              },
              color: Color(0xffFF7000),
            ),
          ],
        ),
      ),
      onPressed: () {
        GoRouter.of(context).pop();
      },
      height: 425.h,
    );
  }
}
