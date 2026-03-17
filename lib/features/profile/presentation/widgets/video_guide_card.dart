import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '/core/widgets/custom_text.dart';

class VideoGuideCard extends StatelessWidget {
  final String image;
  final String category;
  final String title;
  final String duration;
  final String videoUrl;

  const VideoGuideCard({
    super.key,
    required this.image,
    required this.category,
    required this.title,
    required this.duration,
    required this.videoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (videoUrl.isNotEmpty) {
          launchUrl(Uri.parse(videoUrl));
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: SizedBox(
          height: 240.h,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24.r),
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppImage(imageUrl: image, fit: BoxFit.cover),

                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        // ignore: deprecated_member_use
                        Colors.black.withOpacity(.2),
                        // ignore: deprecated_member_use
                        Colors.black.withOpacity(.85),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: 16.h,
                  left: 16.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(.2),
                      borderRadius: BorderRadius.circular(30.r),
                      // ignore: deprecated_member_use
                      border: Border.all(
                        color: Colors.white.withOpacity(.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.play_circle_outline,
                          size: 18.sp,
                          color: Colors.white,
                        ),
                        SizedBox(width: 6.w),
                        AppText(
                          S().videoGuide,
                          textPadding: EdgeInsets.only(top: 4.h),
                          style: font12w700.copyWith(
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  left: 20.w,
                  right: 20.w,
                  bottom: 20.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        category.toUpperCase(),
                        style: font12w700.copyWith(
                          color: const Color(0xffFF7A00),
                          letterSpacing: 1,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      AppText(
                        title,
                        maxLines: 2,
                        style: font20w700.copyWith(
                          color: Colors.white,
                          height: 1.3,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Row(
                        children: [
                          Icon(
                            Icons.schedule,
                            size: 16.sp,
                            color: Colors.white70,
                          ),
                          SizedBox(width: 6.w),
                          AppText(
                            duration,
                            textPadding: EdgeInsets.only(top: 6.h),

                            style: font12w400.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
