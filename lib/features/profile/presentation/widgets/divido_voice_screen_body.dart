import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/cubits/divido_voice/divido_voice_cubit.dart';
import 'package:divido/features/profile/presentation/widgets/happy_investors_card.dart';
import 'package:divido/features/profile/presentation/widgets/story_card.dart';
import 'package:divido/features/profile/presentation/widgets/video_testimonials_horizontal_real_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DividoVoiceScreenBody extends StatelessWidget {
  const DividoVoiceScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DividoVoiceCubit, DividoVoiceState>(
      builder: (context, state) {
        if (state is DividoVoiceLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is DividoVoiceFailure) {
          return Center(child: Text(state.message));
        }
        final data = state is DividoVoiceSuccess ? state.data : null;
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16.h),
              HappyInvestorsCard(
                investorsCount: data?.communityGrowth.investorsCount,
              ),
              SizedBox(height: 24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      S().videoTestimonials,
                      style: font14w700.copyWith(
                        fontFamily: 'Montserrat',
                      ),
                    ),
                    // AppText(
                    //   S().seeAll,
                    //   style: font12w700.copyWith(
                    //     color: const Color(0xFFFF7000),
                    //     fontFamily: 'Montserrat',
                    //   ),
                    // ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              VideoTestimonialsHorizontalRealCard(
                videos: data?.videos,
              ),
              SizedBox(height: 24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: AppText(
                  S().successStories,
                  style: font14w700.copyWith(
                    fontFamily: 'Montserrat',
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              if (data?.stories != null && data!.stories.isNotEmpty)
                ...data.stories.map(
                  (story) => Padding(
                    padding: EdgeInsets.only(bottom: 20.h),
                    child: StoryCard(
                      imageUrl: story.image.isNotEmpty
                          ? story.image.first
                          : '',
                      title: story.title,
                      description: story.description,
                    ),
                  ),
                )
              else ...[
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
              ],
              SizedBox(height: 20.h),
            ],
          ),
        );
      },
    );
  }
}
