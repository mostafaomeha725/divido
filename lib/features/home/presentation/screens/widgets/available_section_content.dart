import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/home/presentation/screens/widgets/house_card.dart';
import 'package:divido/features/home/presentation/screens/widgets/profile_completed_card.dart';
import 'package:divido/features/home/presentation/screens/widgets/property_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AvailableSectionContent extends StatelessWidget {
  const AvailableSectionContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 24.h),
        HouseCard(),
        SizedBox(height: 24.h),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ProfileCompletionCard(currentStep: 2, totalSteps: 4),
        ),
        SizedBox(height: 24.h),
        AppText(
          S().properties,
          style: font18w700,
          textPadding: EdgeInsets.symmetric(horizontal: 28.w),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              PropertyCard(),

              SizedBox(height: 16.h),
              PropertyCard(),
              SizedBox(height: 16.h),
              PropertyCard(),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ],
    );
  }
}
