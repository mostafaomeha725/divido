import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/cubit/single_property_cubit.dart';
import 'package:divido/features/single_property/presentation/widgets/time_line_item.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FundingTimelineSection extends StatelessWidget {
  const FundingTimelineSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SinglePropertyCubit, SinglePropertyState>(
      buildWhen: (previous, current) =>
          current is FundingTimelineSuccess,
      builder: (context, state) {
        return state is FundingTimelineSuccess
            ? Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AppSVG(assetName: Assets.calendar),
                        SizedBox(width: 10.h),
                        AppText(
                          S().fundingTimeline,
                          style: font18w500,
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    // ...state.events.map(
                    //   (event) => TimelineItem(
                    //     title: event.title,
                    //     date: event.eventDate,
                    //     description: event.description,
                    //     isActive: true,
                    //     showLine: true,
                    //   ),
                    // ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemCount: state.events.length,
                      itemBuilder: (context, index) => TimelineItem(
                        title: state.events[index].title,
                        date: state.events[index].eventDate,
                        description: state.events[index].description,
                        isActive: true,
                        showLine: index != state.events.length - 1,
                      ),
                    ),

                    // TimelineItem(
                    //   title: S().fundingDeadline,
                    //   date: 'May 31, 2025',
                    //   description: S().conservativeEstimate,
                    //   isActive: true,
                    // ),
                    // TimelineItem(
                    //   title: S().shareCertificates,
                    //   date: 'June 15, 2025',
                    //   description: S().certificatesIssuedTime,
                    //   isActive: false,
                    // ),
                    // TimelineItem(
                    //   showLine: false,
                    //   title: S().firstRentPayouttext,
                    //   date: 'June 30, 2025',
                    //   description: S().firstRentEstimate,
                    //   badge: S().guaranteedDate,
                    // ),
                  ],
                ),
              )
            : const SizedBox.shrink();
      },
    );
  }
}
