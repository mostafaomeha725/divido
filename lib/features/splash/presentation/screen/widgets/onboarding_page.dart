import 'package:divido/core/theme/styles.dart';
import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final bool issubtitle;

  const OnboardingPage(
    this.subtitle, {
    super.key,
    required this.image,
    required this.title,
    this.issubtitle = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: double.infinity,
          height: 0.45.sh,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    colors: [Color(0x33FFD3B2), Color(0x11FFFFFF)],
                    radius: 1.5,
                    center: Alignment(0, -0.4),
                  ),
                ),
              ),
              Positioned(bottom: 0.08.sh, child: SvgPicture.asset(image)),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              AppText(
                title,
                alignment: AlignmentDirectional.center,
                maxLines: 3,
                textAlign: TextAlign.center,
                style: font24w800,
              ),
              const SizedBox(height: 12),
              if (issubtitle)
                AppText(
                  subtitle,
                  alignment: AlignmentDirectional.center,
                  maxLines: 3,
                  textAlign: TextAlign.center,
                  style: font14w500.copyWith(color: Color(0xFF8E8C84)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
