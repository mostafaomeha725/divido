import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/screen/widgets/complete_lesson_card.dart';
import 'package:divido/features/profile/presentation/screen/widgets/learn_with_divido_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LearnSectionContent extends StatelessWidget {
  const LearnSectionContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const LearnWithDividoCard(),
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText('2 of 7 Lessons Completed', style: font14w700),
              Row(
                children: List.generate(7, (index) {
                  bool isCompleted = index < 2;
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    width: 14.w,
                    height: 8.w,
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? const Color(0xffFFA055)
                          : const Color(0xffDCDCDC),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        const CompleteLessonCard(isLesson: false),
        const CompleteLessonCard(),
        const CompleteLessonCard(),
      ],
    );
  }
}
