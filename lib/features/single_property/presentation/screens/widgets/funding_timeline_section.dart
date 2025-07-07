import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/time_line_item.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FundingTimelineSection extends StatelessWidget {
  const FundingTimelineSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppSVG(assetName: Assets.calendar),
              SizedBox(width: 10.h),
              AppText(S().fundingTimeline, style: font18w500),
            ],
          ),
          SizedBox(height: 20.h),
          TimelineItem(
            title: S().fundingDeadline,
            date: 'May 31, 2025',
            description: S().conservativeEstimate,
            isActive: true,
          ),
          TimelineItem(
            title: S().shareCertificates,
            date: 'June 15, 2025',
            description: S().certificatesIssuedTime,
            isActive: false,
          ),
          TimelineItem(
            showLine: false,
            title: S().firstRentPayouttext,
            date: 'June 30, 2025',
            description: S().firstRentEstimate,
            badge: S().guaranteedDate,
          ),
        ],
      ),
    );
  }
}
