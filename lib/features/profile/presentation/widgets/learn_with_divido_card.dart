import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LearnWithDividoCard extends StatelessWidget {
  const LearnWithDividoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 164.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E8),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -20.h,
            left: -30.w,
            child: AppSVG(
              assetName: Assets.stardown,
              width: 130.w,
              height: 140.h,
            ),
          ),
          Positioned(
            bottom: -10.h,
            right: 10.w,
            child: AppSVG(
              assetName: Assets.starup,
              width: 120.w,
              height: 120.h,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText(S().learnWith, style: font32w700),
                  AppText(
                    ' Divido',
                    style: font32w700.copyWith(color: const Color(0xffFF7000)),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              AppText(
                S().howDividoWorks,
                style: font14w400,
                alignment: AlignmentDirectional.center,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
