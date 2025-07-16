import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ReferAndEarnCard extends StatelessWidget {
  const ReferAndEarnCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(Routes.referralsScreen);
      },
      child: Container(
        padding: EdgeInsets.only(
          left: 20.w,
          bottom: 28.h,
          right: 20.w,
          top: 22.h,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          gradient: const LinearGradient(
            begin: AlignmentDirectional.centerEnd,
            end: AlignmentDirectional.bottomStart,
            colors: [
              Color(0xffebccb4),
              Color(0xFFFFBD8A),
              Color(0xFFFF7000),
              Color(0xFFFFB77E),
            ],
            stops: [0.0, 0.2, 0.98, 1.0],
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    S().referAndEarn,
                    style: font16w700.copyWith(fontSize: 16.sp),
                  ),
                  SizedBox(height: 6.h),
                  AppText(
                    S().referAndEarnDesc,
                    style: font12w500.copyWith(fontSize: 12.sp),
                    overflow: TextOverflow.visible,
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            AppAsset(assetName: Assets.love),
          ],
        ),
      ),
    );
  }
}
