import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CardMessageUser extends StatelessWidget {
  final String message;
  final String? time;

  const CardMessageUser({super.key, required this.message, this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // فقاعة الرسالة
          Container(
            padding: EdgeInsets.all(12.r),
            constraints: BoxConstraints(maxWidth: 0.7.sw),
            decoration: BoxDecoration(
              color: const Color(0xffD9FDD3),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(12.r),
                topLeft: Radius.circular(12.r),
                bottomLeft: Radius.circular(12.r),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  message,
                  style: font14w400,
                  overflow: TextOverflow.visible,
                ),
                if (time != null)
                  Padding(
                    padding: EdgeInsets.only(top: 6.h),
                    child: AppText(
                      time!,
                      style: font10w400.copyWith(color: Colors.grey),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
