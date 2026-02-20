import 'package:divido/core/constants/app_assets.dart';
import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/bouncing_widgets.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class ReelCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;

  const ReelCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return BounceIt(
      onPressed: () {
        launchUrl(Uri.parse(imageUrl));
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: SizedBox(
          width: 188.w,
          height: 282.h,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Image.asset(
                  Assets.propertyimage,
                  fit: BoxFit.cover,
                ),
              ),

              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.center,
                    colors: [
                      // ignore: deprecated_member_use
                      Colors.black.withOpacity(0.8),
                      // ignore: deprecated_member_use
                      Colors.black.withOpacity(0.0),
                    ],
                  ),
                ),
              ),

              Center(
                child: Container(
                  width: 38.w,
                  height: 38.h,
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: const Color(0xFFFFFFFF).withOpacity(0.52),

                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.play_arrow_rounded,
                    size: 28.sp,
                    color: const Color(0xFFFFFFFF),
                  ),
                ),
              ),

              Positioned(
                left: 16.w,
                right: 16.w,
                bottom: 18.h,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      title,
                      style: font14w700.copyWith(
                        color: Colors.white,
                        fontFamily: 'Montserrat',
                      ),
                    ),
                    SizedBox(height: 4.h),
                    AppText(
                      subtitle,
                      maxLines: 2,
                      style: font12w400.copyWith(
                        color: const Color(0xFFB8B8B8),
                        fontFamily: 'Montserrat',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
