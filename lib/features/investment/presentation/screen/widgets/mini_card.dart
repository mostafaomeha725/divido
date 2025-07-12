import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class MiniCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final bool isearn;

  const MiniCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isearn = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          GoRouter.of(context).push(Routes.portofolioDetailsScreen);
        },
        child: Container(
          width: 150.w,
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xffFFEADA),
                ),
                child: AppSVG(
                  assetName: icon,
                  color: const Color(0xffFF7000),
                  width: 20.w,
                  height: 20.h,
                ),
              ),
              SizedBox(height: 8.h),
              AppText(
                title,
                style: (isearn ? font16w700 : font14w700).copyWith(
                  color: const Color(0xff503E2B),
                  fontSize: isearn ? 16.sp : 14.sp,
                ),
              ),
              SizedBox(height: 4.h),
              AppText(
                subtitle,
                style: font10w400.copyWith(
                  color: const Color(0xff8A8A8A),
                  fontSize: 10.sp,
                ),
                overflow: TextOverflow.visible,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
