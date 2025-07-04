import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HelpIcon extends StatelessWidget {
  const HelpIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        GoRouter.of(context).push(Routes.chatWithSupportScreen);
      },
      icon: Icon(
        Icons.contact_support_outlined,
        color: const Color(0xFFFF7000),
        size: 18.sp,
      ),
      label: AppText(
        S().help,
        style: font14w700.copyWith(
          color: const Color(0xFFFF7000),
          fontSize: 14.sp,
        ),
      ),
      style: TextButton.styleFrom(
        backgroundColor: const Color(0x1AFF7000),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.r),
          side: BorderSide(color: const Color(0xFFFF7000), width: 1.w),
        ),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: Size(0.w, 0.h),
      ),
    );
  }
}
