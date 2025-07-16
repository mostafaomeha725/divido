import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/rewards/presentation/screen/level_info_sheet_screen.dart';
import 'package:divido/features/rewards/presentation/screen/widgets/level_badge_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllLevelBadgesCard extends StatelessWidget {
  const AllLevelBadgesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: LevelBadgeCard(
            assetName: Assets.bronze,
            level: S().bronze,
            subtitle: S().currents,
            borderColor: const Color(0xffFF7000),
            borderAll: const Color(0xffFF9F54),
            backGround: const Color(0xfffff1e6),
            onTap: () {
              LevelInfoSheetScreen.levelInfoSheetScreen(
                context: context,
                assetName: Assets.bronze,
                levelName: S().bronze,
              );
            },
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: LevelBadgeCard(
            assetName: Assets.silver,
            level: S().silver,
            subtitle: S().locked,
            borderColor: const Color(0xffB4B2AD),
            borderAll: const Color(0xFFBDBDBD),
            backGround: const Color(0xffeeeeef),
            onTap: () {
              LevelInfoSheetScreen.levelInfoSheetScreen(
                context: context,
                assetName: Assets.silver,
                levelName: S().silver,
              );
            },
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: LevelBadgeCard(
            assetName: Assets.gold,
            level: S().gold,
            subtitle: S().locked,
            borderColor: const Color(0xffDFB400),
            borderAll: const Color(0xffDFB400),
            backGround: const Color(0xfffffced),
            onTap: () {
              LevelInfoSheetScreen.levelInfoSheetScreen(
                context: context,
                assetName: Assets.gold,
                levelName: S().gold,
              );
            },
          ),
        ),
      ],
    );
  }
}
