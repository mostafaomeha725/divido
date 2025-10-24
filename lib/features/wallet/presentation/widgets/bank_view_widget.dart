import 'package:divido/core/routes/route_paths.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BankView extends StatelessWidget {
  const BankView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 16),
        ButtonLeftIcon.icon(
          width: double.infinity,
          borderColor: const Color(0XFF8A8A8A),
          onPressed: () {
            GoRouter.of(context).push(Routes.addNewBankScreen);
          },
          text: S().addNewBank,
          textColor: const Color(0XFF8A8A8A),
          textSize: 14.sp,
          textWeight: FontWeight.w400,
          color: Colors.white,
          height: 48.h,
          child: Padding(
            padding: EdgeInsets.only(bottom: 4.h),
            child: Icon(Icons.add, color: const Color(0XFF8A8A8A), size: 16.sp),
          ),
        ),
        SizedBox(height: 32.h),
      ],
    );
  }
}
