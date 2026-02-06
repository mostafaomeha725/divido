import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class GetStartedCardDetails extends StatelessWidget {
  const GetStartedCardDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push(Routes.learnWithDividoScreen);
        // GoRouter.of(context).push(Routes.getStartedPortofolioScreen);
      },
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image/Icon
            Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14.r),
                color: Colors.grey[200],
              ),
              child: AppAsset(assetName: Assets.getStarted),
            ),
            SizedBox(width: 16.w),

            // Texts
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    S().kickstartInvestment,

                    style: font16w600,
                    overflow: TextOverflow.visible,
                  ),
                  SizedBox(height: 2),
                  AppText(
                    S().firstInvestmentPrompt,
                    style: font14w400.copyWith(
                      color: const Color(0xff8A8A8A),
                    ),
                    overflow: TextOverflow.visible,
                  ),
                ],
              ),
            ),

            // Arrow Icon
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(
                Icons.arrow_forward_ios,
                size: 18.sp,
                color: Color(0xffFF7000),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
