import 'package:divido/core/widgets/app_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialBorder extends StatelessWidget {
  const SocialBorder({
    super.key,
    required this.assetName,
    required this.url,
  });
  final String assetName;
  final String url;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        launchUrl(Uri.parse(url));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xffE9E9E9)),
          shape: BoxShape.circle,
        ),
        child: Padding(
          padding: EdgeInsets.all(8.r),
          child: AppSVG(
            assetName: assetName,
            width: 24.w,
            height: 24.h,
          ),
        ),
      ),
    );
  }
}
