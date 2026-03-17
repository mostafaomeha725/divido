import 'package:divido/core/di/services_locator.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/data/model/academy_insights_response.dart';
import 'package:divido/features/profile/presentation/cubits/academy_insights/academy_insights_cubit.dart';
import 'package:divido/features/profile/presentation/widgets/investment_article_card.dart';
import 'package:divido/features/profile/presentation/widgets/recent_trends_horizontal_list_view.dart';
import 'package:divido/features/profile/presentation/widgets/story_with_divido_card.dart';
import 'package:divido/features/profile/presentation/widgets/video_guide_card.dart';
import 'package:divido/features/profile/presentation/widgets/weekly_ledger_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InsightsSectionContent extends StatelessWidget {
  const InsightsSectionContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AcademyInsightsCubit>()..fetchInsights(),
      child: const _InsightsSectionBody(),
    );
  }
}

class _InsightsSectionBody extends StatelessWidget {
  const _InsightsSectionBody();

  static const String _placeholderImage =
      'https://images.unsplash.com/photo-1600585154340-be6161a56a0c';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AcademyInsightsCubit, AcademyInsightsState>(
      builder: (context, state) {
        if (state is AcademyInsightsLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: CircularProgressIndicator(),
            ),
          );
        }
        if (state is AcademyInsightsFailure) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(state.message),
            ),
          );
        }

        final featured = state is AcademyInsightsSuccess
            ? state.featured
            : <AcademyInsightItem>[];
        final items = state is AcademyInsightsSuccess
            ? state.items
            : <AcademyInsightItem>[];

        final nonFeatured = items.toList();

        return Column(
          children: [
            StoryWithDividoCard(
              text1: S().realEstate,
              text2: S().insights,
              text3: S().stayAhead,
            ),
            SizedBox(height: 22.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    S().featuredAnalysis,
                    style: font18w700.copyWith(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  AppText(
                    S().viewAll,
                    style: font12w700.copyWith(
                      color: const Color(0xFFFF7000),
                      fontFamily: 'Montserrat',
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 26.h),
            ...featured.map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: 26.h),
                child: VideoGuideCard(
                  image: item.coverImageUrl ?? _placeholderImage,
                  category: item.badgeText ?? S().marketAnalysis,
                  title: item.title ?? item.description ?? '',
                  duration: '${item.readTimeMinutes} min watch',
                  videoUrl: item.videoUrl ?? '',
                ),
              ),
            ),
            ...nonFeatured.map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: 26.h),
                child: InvestmentArticleCard(
                  image: item.coverImageUrl ?? _placeholderImage,
                  category: item.badgeText ?? S().investmentTips,
                  title: item.title ?? item.description ?? '',
                  time: '${item.readTimeMinutes} min read',
                  videoUrl: item.videoUrl ?? '',
                ),
              ),
            ),
            AppText(
              S().recentTrends,
              textPadding: EdgeInsets.symmetric(horizontal: 22.w),
              style: font18w700.copyWith(fontFamily: 'Montserrat'),
            ),
            SizedBox(height: 18.h),
            const RecentTrendsHorizontalListView(),
            SizedBox(height: 26.h),
            const WeeklyLedgerCard(),
            SizedBox(height: 48.h),
          ],
        );
      },
    );
  }
}
