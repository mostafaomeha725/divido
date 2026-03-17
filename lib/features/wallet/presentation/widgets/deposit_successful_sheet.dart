import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/show_custom_sheet.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DepositSuccessfulSheet {
  static Future<void> depositSuccessfulSheet({
    required BuildContext context,
  }) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,

      widgets: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 32.w,
          vertical: 16.w,
        ),
        child: Column(
          children: [
            AppSVG(assetName: Assets.success),
            SizedBox(height: 24.h),
            AppText(
              S().fundsAdded,
              style: font18w700,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 8.h),
            AppText(
              '${S().fundsAddedNote} 500 EGP',
              style: font14w400.copyWith(color: Color(0xff8A8A8A)),
              maxLines: 3,
              textAlign: TextAlign.center,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 28.h),
            AppButton(
              height: 48.h,
              textColor: Colors.black,
              textSize: 20.sp,
              textWeight: FontWeight.w500,
              text: S().makeAnotherDeposit,
              onPressed: () {
                GoRouter.of(context).pop();
              },
              // ignore: deprecated_member_use
              color: Colors.grey.withOpacity(0.3),
            ),
            SizedBox(height: 16.h),

            AppButton(
              height: 48.h,

              text: S().viewWallet,
              textSize: 18.sp,
              textWeight: FontWeight.w500,
              onPressed: () {
                // GoRouter.of(context).push(Routes.currencyScreen);
                GoRouter.of(context).pop();
                GoRouter.of(context).pop();
              },
              color: Color(0xffFF7000),
            ),
          ],
        ),
      ),
      onPressed: () {
        GoRouter.of(context).pop();
      },
      //   height: 475.h,
    );
  }
}
