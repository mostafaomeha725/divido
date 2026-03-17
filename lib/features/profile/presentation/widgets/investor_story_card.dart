import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:divido/features/profile/presentation/widgets/story_type_extentions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '/core/widgets/custom_text.dart';

class InvestorStoryCard extends StatelessWidget {
  final String image;
  final String title;
  final String name;
  final String role;
  final StoryType type;
  final String videoUrl;
  final String? authorAvatarUrl;

  const InvestorStoryCard({
    super.key,
    required this.image,
    required this.title,
    required this.name,
    required this.role,
    required this.type,
    required this.videoUrl,
    this.authorAvatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        launchUrl(Uri.parse(videoUrl));
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 22.w,
          vertical: 12.h,
        ),
        child: SizedBox(
          height: 460.h,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30.r),
            child: Stack(
              fit: StackFit.expand,
              children: [
                AppImage(imageUrl: image, fit: BoxFit.cover),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      // ignore: deprecated_member_use
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(.85),
                      ],
                    ),
                  ),
                ),
                if (type.showPlay)
                  Positioned(
                    top: 18.h,
                    right: 18.w,
                    child: Container(
                      width: 38.w,
                      height: 38.h,
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: Colors.white.withOpacity(0.52),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.play_arrow_outlined,
                        size: 28.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                if (type.showFavorite)
                  Positioned(
                    top: 18.h,
                    right: 18.w,
                    child: Container(
                      width: 38.w,
                      height: 38.h,
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: Colors.white.withOpacity(0.52),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.favorite_border,
                        size: 24.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                Positioned(
                  left: 24.w,
                  right: 24.w,
                  bottom: 32.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IntrinsicWidth(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 4.h,
                            horizontal: 16.w,
                          ),
                          decoration: BoxDecoration(
                            color: type.tagColor,
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: AppText(
                            type.tagText,
                            textPadding: EdgeInsets.only(top: 4.h),
                            style: font12w700.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),
                      AppText(
                        '"$title"',
                        maxLines: 3,
                        style: font24w700.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(50.r),
                            child: AppImage(
                              imageUrl: authorAvatarUrl ?? image,
                              width: 48.w,
                              height: 48.w,
                              fit: BoxFit.cover,
                              showprogressIndicator: false,
                            ),
                          ),
                          SizedBox(width: 14.w),
                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              AppText(
                                name,
                                style: font14w500.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              AppText(
                                role,
                                style: font12w400.copyWith(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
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
