import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileLevelCard extends StatefulWidget {
  const ProfileLevelCard({super.key});

  @override
  State<ProfileLevelCard> createState() => _ProfileLevelCardState();
}

class _ProfileLevelCardState extends State<ProfileLevelCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: const Color(0xfffff1e6),
        borderRadius: BorderRadius.circular(32.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppAsset(assetName: Assets.bronze, width: 22.w, height: 22.h),
          SizedBox(width: 8.w),
          AppText(
            S.of(context).bronze,
            style: font14w400.copyWith(color: const Color(0xffFF7000)),
            textPadding: EdgeInsets.only(top: 2.h),
          ),
        ],
      ),
    );
  }
}
