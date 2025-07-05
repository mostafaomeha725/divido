import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HowItWorkCard extends StatelessWidget {
  const HowItWorkCard({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> steps = [
      {
        'title': S().step1,
        'description': S().investShare,
        'actionText': S().viewDocuments,
        'icon': Assets.certificate,
        'illustration': Assets.department,
      },
      {
        'title': S().step2,
        'description': 'Earn monthly rental income',
        'actionText': 'We manage everything for you',
        'icon': Assets.locationCheck,
        'illustration': Assets.earnMoney,
      },
      {
        'title': 'Step 3',
        'description': 'Watch your investment grow',
        'actionText': 'Gain from value appreciation',
        'icon': Assets.chart,
        'illustration': Assets.investmentGrow,
      },
    ];

    return Container(
      padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 20.h, bottom: 26),
      color: const Color(0xfff4f3f3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              const Icon(Icons.info_outline_rounded),
              SizedBox(width: 10.w),
              AppText('How it works', style: font18w500),
            ],
          ),
          SizedBox(height: 15.h),

          // Horizontal Steps List
          SizedBox(
            height: 140.h,
            child: ListView.separated(
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemCount: steps.length,
              separatorBuilder: (_, __) => SizedBox(width: 12.w),
              itemBuilder: (context, index) {
                final step = steps[index];
                return Container(
                  width: 240.w,
                  padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xffCECECE)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Step Info
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppText(
                                        step['title'],
                                        style: font12w700.copyWith(
                                          color: const Color(0xFFFF7000),
                                        ),
                                      ),
                                      SizedBox(height: 8.h),
                                      AppText(
                                        step['description'],
                                        style: font10w400,
                                        overflow: TextOverflow.visible,
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: AppSVG(
                                    assetName: step['illustration'],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 22.h),
                      Row(
                        children: [
                          AppSVG(assetName: step['icon']),
                          SizedBox(width: 5.w),
                          Expanded(
                            child: AppText(
                              step['actionText'],
                              //  overflow: TextOverflow.visible,
                              style: font10w400.copyWith(
                                color: const Color(0xFFFF7000),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
