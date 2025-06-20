import 'package:divido/core/theme/styles.dart';
<<<<<<< Updated upstream

=======
>>>>>>> Stashed changes
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonProfile extends StatelessWidget {
  const ButtonProfile({super.key, required this.onPressed});
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xffFF7000),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      child: Row(
        children: [
          Text(
            S().next,
            style: font20w500.copyWith(color: Colors.white, fontSize: 20.sp),
          ),
          SizedBox(width: 8.w),
<<<<<<< Updated upstream
          Icon(Icons.chevron_right, size: 18.sp, color: Colors.white),
=======
>>>>>>> Stashed changes
          Icon(Icons.arrow_forward_ios, color: Colors.white, size: 22.sp),
        ],
      ),
    );
  }
}
