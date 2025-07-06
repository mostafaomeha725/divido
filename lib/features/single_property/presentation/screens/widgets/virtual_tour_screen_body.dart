import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/appbar_icon_property.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/gesture_instruction.dart';
import 'package:divido/features/single_property/presentation/screens/widgets/hot_spot.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class VirtualTourScreenBody extends StatelessWidget {
  const VirtualTourScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InteractiveViewer(
          panEnabled: true,
          minScale: 1,
          maxScale: 3,
          child: AppAsset(
            assetName: Assets.propertyimage,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        Positioned(
          top: 50.h,
          left: 16.w,
          right: 16.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppbarIconProperty(
                icon: Icons.arrow_back_ios_new,
                color: Colors.white,
                onTap: () => GoRouter.of(context).pop(),
              ),
            ],
          ),
        ),
        Positioned(
          top: 200.h,
          left: 30.w,
          child: const Hotspot(label: "Living room"),
        ),
        Positioned(
          bottom: 40.h,
          left: 20.w,
          right: 20.w,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureInstruction(
                  icon: Icons.swipe_vertical,
                  text: S().swipeUpDown,
                ),
                GestureInstruction(icon: Icons.swipe, text: S().swipeUpDown),
                GestureInstruction(
                  icon: Icons.zoom_out_map,
                  text: S().pinchZoom,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
