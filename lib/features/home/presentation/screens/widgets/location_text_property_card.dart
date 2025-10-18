import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationTextPropertyCard extends StatelessWidget {
  const LocationTextPropertyCard({
    super.key,
    required this.bedroomsNumber,
    required this.location,
  });

  final String bedroomsNumber;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        children: [
          AppSVG(assetName: Assets.bed, width: 18.w, height: 18.h),
          SizedBox(width: 6.w),
          AppText(bedroomsNumber, style: font12w400),
          SizedBox(width: 16.w),
          AppSVG(
            assetName: Assets.checkmarkcircle,
            width: 18.w,
            height: 18.h,
          ),
          SizedBox(width: 6.w),
          AppText(S().ready, style: font12w400),
          SizedBox(width: 16.w),
          AppSVG(assetName: Assets.egypt),
          SizedBox(width: 6.w),
          Flexible(child: AppText(location, style: font12w400)),
        ],
      ),
    );
  }
}
