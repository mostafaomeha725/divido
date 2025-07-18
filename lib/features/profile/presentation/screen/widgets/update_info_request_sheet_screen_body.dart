import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class UpdateInfoRequestSheetScreenBody extends StatelessWidget {
  const UpdateInfoRequestSheetScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 38.w),
      child: Column(
        children: [
          Container(
            width: 84.w,
            height: 84.w,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: AppSVG(assetName: Assets.user, width: 38.w, height: 38.h),
            ),
          ),
          SizedBox(height: 12.h),
          AppText(
            S().needHelpUpdatingInfo,
            style: font18w700,
            alignment: AlignmentDirectional.center,
          ),
          SizedBox(height: 38.h),
          ButtonLeftIcon.icon(
            width: double.infinity,
            textColor: const Color(0xffFB4E4E),
            borderColor: const Color(0xffD3D3D3),
            text: S().sendUsMessage,
            textSize: 14.sp,
            textWeight: FontWeight.w400,
            onPressed: () {
              GoRouter.of(context).push(Routes.chatWithSupportScreen);
            },
            child: AppSVG(assetName: Assets.message),
          ),
          SizedBox(height: 36.h),
        ],
      ),
    );
  }
}
