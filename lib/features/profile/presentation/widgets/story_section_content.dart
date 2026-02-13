import 'package:divido/features/profile/presentation/widgets/investor_story_card.dart';
import 'package:divido/features/profile/presentation/widgets/story_type_extentions.dart';
import 'package:divido/features/profile/presentation/widgets/story_with_divido_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StorySectionContent extends StatelessWidget {
  const StorySectionContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StoryWithDividoCard(
          text1: S().investor,
          text2: S().stories,
          text3: S().realPeopleJourneys,
        ),
        SizedBox(height: 18.h),

        InvestorStoryCard(
          type: StoryType.success,
          image:
              "https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=800&q=80",
          title: "How I invested smart and grew my property.",
          name: "Emma Wilson",
          role: "Senior Investor",
        ),

        InvestorStoryCard(
          type: StoryType.passiveIncome,
          image:
              "https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=800&q=80",
          title: "Passive income changed my life.",
          name: "Michael Scott",
          role: "Certified Investor",
        ),

        InvestorStoryCard(
          type: StoryType.newbieGuide,
          image:
              "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=800&q=80",
          title: "Starting from  to my first investment.",
          name: "Olivia Brown",
          role: "New Investor",
        ),

        SizedBox(height: 48.h),
      ],
    );
  }
}
