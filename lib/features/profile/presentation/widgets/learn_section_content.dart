import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/data/model/academy_lessons_response.dart';
import 'package:divido/features/profile/presentation/cubits/academy_lessons/academy_lessons_cubit.dart';
import 'package:divido/features/profile/presentation/widgets/complete_lesson_card.dart';
import 'package:divido/features/profile/presentation/widgets/learn_with_divido_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LearnSectionContent extends StatelessWidget {
  const LearnSectionContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AcademyLessonsCubit>()..fetchLessons(),
      child: const _LearnSectionBody(),
    );
  }
}

class _LearnSectionBody extends StatelessWidget {
  const _LearnSectionBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AcademyLessonsCubit, AcademyLessonsState>(
      builder: (context, state) {
        if (state is AcademyLessonsLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: CircularProgressIndicator(),
            ),
          );
        }
        if (state is AcademyLessonsFailure) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(state.message),
            ),
          );
        }
        final items = state is AcademyLessonsSuccess
            ? state.items
            : <AcademyLesson>[];
        final completedCount = state is AcademyLessonsSuccess
            ? state.completedCount
            : 0;
        final totalCount = state is AcademyLessonsSuccess
            ? state.totalCount
            : 0;
        return Column(
          children: [
            const LearnWithDividoCard(),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    '$completedCount of $totalCount Lessons Completed',
                    style: font14w700,
                  ),
                  Row(
                    children: List.generate(
                      totalCount == 0 ? 0 : totalCount.clamp(1, 20),
                      (index) {
                        bool isCompleted = index < completedCount;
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
                      },
                    ),
                  ),
                ],
              ),
            ),
            ...items.map(
              (lesson) => CompleteLessonCard(
                isLesson: !lesson.completed,
                title: lesson.title,
                description: lesson.description,
                videoUrl: lesson.videoUrl,
                onMarkComplete: lesson.completed
                    ? null
                    : () => context.read<AcademyLessonsCubit>().completeLesson(
                        lesson.id,
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}
