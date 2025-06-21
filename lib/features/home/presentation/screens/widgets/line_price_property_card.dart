import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LinePricePropertyCard extends StatelessWidget {
  const LinePricePropertyCard({super.key, required this.funded});
  final String funded;

  @override
  Widget build(BuildContext context) {
    final progress = double.parse(funded.replaceAll('% Funded', '')) / 100;

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalWidth = constraints.maxWidth;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Stack(
            children: [
              Container(
                height: 8.h,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              Container(
                height: 8.h,
                width: totalWidth * progress,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Color(0xFF994300),
                      Color(0xFFFF7000),
                      Color(0xFFFF9F54),
                    ],
                    stops: [0.0, 0.5481, 0.8798],
                  ),
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
