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

class ShowIdCardSheet {
  static Future<void> showIdCardSheet({required BuildContext context}) async {
    await ShowCustomBottomSheet.showCustomBottomSheet(
      context: context,
      widgets: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppSVG(assetName: Assets.idCardId, width: 225.w, height: 150.h),
            SizedBox(height: 22.h),
            AppText(
              S().flipYourNationalId,
              style: font18w700,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 16.h),
            AppText(
              S().turnIdBackInstruction,
              style: font14w400.copyWith(color: const Color(0xff8A8A8A)),
              maxLines: 3,
              textAlign: TextAlign.center,
              alignment: AlignmentDirectional.center,
            ),
            SizedBox(height: 28.h),
            AppButton(
              text: S().continueText,
              onPressed: () {
                GoRouter.of(context).pop();
              },
              color: const Color(0xffFF7000),
            ),
          ],
        ),
      ),
      // height: 450.h,
      onPressed: () {},
    );
  }
}
