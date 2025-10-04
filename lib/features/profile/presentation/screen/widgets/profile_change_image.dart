import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/features/profile/presentation/screen/widgets/profile_level_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileChangeImage extends StatelessWidget {
  const ProfileChangeImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(radius: 48.r, backgroundImage: const AssetImage('')),
            Positioned(
              bottom: 4.h,
              right: 0.w,
              child: CircleAvatar(
                radius: 16.r,
                backgroundColor: Colors.orange,
                child: Icon(Icons.edit, size: 20.sp, color: Colors.white),
              ),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        AppText(
          'kirolos Adel',
          style: font22w700.copyWith(fontSize: 22.sp),
          alignment: AlignmentDirectional.center,
        ),
        SizedBox(height: 4.h),
        AppText(
          'kerooadel@gmail.com',
          style: font14w400.copyWith(
            fontSize: 14.sp,
            color: const Color(0xff8083A3),
          ),
          alignment: AlignmentDirectional.center,
        ),
        SizedBox(height: 8.h),
        ProfileLevelCard(),
      ],
    );
  }
}
