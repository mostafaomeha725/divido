import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '/core/widgets/custom_text.dart';
import 'package:url_launcher/url_launcher.dart';

class InvestmentArticleCard extends StatelessWidget {
  final String image;
  final String category;
  final String title;
  final String time;
  final String videoUrl;

  const InvestmentArticleCard({
    super.key,
    required this.image,
    required this.category,
    required this.title,
    required this.time,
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
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: const Color(0xFFF4F4F5),
            border: Border.all(color: const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      category.toUpperCase(),
                      style: font12w700.copyWith(
                        color: const Color(0xffFF7A00),
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    AppText(
                      title,
                      maxLines: 3,
                      style: font18w700.copyWith(
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    AppText(
                      time,
                      style: font12w400.copyWith(
                        color: Color(0xff71717A),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 14.w),
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: AppImage(
                  imageUrl: image,
                  width: 90.w,
                  height: 90.w,
                  fit: BoxFit.cover,
                  showprogressIndicator: false,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
