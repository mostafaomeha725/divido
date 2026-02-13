import 'package:divido/features/profile/presentation/widgets/highlight_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecentTrendsHorizontalListView extends StatelessWidget {
  const RecentTrendsHorizontalListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          HighlightCard(
            icon: Icons.trending_up_rounded,
            title: S().interestRateUpdate,
            description: S().centralBanksSignal,
            buttonText: S().readBrief,
            gradient: const [
              Color(0xFF0F1115),
              Color(0xFF1A1D23),
              Color(0xFF3B1F12),
            ],
            iconColor: Color(0xFFFF7A00),
          ),
          HighlightCard(
            icon: Icons.eco_outlined,
            title: S().sustainableAssets,
            description: S().esgBuildings,
            buttonText: S().learnMore,
            gradient: const [Color(0xFFFF7A00), Color(0xFFFF7A00)],
          ),
        ],
      ),
    );
  }
}
