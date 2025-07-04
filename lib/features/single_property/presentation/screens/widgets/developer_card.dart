import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class DeveloperCard extends StatelessWidget {
  const DeveloperCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),

      child: Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Color(0xffDCDCDC)),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText('Developer', style: font14w700),
            const SizedBox(height: 12),

            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: AppSVG(assetName: Assets.developerCard),
            ),

            const SizedBox(height: 12),

            AppText(
              'Focused on creating modern, high-quality residential projects in emerging Dubai neighborhoods, with an emphasis on design excellence.',
              style: font14w500.copyWith(color: Color(0xff8A8A8A)),
              overflow: TextOverflow.visible,
            ),
          ],
        ),
      ),
    );
  }
}
