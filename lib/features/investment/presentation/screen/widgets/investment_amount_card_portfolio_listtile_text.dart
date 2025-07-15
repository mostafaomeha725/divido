import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvestmentamountcardportfolioListtiletext extends StatelessWidget {
  const InvestmentamountcardportfolioListtiletext({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      margin: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: const Color(0x1F787880),
      ),
      child: Row(
        children: [
          Container(
            width: 34.w,
            height: 34.w,
            decoration: BoxDecoration(
              color: const Color(0xff8A8A8A),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(2.w),
              child: const Icon(Icons.info_outline, color: Colors.white),
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: AppText(
              S().profitNote,
              style: font12w400.copyWith(color: const Color(0xff8A8A8A)),
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }
}
