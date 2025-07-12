import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ClassificationCard extends StatelessWidget {
  const ClassificationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffEFEFEF),
        borderRadius: BorderRadius.circular(4.r),
      ),
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: Row(
        children: [
          AppAsset(assetName: Assets.sliver),
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: AppText(' ${S().bronzeLevel}', style: font12w400),
          ),
        ],
      ),
    );
  }
}
