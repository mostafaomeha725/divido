import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DividosVoicesCard extends StatefulWidget {
  const DividosVoicesCard({super.key});

  @override
  State<DividosVoicesCard> createState() => _DividosVoicesCardState();
}

class _DividosVoicesCardState extends State<DividosVoicesCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(Routes.dividoVoiceScreen);
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 23.w),
        decoration: BoxDecoration(
          color: const Color(0xFFF6F6F6),
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 100.w,
                  height: 36.h,
                  child: Stack(
                    children: List.generate(3, (index) {
                      return Positioned(
                        left: (index * 20).w,
                        child: CircleAvatar(
                          radius: 18.r,
                          backgroundImage: AssetImage(
                            'assets/images/avatar${index + 1}.png',
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                Icon(Icons.favorite_border, color: Colors.orange, size: 24.sp),
                SizedBox(width: 6.w),
                Expanded(
                  child: AppText(S.of(context).dividoVoices, style: font16w600),
                ),
                Icon(Icons.chevron_right, size: 24.sp),
              ],
            ),
            SizedBox(height: 8.h),
            AppText(
              S.of(context).seeOthersGoals,
              style: font16w400,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
