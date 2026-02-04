import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_asset.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoryCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final VoidCallback? onReadMore;

  const StoryCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.description,
    this.onReadMore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          // ignore: deprecated_member_use
          color: const Color(0xFFA9A9A9).withOpacity(0.3),
          width: 1.w,
        ),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            child: Image.network(
              imageUrl,
              height: 150.h,
              errorBuilder: (_, __, ___) => AppAsset(
                assetName: Assets.singleProperty,
                height: 150.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 24.w,
              right: 44.w,
              top: 28.h,
              bottom: 22.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  title,
                  style: font14w700.copyWith(fontFamily: 'Montserrat'),
                ),
                SizedBox(height: 12.h),
                AppText(
                  description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: font14w400.copyWith(fontFamily: 'Montserrat'),
                ),
                SizedBox(height: 16.h),
                GestureDetector(
                  onTap: onReadMore,
                  child: Row(
                    children: [
                      AppText(
                        S().readFullStory,
                        style: font14w700.copyWith(
                          color: const Color(0xFFFF7000),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: 14.sp,
                        color: const Color(0xFFFF7000),
                      ),
                    ],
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
