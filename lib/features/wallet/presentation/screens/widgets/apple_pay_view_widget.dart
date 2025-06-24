import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ApplePayView extends StatelessWidget {
  const ApplePayView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 16),

        ButtonLeftIcon.icon(
          width: double.infinity,
          borderColor: const Color(0XFF8A8A8A),
          onPressed: () {},
          text: S().addNewApplePay,
          textColor: const Color(0XFF8A8A8A),
          textSize: 14.sp,
          textWeight: FontWeight.w400,
          color: Colors.white,
          height: 48.h,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Icon(Icons.add, color: Color(0XFF8A8A8A), size: 16),
          ),
        ),
        SizedBox(height: 32.h),
      ],
    );
  }
}
