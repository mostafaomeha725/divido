import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class InvestmentStrategyCard extends StatelessWidget {
  const InvestmentStrategyCard({
    super.key,
    this.isdetails = true,
    required this.title,
    required this.subtitle,
    required this.assetName,
    required this.colorImage,
    required this.colorContainer,
  });
  final bool isdetails;
  final String title;
  final String subtitle;
  final String assetName;
  final Color colorImage;
  final Color colorContainer;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: isdetails
          ? EdgeInsets.symmetric(horizontal: 21)
          : EdgeInsets.zero,
      padding: EdgeInsets.only(
        top: isdetails ? 25 : 12,
        right: isdetails ? 13 : 22,
        left: isdetails ? 25 : 22,
        bottom: isdetails ? 45 : 12,
      ),
      decoration: BoxDecoration(
        color: colorContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xffffeada)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row: Title and Icon
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(title, style: font14w700),
                    SizedBox(height: 8),
                    AppText(
                      subtitle,
                      style: font12w500,
                      overflow: TextOverflow.visible,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorImage,
                  shape: BoxShape.circle,
                ),
                child: AppSVG(assetName: assetName, width: 43, height: 43),
              ),
            ],
          ),

          isdetails
              ? Column(
                  children: [
                    SizedBox(height: 20),

                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 24,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 9),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  "High rental occupancy",
                                  style: font14w700,
                                ),
                                SizedBox(height: 4),
                                AppText(
                                  "Typical occupancy in this building is over 95%.",
                                  style: font14w500.copyWith(
                                    color: Color(0xff8A8A8A),
                                  ),
                                  overflow: TextOverflow.visible,
                                ),
                              ],
                            ),
                          ),
                          Divider(height: 24, color: Color(0xFFDCDCDC)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText("High-End Amenities", style: font14w700),
                              SizedBox(height: 4),
                              AppText(
                                "Premium amenities attract long-term tenants and higher rent yields.",
                                style: font14w500.copyWith(
                                  color: Color(0xff8A8A8A),
                                ),
                                overflow: TextOverflow.visible,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : SizedBox(),
        ],
      ),
    );
  }
}
