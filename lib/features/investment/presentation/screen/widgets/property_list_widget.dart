import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/features/investment/presentation/screen/widgets/property_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PropertyListWidget extends StatefulWidget {
  const PropertyListWidget({super.key});

  @override
  State<PropertyListWidget> createState() => _PropertyListWidgetState();
}

class _PropertyListWidgetState extends State<PropertyListWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16.w),
      itemCount: 3,
      separatorBuilder: (_, __) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        return PropertyCardWidget(
          image: Assets.propertyimage, // Replace with real images
          title: 'Blissful Living Studio',
          location: 'Cairo, Egypt',
          amount: index == 0 ? '1658.00' : '4545.00',
          percentage: index == 0 ? '1.76%' : '2.76%',
          isUp: index == 0,
          chartAsset: index == 0 ? Assets.graphup : Assets.graph,
        );
      },
    );
  }
}
