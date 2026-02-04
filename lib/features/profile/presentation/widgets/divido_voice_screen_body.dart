import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/widgets/happy_investors_card.dart';
import 'package:divido/features/profile/presentation/widgets/story_card.dart';
import 'package:divido/features/profile/presentation/widgets/video_testimonials_horizontal_real_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DividoVoiceScreenBody extends StatelessWidget {
  const DividoVoiceScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h),
          const HappyInvestorsCard(),
          SizedBox(height: 24.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  S().videoTestimonials,
                  style: font14w700.copyWith(fontFamily: 'Montserrat'),
                ),
                AppText(
                  S().seeAll,
                  style: font12w700.copyWith(
                    color: const Color(0xFFFF7000),
                    fontFamily: 'Montserrat',
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),

          VideoTestimonialsHorizontalRealCard(),
          SizedBox(height: 24.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppText(
              S().successStories,
              style: font14w700.copyWith(fontFamily: 'Montserrat'),
            ),
          ),
          SizedBox(height: 20.h),
          StoryCard(
            imageUrl: '',
            title: 'Title Here',
            description:
                'Finding a reliable platform for fractional ownership was tough until I found Divido. The transparency about property management',
          ),
          SizedBox(height: 20.h),

          StoryCard(
            imageUrl: '',
            title: 'Title Here',
            description:
                'Finding a reliable platform for fractional ownership was tough until I found Divido. The transparency about property management',
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
