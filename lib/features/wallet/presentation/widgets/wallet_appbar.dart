import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletAppbar extends StatelessWidget {
  const WalletAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(S().myWallet, style: font18w700),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xff8A8A8A)),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Row(
              children: [
                AppSVG(assetName: Assets.egypt, width: 18.w, height: 18.h),
                SizedBox(width: 6.w),
                Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: AppText(
                    'EGP',
                    style: font16w400,
                    alignment: AlignmentDirectional.center,
                  ),
                ),
                Icon(Icons.arrow_forward_ios, size: 13.sp),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
