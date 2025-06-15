
import 'dart:ui';

import 'package:divido/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
    double screenHeight = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: double.infinity,
          height: screenHeight * 0.45,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      Color(0x33FFD3B2), 
                      Color(0x11FFFFFF), 
                    ],
                    radius: 1.5,
                    center: Alignment(0, -0.4), 
                  ),
                ),
              ),

              Positioned(
                bottom: screenHeight * 0.08,
                child: SvgPicture.asset(image),
              ),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              AppText(
                title,
                alignment: AlignmentDirectional.center,
                maxLines: 3,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Inter',
                ),
              ),
              const SizedBox(height: 12),
              issubtitle
                  ? AppText(
                      subtitle,
                      alignment: AlignmentDirectional.center,
                      maxLines: 3,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                        color: Color(0xFF8E8C84),
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        ),
      ],
    );
  }
}
