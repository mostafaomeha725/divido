import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/widgets/investment_article_card.dart';
import 'package:divido/features/profile/presentation/widgets/recent_trends_horizontal_list_view.dart';
import 'package:divido/features/profile/presentation/widgets/story_with_divido_card.dart';
import 'package:divido/features/profile/presentation/widgets/video_guide_card.dart';
import 'package:divido/features/profile/presentation/widgets/weekly_ledger_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InsightsSectionContent extends StatelessWidget {
  const InsightsSectionContent({super.key});

  @override
  Widget build(BuildContext context) {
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

        VideoGuideCard(
          image: "https://images.unsplash.com/photo-1600585154340-be6161a56a0c",
          category: S().marketAnalysis,
          title: "The 2024 Residential Outlook: Where to Invest Now",
          duration: "12 min watch",
        ),
        SizedBox(height: 26.h),

        InvestmentArticleCard(
          image:
              "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=800&q=80",
          category: S().investmentTips,
          title: "5 Overlooked High-Yield Districts in Emerging Markets",
          time: "2 hours ago • 4 min read",
        ),
        SizedBox(height: 26.h),

        AppText(
          S().recentTrends,
          textPadding: EdgeInsets.symmetric(horizontal: 22.w),
          style: font18w700.copyWith(fontFamily: 'Montserrat'),
        ),
        SizedBox(height: 18.h),
        RecentTrendsHorizontalListView(),
        SizedBox(height: 26.h),
        InvestmentArticleCard(
          image:
              "https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=900&q=80",
          category: S().marketNews,
          title: 'Commercial Real Estate: The Post-Pandemic Pivot Continues',
          time: "Yesterday • 7 min read",
        ),
        SizedBox(height: 26.h),

        WeeklyLedgerCard(),

        SizedBox(height: 48.h),
      ],
    );
  }
}
