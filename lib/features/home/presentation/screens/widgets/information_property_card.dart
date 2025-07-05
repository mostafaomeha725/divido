import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/home/presentation/data/model/property_data_model.dart';
import 'package:divido/features/home/presentation/screens/widgets/info_item_property_card.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InformationPropertyCard extends StatelessWidget {
  const InformationPropertyCard({super.key, required this.data});
  final PropertyDataModel data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                InfoItemPropertyCard(
                  assetName: Assets.investmentTerm,
                  title: S().investmentTerm,
                  value: data.investmentTerm,
                ),
                SizedBox(height: 16.h),
                InfoItemPropertyCard(
                  title: S().netYield,
                  value: data.netYield,
                  assetName: Assets.clock,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                InfoItemPropertyCard(
                  title: S().totalReturn,
                  value: data.totalReturn,
                  assetName: Assets.totalReturn,
                ),
                SizedBox(height: 16.h),
                InfoItemPropertyCard(
                  assetName: Assets.annualizedReturn,
                  title: S().annualizedReturn,
                  value: data.annualizedReturn,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
