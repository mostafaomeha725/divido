import 'package:divido/core/di/services_locator.dart';
import 'package:divido/features/profile/data/model/academy_stories_response.dart';
import 'package:divido/features/profile/presentation/cubits/academy_stories/academy_stories_cubit.dart';
import 'package:divido/features/profile/presentation/widgets/investor_story_card.dart';
import 'package:divido/features/profile/presentation/widgets/story_type_extentions.dart';
import 'package:divido/features/profile/presentation/widgets/story_with_divido_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

StoryType _storyTypeFromBadge(String badgeText) {
  final lower = badgeText.toLowerCase();
  if (lower.contains('passive')) return StoryType.passiveIncome;
  if (lower.contains('newbie')) return StoryType.newbieGuide;
  return StoryType.success;
}

class StorySectionContent extends StatelessWidget {
  const StorySectionContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AcademyStoriesCubit>()..fetchAcademyStories(),
      child: const _StorySectionBody(),
    );
  }
}

class _StorySectionBody extends StatelessWidget {
  const _StorySectionBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AcademyStoriesCubit, AcademyStoriesState>(
      builder: (context, state) {
        if (state is AcademyStoriesLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: CircularProgressIndicator(),
            ),
          );
        }
        if (state is AcademyStoriesFailure) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(state.message),
            ),
          );
        }
        final items = state is AcademyStoriesSuccess
            ? state.items
            : <AcademyStory>[];
        return Column(
          children: [
            StoryWithDividoCard(
              text1: S().investor,
              text2: S().stories,
              text3: S().realPeopleJourneys,
            ),
            SizedBox(height: 18.h),
            ...items.map(
              (story) => InvestorStoryCard(
                type: _storyTypeFromBadge(story.badgeText),
                image: story.coverImageUrl,
                title: story.title,
                name: story.authorName,
                role: story.authorTitle,
                authorAvatarUrl: story.authorAvatarUrl,
                videoUrl: story.videoUrl,
              ),
            ),
            SizedBox(height: 48.h),
          ],
        );
      },
    );
  }
}
