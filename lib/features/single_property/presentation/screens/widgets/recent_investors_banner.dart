import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/svg_avatar.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';

class RecentInvestorsBanner extends StatelessWidget {
  const RecentInvestorsBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1E6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 72, // عرض يكفي الصور المتداخلة
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 10,
                    child: SvgAvatar(Assets.profile),
                  ),
                  Positioned(
                    left: 20,
                    top: 10,
                    child: SvgAvatar(Assets.profile),
                  ),
                  Positioned(
                    left: 40,
                    top: 10,
                    child: SvgAvatar(Assets.profile),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: AppText(
                S().peopleInvested,
                alignment: AlignmentDirectional.centerStart,
                style: font12w500.copyWith(color: Color(0xffFF7000)),
                overflow: TextOverflow.visible,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
