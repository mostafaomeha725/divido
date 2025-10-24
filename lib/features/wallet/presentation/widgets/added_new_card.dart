import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_svg.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/setup_profile/presentation/screen/widgets/button_left_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddedNewCard extends StatelessWidget {
  const AddedNewCard({
    super.key,
    required this.text,
    required this.textbutton,
    required this.assetName,
    required this.onpressed,
  });

  final String text;
  final String textbutton;
  final String assetName;
  final void Function() onpressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 16.h),
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 35.h,
                width: 35.w,
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                  color: const Color(0xfffaeaea),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: AppSVG(assetName: assetName),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: AppText(
                  text,
                  style: font12w400.copyWith(color: const Color(0xff8A8A8A)),
                  maxLines: 3,
                  overflow: TextOverflow.visible,
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          ButtonLeftIcon.icon(
            width: double.infinity,
            borderColor: const Color(0XFF8A8A8A),
            onPressed: onpressed,
            text: textbutton,
            textColor: const Color(0XFF8A8A8A),
            textSize: 14.sp,
            textWeight: FontWeight.w400,
            color: Colors.white,
            height: 40.h,
            child: Padding(
              padding: EdgeInsets.only(bottom: 4.h),
              child: Icon(
                Icons.add,
                color: const Color(0XFF8A8A8A),
                size: 16.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
