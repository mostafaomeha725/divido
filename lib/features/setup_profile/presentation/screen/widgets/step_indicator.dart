import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StepIndicator extends StatelessWidget {
  final String label;
  final IconData? icon;
  final double progress;
  final bool isuser;

  const StepIndicator({
    super.key,
    required this.label,
    this.icon,
    this.progress = 0.0,
    this.isuser = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 10.h,
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: Colors.grey.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(22.r),
                ),
              ),
              FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: progress.clamp(0.0, 1.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xffFF7000),
                    borderRadius: BorderRadius.circular(22.r),
                  ),
                ),
              ),
            ],
          ),
        ),
        8.h.verticalSpace,
        Row(
          children: [
            isuser
                ? AppSVG(assetName: Assets.user, width: 18.w, height: 18.h)
                : Icon(icon, size: 18.w),

            8.w.horizontalSpace,
            Flexible(
              child: Text(
                label,
                style: font14w400.copyWith(
                  fontSize: 12.spMin,
                  fontFamily: 'Poppins',
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
