import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProfileLearnsCard extends StatefulWidget {
  const ProfileLearnsCard({super.key});

  @override
  State<ProfileLearnsCard> createState() => _ProfileLearnsCardState();
}

class _ProfileLearnsCardState extends State<ProfileLearnsCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(Routes.learnWithDividoScreen);
      },
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 22.w),
            decoration: BoxDecoration(
              color: const Color(0xffFF7000),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        AppSVG(
                          assetName: Assets.investmentPotentialCalculator,
                          color: Colors.white,
                          width: 24.w,
                          height: 24.h,
                        ),
                        AppText(
                          S.of(context).learnWithDivido,
                          textPadding: EdgeInsets.only(left: 16.w),
                          style: font16w600.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                    Icon(Icons.chevron_right, color: Colors.white, size: 26.sp),
                  ],
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    AppText(
                      '2 of 7 Lessons Completed',
                      style: font14w400.copyWith(color: Colors.white),
                    ),
                    SizedBox(width: 8.w),
                    Row(
                      children: List.generate(7, (index) {
                        bool isCompleted = index < 2;
                        return Container(
                          margin: EdgeInsets.symmetric(horizontal: 3.w),
                          width: 14.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                            color: isCompleted
                                ? Colors.white.withOpacity(0.3)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
