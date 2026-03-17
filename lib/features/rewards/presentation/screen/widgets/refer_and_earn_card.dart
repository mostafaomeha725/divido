import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ReferAndEarnCard extends StatelessWidget {
  const ReferAndEarnCard({super.key, this.showReferNowButton = true});

  final bool showReferNowButton;

  void _onTap(BuildContext context) {
    GoRouter.of(context).push(Routes.referralsScreen);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _onTap(context),
      child: Container(
        constraints: BoxConstraints(minHeight: 170.h),
        padding: EdgeInsetsDirectional.only(
          start: 18.w,
          end: 16.w,
          top: 18.h,
          bottom: 16.h,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          color: const Color(0xFFffd0ab),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText(S().referAndEarn, style: font20w700.copyWith()),
                  SizedBox(height: 10.h),
                  AppText(
                    S().referAndEarnDesc,
                    maxLines: 3,
                    style: font16w500.copyWith(
                      fontSize: 12.sp,
                      height: 1.5,
                      color: const Color(0xFF4A403A),
                    ),
                  ),
                  if (showReferNowButton) ...[
                    SizedBox(height: 12.h),
                    SizedBox(
                      width: 132.w,
                      height: 36.h,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF7000),
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14.r),
                            onTap: () => _onTap(context),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 14.w),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AppText(
                                    S().referNow,
                                    style: font12w700.copyWith(
                                      color: Colors.white,
                                    ),
                                    alignment: AlignmentDirectional.center,
                                  ),
                                  SizedBox(width: 4.w),
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 2.h),
                                    child: Icon(
                                      Icons.chevron_right_rounded,
                                      size: 22.sp,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: 12.w),
            AppSVG(assetName: Assets.referandearn, width: 88.w, height: 116.h),
          ],
        ),
      ),
    );
  }
}
