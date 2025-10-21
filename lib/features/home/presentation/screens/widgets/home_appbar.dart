import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeAppbar extends StatelessWidget {
  const HomeAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppSVG(assetName: Assets.logo),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).push(Routes.bookMarksScreen);
                },
                child: Icon(Icons.bookmark),
              ),
              SizedBox(width: 12.w),
              GestureDetector(
                onTap: () {
                  GoRouter.of(
                    context,
                  ).push(Routes.notificationsScreen);
                },
                child: Icon(Icons.notifications),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
