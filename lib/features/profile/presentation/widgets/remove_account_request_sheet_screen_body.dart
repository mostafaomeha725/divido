import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_button.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RemoveAccountRequestSheetScreenBody extends StatelessWidget {
  const RemoveAccountRequestSheetScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 38.w),
      child: Column(
        children: [
          SizedBox(height: 16.h),
          AppText(
            S().deleteAccount,
            style: font18w700,
            alignment: AlignmentDirectional.center,
          ),
          SizedBox(height: 8.h),
          AppText(
            S().deleteAccountWarning,
            style: font12w400,
            overflow: TextOverflow.visible,
            alignment: AlignmentDirectional.center,
          ),
          AppText(
            S().deleteAccountConfirm,
            style: font12w400,
            overflow: TextOverflow.visible,
            alignment: AlignmentDirectional.center,
          ),
          SizedBox(height: 48.h),
          AppButton(
            textSize: 14.sp,
            textWeight: FontWeight.w700,
            text: S().keepMyAccount,
            textColor: Colors.black,
            onPressed: () {
              GoRouter.of(context).pop();
            },
            color: Colors.white,
          ),
          SizedBox(height: 16.h),
          AppButton(
            textSize: 14.sp,
            textWeight: FontWeight.w400,
            text: S().deleteMyAccount,
            textColor: Colors.black,
            onPressed: () {
              GoRouter.of(
                context,
              ).pushReplacement(Routes.loginScreen);
            },
            color: Colors.white,
            borderColor: const Color(0xffD3D3D3),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
