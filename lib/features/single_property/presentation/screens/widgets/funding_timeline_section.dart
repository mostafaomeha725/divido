import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/time_line_item.dart';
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
              AppText('Funding timeline', style: font18w500),
            ],
          ),
          SizedBox(height: 20.h),
          TimelineItem(
            title: 'Funding Deadline',
            date: 'May 31, 2025',
            description:
                'This is a conservative estimate for the closing date of the property funding.',
            isActive: true,
          ),
          TimelineItem(
            title: 'Share Certificates Issued',
            date: 'June 15, 2025',
            description:
                'Your property share certificates will be issued 2 weeks after the property is funded.',
            isActive: false,
          ),
          TimelineItem(
            showLine: false,
            title: 'First Rent Payout',
            date: 'June 30, 2025',
            description:
                'We expect the first rent payment by June 30, 2025, with a guaranteed payout no later than July 31, 2025.',
            badge: 'Guaranteed by July 31, 2025',
          ),
        ],
      ),
    );
  }
}
