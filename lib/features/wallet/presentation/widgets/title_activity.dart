import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TitleActivity extends StatelessWidget {
  const TitleActivity({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(S().latestActivity, style: font18w700),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: const Color(0x1AFF7000),
              border: Border.all(color: const Color(0xFFFF7000)),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: AppText(
                    S().all,
                    style: font14w400.copyWith(color: const Color(0xFFFF7000)),
                    alignment: AlignmentDirectional.center,
                  ),
                ),
                AppSVG(assetName: Assets.arrowdown),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
