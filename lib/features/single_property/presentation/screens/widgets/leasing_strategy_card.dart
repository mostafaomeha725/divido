import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/investment_starategy.dart';
import 'package:flutter/material.dart';

class LeasingStrategyCard extends StatelessWidget {
  const LeasingStrategyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      //   padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFE0E0E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// View global breakdown section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.home_outlined, color: Color(0xFFFF7000)),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText('View global breakdown', style: font14w500),
                      SizedBox(height: 4),
                      AppText(
                        'This strategy focuses on generating stable rental income through long-term leases with tenants.',
                        style: font14w400.copyWith(color: Color(0xff8A8A8A)),
                        overflow: TextOverflow.visible,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          InvestmentStarategy(
            assetName: Assets.homeCheck,
            title: 'Property manager to be assigned',
            icon: Icons.info_outline_rounded,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Divider(color: Color(0xffDCDCDC)),
                SizedBox(height: 20),

                /// Property Status
                AppText('Property status', style: font12w500),
                SizedBox(height: 8),
                AppText(
                  'Ready for rent',
                  style: font14w700.copyWith(color: Color(0xff8A8A8A)),
                ),
                SizedBox(height: 8),
                AppText(
                  'This property is currently vacant.',
                  style: font14w400.copyWith(color: Color(0xff8A8A8A)),
                ),

                SizedBox(height: 20),
                Divider(color: Color(0xffDCDCDC)),
                SizedBox(height: 20),

                /// Rent Info
                AppText('Expected gross annual rent', style: font12w500),
                SizedBox(height: 6),
                AppText(
                  'EGP 52,250',
                  style: font14w500.copyWith(color: Color(0xFFFF7000)),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    AppSVG(assetName: Assets.coines, color: Color(0xFFFF7000)),
                    SizedBox(width: 8),
                    Expanded(
                      child: AppText(
                        'DIVIDO has paid 33M+ in rent',
                        style: font14w400.copyWith(color: Color(0xFFFF7000)),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 62),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
