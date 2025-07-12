import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomizeTopCard extends StatelessWidget {
  const CustomizeTopCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      color: const Color(0xffF8F8F8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppAsset(assetName: Assets.getStarted),
          SizedBox(width: 16.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 16.h),
              child: AppText(
                S().diversificationNote,
                style: font12w400.copyWith(color: const Color(0xff8A8A8A)),
                overflow: TextOverflow.visible,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
