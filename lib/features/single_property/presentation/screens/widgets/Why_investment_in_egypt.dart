import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class WhyInvestmentInEgypt extends StatelessWidget {
  const WhyInvestmentInEgypt({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16, left: 24),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.rocket_launch_outlined),
              SizedBox(width: 10),
              AppText('Why Invest in Egypt?', style: font18w500),
            ],
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey.withOpacity(0.2),
            ),
            child: Row(
              children: [
                Expanded(
                  child: AppText(
                    'Egypt’s real-estate sector is outperforming global trends',
                    style: font14w400,
                    overflow: TextOverflow.visible,
                  ),
                ),
                AppSVG(assetName: Assets.egypt, width: 31, height: 31),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
