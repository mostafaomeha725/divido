import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class InvestmentAverage extends StatelessWidget {
  const InvestmentAverage({
    super.key,
    required this.assetName,
    required this.title,
    required this.subtitle,
  });

  final String assetName;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16),
          Row(
            children: [
              AppSVG(assetName: assetName),
              SizedBox(width: 8),
              AppText(
                title,
                style: font14w700.copyWith(
                  color: Color(0xffFF7000), // اللون البرتقالي
                ),
              ),
            ],
          ),
          SizedBox(height: 2),
          Row(
            children: [
              AppSVG(assetName: assetName, color: Colors.white),
              SizedBox(width: 8),
              AppText(
                subtitle,
                style: font14w500.copyWith(
                  color: Color(0xff8A8A8A), // اللون الرمادي
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Divider(color: Color(0xffDCDCDC)),
        ],
      ),
    );
  }
}
